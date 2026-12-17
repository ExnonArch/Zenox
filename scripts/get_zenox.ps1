# Zenox for Windows x64. The pinned digest is part of this release.
& {
    $ErrorActionPreference = 'Stop'
    $tmp = Join-Path ([IO.Path]::GetTempPath()) ('Zenox-' + [guid]::NewGuid().ToString('N'))
    [void][IO.Directory]::CreateDirectory($tmp)
    $name = 'zenox-setup-windows-x64.exe'
    $setup = Join-Path $tmp $name
    $repo = 'ExnonArch/Zenox'
    $tag = 'v0.3.0'
    $expected = 'eabda8eb39b41570a1867a14269c0090f5831ea0c738327cb929ecffcacdfc42'
    $done = $false
    if (Get-Command gh -ErrorAction SilentlyContinue) {
        & gh release download $tag --repo $repo --dir $tmp --pattern $name
        $done = $LASTEXITCODE -eq 0
    }
    if (!$done) {
        try {
            Invoke-WebRequest -UseBasicParsing -Uri "https://github.com/$repo/releases/download/$tag/$name" -OutFile $setup
        } catch { throw 'Download failed. For private access, sign in with gh auth login and retry.' }
    }
    if ((Get-FileHash -LiteralPath $setup -Algorithm SHA256).Hash -ne $expected) {
        throw 'Zenox setup checksum mismatch. Installation cancelled.'
    }
    $p = Start-Process -FilePath $setup -Wait -PassThru
    if ($p.ExitCode) { throw "Zenox setup stopped with exit code $($p.ExitCode)" }
    Remove-Item -LiteralPath $setup
    [IO.Directory]::Delete($tmp,$false)
}
