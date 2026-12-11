# setup-agent-links.ps1 - Windows version of setup-agent-links.sh.
#
# Recreates the five agent dotfolder links that point at the canonical folder
# "90. Settings\94. Agent Settings\":
#   .claude\agents, .claude\commands, .claude\rules, .claude\skills -> claude\<name>
#   .agents\skills                                                  -> agents\skills
# and copies machine-local config files that are missing (never overwritten):
#   .gemini\settings.json <- local-files\gemini-settings.json
#
# Run it once after unzipping a release or cloning on Windows. A ZIP extract, or a
# clone with core.symlinks=false, leaves each link as a small text file, so the
# commands and skills are not visible until this script has run. Safe to re-run.
#
# Links: a relative symbolic link is tried first (needs Developer Mode, under
# Settings > System > For developers, or an elevated shell). Without either, a
# directory junction is created. A junction stores an absolute path, so run this
# script again after moving the vault folder.
#
# Inside a git working tree, tracked link paths that git reports as changed are
# marked skip-worktree, because git would otherwise list the folder links as deleted files.
#
# Usage (from the vault root or anywhere):
#   powershell -ExecutionPolicy Bypass -File "90. Settings\94. Agent Settings\setup-agent-links.ps1"
#   powershell -ExecutionPolicy Bypass -File "90. Settings\94. Agent Settings\setup-agent-links.ps1" -Check
# -Check changes nothing, reports how many problems there are, and exits 1 if any.
# Written for Windows PowerShell 5.1 and PowerShell 7 (checked on 5.1 only). Keep this file ASCII-only.
param([switch]$Check)
$ErrorActionPreference = 'Stop'

$Vault = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '..\..')).Path
Set-Location -LiteralPath $Vault
$Canon = '90. Settings\94. Agent Settings'

# (link path, canonical folder), both relative to the vault root
$Links = @(
	@('.claude\agents',   "$Canon\claude\agents"),
	@('.claude\commands', "$Canon\claude\commands"),
	@('.claude\rules',    "$Canon\claude\rules"),
	@('.claude\skills',   "$Canon\claude\skills"),
	@('.agents\skills',   "$Canon\agents\skills")
)
# (machine-local file, source copy). The leading comma keeps a one-row list nested.
$LocalFiles = @(
	,@('.gemini\settings.json', "$Canon\local-files\gemini-settings.json")
)
$Stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
$Problems = 0
$Marked = 0
$HasGit = [bool](Get-Command git -ErrorAction SilentlyContinue)

