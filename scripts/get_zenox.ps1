# Windows x64 bootstrap. Verify the downloaded setup before executing any package code.
[CmdletBinding()]
param([string]$InstallDir = (Join-Path $env:LOCALAPPDATA 'Zenox'),
      [switch]$SkipPath, [switch]$SkipAssociations, [switch]$SkipVSCode)
function Get-ZenoxSHA3([string]$File) {
    # Windows PowerShell 5.1's Get-FileHash lacks SHA3. Use FIPS 202 Keccak-f[1600].
    if (!('Zenox.ReleaseDigest' -as [type])) {
        Add-Type -TypeDefinition @'
using System;
using System.IO;
namespace Zenox {
 public static class ReleaseDigest {
  static readonly int[] R={0,1,62,28,27,36,44,6,55,20,3,10,43,25,39,41,45,15,21,8,18,2,61,56,14};
  static ulong Rol(ulong v,int n){return (v<<n)|(v>>(64-n));}
  static void Permute(ulong[] a,ulong[] b,ulong[] c){
   byte rc=1;
   for(int round=0;round<24;round++){
    for(int x=0;x<5;x++)c[x]=a[x]^a[x+5]^a[x+10]^a[x+15]^a[x+20];
    for(int x=0;x<5;x++){
     ulong d=c[(x+4)%5]^Rol(c[(x+1)%5],1);
     for(int y=0;y<5;y++){int i=x+5*y;b[y+5*((2*x+3*y)%5)]=Rol(a[i]^d,R[i]);}
    }
    for(int y=0;y<25;y+=5)for(int x=0;x<5;x++)a[x+y]=b[x+y]^(~b[y+(x+1)%5]&b[y+(x+2)%5]);
    for(int t=0;t<7;t++){
     if((rc&1)!=0)a[0]^=1UL<<((1<<t)-1);
     rc=unchecked((byte)((rc<<1)^((rc&128)!=0?113:0)));
    }
   }
  }
  public static string Hash(string path){
   ulong[] a=new ulong[25],b=new ulong[25],c=new ulong[5];
   byte[] block=new byte[136];
   using(var file=File.OpenRead(path)){
    for(;;){
     int n=0,k;
     while(n<136 && (k=file.Read(block,n,136-n))>0)n+=k;
     if(n<136){Array.Clear(block,n,136-n);block[n]=6;block[135]|=128;}
     for(int i=0;i<17;i++)a[i]^=BitConverter.ToUInt64(block,i*8);
     Permute(a,b,c);
     if(n<136)break;
    }
   }
   byte[] digest=new byte[32];Buffer.BlockCopy(a,0,digest,0,32);
   return BitConverter.ToString(digest).Replace("-","").ToLowerInvariant();
  }
 }
}
'@
    }
    [Zenox.ReleaseDigest]::Hash($File)
}
if ($MyInvocation.InvocationName -eq '.' -and $MyInvocation.MyCommand.Path) { return }
& {
    $ErrorActionPreference='Stop'
    if ($env:OS -ne 'Windows_NT' -or 'AMD64' -notin @($env:PROCESSOR_ARCHITECTURE,$env:PROCESSOR_ARCHITEW6432)) {throw 'Use Windows x64.'}
    $name='zenox-windows-x64-portable.zip'
    $dir=Join-Path ([IO.Path]::GetTempPath()) ('Zenox-'+[guid]::NewGuid().ToString('N'))
    [IO.Directory]::CreateDirectory($dir) | Out-Null
    try {
        $payload=$dir
        if ($PSScriptRoot -and (Test-Path -LiteralPath "$PSScriptRoot\zenox.exe")) {
            $payload=$PSScriptRoot
        } else {
            $source=$dir
            if ($PSScriptRoot -and (Test-Path -LiteralPath "$PSScriptRoot\$name")) { $source=$PSScriptRoot }
            elseif ($PSScriptRoot -and (Test-Path -LiteralPath "$PSScriptRoot\..\dist\$name")) { $source=Join-Path $PSScriptRoot '..\dist' }
            else {
                $done=$false
                if(Get-Command gh -ErrorAction SilentlyContinue) {
                    & gh release download --repo ExnonArch/Zenox --dir $dir --pattern $name --pattern SHA3-256.txt
                    $done=($LASTEXITCODE -eq 0)
                }
                if (!$done) {
                    foreach ($item in $name,'SHA3-256.txt') {
                        Invoke-WebRequest -UseBasicParsing -Uri "https://github.com/ExnonArch/Zenox/releases/latest/download/$item" -OutFile "$dir\$item"
                    }
                }
            }
            $entries=@(Get-Content -LiteralPath "$source\SHA3-256.txt" | Where-Object { $_.EndsWith("  $name") })
            if ($entries.Count -ne 1 -or $entries[0] -ne ((Get-ZenoxSHA3 "$source\$name")+"  $name")) { throw 'SHA3-256 mismatch. Installation cancelled.' }
            $payload=Join-Path $dir 'release'
            Expand-Archive -LiteralPath "$source\$name" -DestinationPath $payload
        }
        $required = @(
            'zenox.exe','znx.exe','rkm.exe','zenox-stage2.exe','install.ps1','uninstall.ps1','wizard_install.ps1',
            'zenox-shell.exe','zenox-studio.exe','zenox-notebooks.exe','zenox-docs.exe','zenox-manager.exe','zenox-playground.exe',
            'playground\index.html','playground\zenox.wasm','playground\playground.bundle.js','playground\styles.css',
            'docs\ZENOX_COMPLETE_GUIDE.md','docs\ZENOX_COMPLETE_GUIDE.html','docs\ECOSYSTEM.md','docs\CERTIFICATION.md',
            'docs\llms.txt','docs\llms-full.txt'
        )
        foreach ($file in $required) {
            $item = Get-Item -LiteralPath (Join-Path $payload $file) -ErrorAction SilentlyContinue
            if (!$item -or $item.PSIsContainer -or !$item.Length) {throw "Incomplete Zenox suite: $file"}
        }
        & "$payload\install.ps1" -InstallDir $InstallDir -SkipPath:$SkipPath -SkipAssociations:$SkipAssociations -SkipVSCode:$SkipVSCode
    } finally {
        $resolved=(Resolve-Path -LiteralPath $dir).Path
        if ((Split-Path -Parent $resolved) -eq [IO.Path]::GetTempPath().TrimEnd('\') -and (Split-Path -Leaf $resolved) -match '^Zenox-[a-f0-9]{32}$') {
            Remove-Item -LiteralPath $resolved -Recurse -Force
        }
    }
}
