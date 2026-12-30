param(
    [switch]$Push
)

$ErrorActionPreference = 'Stop'

$branch = git branch --show-current
if ($LASTEXITCODE -ne 0) {
    throw 'Unable to determine the current Git branch.'
}
if ($branch -ne 'main') {
    throw "Run this script from main. Current branch: $branch"
}

$changes = git status --porcelain
if ($LASTEXITCODE -ne 0) {
    throw 'Unable to check the Git working tree.'
}
if ($changes) {
    throw 'Commit or stash local changes before syncing upstream.'
}

$upstreamUrl = git remote get-url upstream 2>$null
if ($LASTEXITCODE -ne 0) {
    throw 'The upstream remote is missing. Add https://github.com/HakanSeven12/OpenCADStudio.git as upstream.'
}

git fetch upstream main
if ($LASTEXITCODE -ne 0) {
    throw 'Fetching upstream/main failed.'
}

git merge --no-edit upstream/main
if ($LASTEXITCODE -ne 0) {
    throw 'Merging upstream/main failed. Resolve the conflicts, then commit the merge.'
}

if ($Push) {
    git push origin main
    if ($LASTEXITCODE -ne 0) {
        throw 'Pushing main to origin failed.'
    }
}

git status --short --branch