function Test-SamePath($PathA, $PathB) {
	if (-not $PathA -or -not $PathB) { return $false }
	return ($PathA.TrimEnd('\') -ieq $PathB.TrimEnd('\'))
}

function Get-LinkTarget($Item) {
	# Full path an existing link points at, or '' when it cannot be read.
	# .Target is a string array on Windows PowerShell 5.1 and a string on PowerShell 7,
	# and it is relative for a relative symbolic link.
	try {
		$t = @($Item.Target)[0]
		if (-not $t) { return '' }
		$t = [string]$t
		if ($t.StartsWith('\??\')) { $t = $t.Substring(4) }
		if (-not [System.IO.Path]::IsPathRooted($t)) { $t = Join-Path (Split-Path $Item.FullName -Parent) $t }
		return [System.IO.Path]::GetFullPath($t)
	} catch {
		return ''
	}
}

function New-FolderLink($LinkAbs, $RelTarget, $TargetAbs) {
	# Creates the link and returns 'symlink' or 'junction'.
	$parent = Split-Path $LinkAbs -Parent
	$name = Split-Path $LinkAbs -Leaf
	New-Item -ItemType Directory -Force -Path $parent | Out-Null

	# New-Item -ItemType SymbolicLink resolves a relative target against the current
	# location and fails, so mklink is run from the link's parent folder instead.
	# cmd.exe cannot use a UNC path as its current folder, so skip the attempt there.
	$made = $false
	if (-not $parent.StartsWith('\\')) {
		Push-Location -LiteralPath $parent
		try {
			# Output is discarded inside cmd, so stderr never reaches PowerShell.
			& cmd.exe /c mklink /D $name $RelTarget '>nul' '2>&1' | Out-Null
			if ($LASTEXITCODE -eq 0) { $made = $true }
		} catch {
			$made = $false
		} finally {
			Pop-Location
		}
	}
	if ($made) {
		$new = Get-Item -LiteralPath $LinkAbs -Force -ErrorAction SilentlyContinue
		if ($new -and (Test-SamePath (Get-LinkTarget $new) $TargetAbs)) { return 'symlink' }
		if ($new) { $new.Delete() }
	}

	New-Item -ItemType Junction -Path $LinkAbs -Target $TargetAbs | Out-Null
	return 'junction'
}

function Invoke-GitQuiet([string[]]$GitArgs) {
	# Runs git in the vault and returns its stdout lines. 'Continue' is set locally
	# because Windows PowerShell 5.1 turns native stderr into a terminating error
	# under 'Stop'.
	$ErrorActionPreference = 'Continue'
	try { return @(& git -C $Vault $GitArgs 2>$null) } catch { return @() }
}

function Set-SkipWorktree($Link) {
	# Marks a tracked link path skip-worktree when git reports it as changed (a junction,
	# or a link git cannot read back as the same symlink). Returns $true when newly marked.
	$gitPath = $Link -replace '\\', '/'
	$line = @(Invoke-GitQuiet @('ls-files', '-v', '--', $gitPath))[0]
	if (-not $line) { return $false }                # not tracked, or not a git working tree
	if ($line -cmatch '^[Ss] ') { return $false }    # already marked
	$changed = @(Invoke-GitQuiet @('status', '--porcelain', '--', $gitPath))
	if ($changed.Count -eq 0) { return $false }      # git already sees the link as unchanged
	Invoke-GitQuiet @('update-index', '--skip-worktree', '--', $gitPath) | Out-Null
	return ($LASTEXITCODE -eq 0)
}

foreach ($pair in $Links) {
	$link = $pair[0]; $target = $pair[1]
	$targetAbs = Join-Path $Vault $target
	$linkAbs = Join-Path $Vault $link
	$relative = '..\' + $target

	if (-not (Test-Path -LiteralPath $targetAbs -PathType Container)) {
		Write-Warning "MISSING  $target (canonical folder not found)"
		$Problems++; continue
	}

	$item = Get-Item -LiteralPath $linkAbs -Force -ErrorAction SilentlyContinue
	$isLink = $false
	if ($item -and ($item.LinkType -in @('SymbolicLink', 'Junction'))) { $isLink = $true }

	# A correct link is a folder link (symlink or junction) that resolves to the
	# canonical folder. A file-type symlink to a folder does not work on Windows.
	if ($isLink -and $item.PSIsContainer -and (Test-SamePath (Get-LinkTarget $item) $targetAbs)) {
		Write-Host "ok       $link"
	} elseif ($Check) {
		Write-Host "FIX      $link (should link to $relative)"
		$Problems++; continue
	} else {
		if ($isLink) {
			$item.Delete()
		} elseif ($item -and $item.PSIsContainer) {
			$real = Get-ChildItem -LiteralPath $targetAbs -Force | Where-Object { $_.Name -notin @('.gitkeep', '.DS_Store') }
			if (-not $real) {
				# Canonical folder is still an empty placeholder: move the real files in.
				Get-ChildItem -LiteralPath $linkAbs -Force | Where-Object { $_.Name -ne '.DS_Store' } | Move-Item -Destination $targetAbs -Force
				Remove-Item -LiteralPath $linkAbs -Recurse -Force
				Write-Host "moved    $link\* -> $target\"
			} else {
				Rename-Item -LiteralPath $linkAbs -NewName "$(Split-Path $link -Leaf)_backup-$Stamp"
				Write-Host "backup   $link -> ${link}_backup-$Stamp (compare with canonical, then delete)"
			}
		} elseif ($item) {
			# A ZIP extract, or git with core.symlinks=false, leaves a small text file here.
			Remove-Item -LiteralPath $linkAbs -Force
		}

		try {
			$kind = New-FolderLink $linkAbs $relative $targetAbs
		} catch {
			Write-Warning "FAILED   $link ($($_.Exception.Message))"
			$Problems++; continue
		}
		if ($kind -eq 'symlink') {
			Write-Host "linked   $link -> $relative"
		} else {
			Write-Host "junction $link -> $targetAbs (no symlink rights; a junction works the same for folders)"
		}
	}

	# Replacing a tracked link with a folder link makes git report it as deleted.
	if ((-not $Check) -and $HasGit) {
		if (Set-SkipWorktree $link) { $Marked++ }
	}
}

if ($Marked) {
	Write-Host "git      marked $Marked link path(s) skip-worktree so the folder links are not reported as deleted (undo: git update-index --no-skip-worktree -- <path>)"
}

# Machine-local files: copy the source only when the target is missing.
foreach ($pair in $LocalFiles) {
	$dest = $pair[0]; $src = $pair[1]
	$destAbs = Join-Path $Vault $dest
	$srcAbs = Join-Path $Vault $src

	if (Test-Path -LiteralPath $destAbs) { Write-Host "ok       $dest"; continue }
	if (-not (Test-Path -LiteralPath $srcAbs -PathType Leaf)) {
		Write-Warning "MISSING  $src (source copy for $dest not found)"
		$Problems++; continue
	}
	if ($Check) {
		Write-Host "MISSING  $dest (run without -Check to copy it from $src)"
		$Problems++; continue
	}
	New-Item -ItemType Directory -Force -Path (Split-Path $destAbs -Parent) | Out-Null
	Copy-Item -LiteralPath $srcAbs -Destination $destAbs
	Write-Host "copied   $src -> $dest"
}

if ($Problems) {
	Write-Host "Done with $Problems problem(s)."
	exit 1
}
Write-Host 'All agent links are in place.'
