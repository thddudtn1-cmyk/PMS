# 로컬 Spring Boot 서버 실행 스크립트
param(
    [string]$JavaHome = $env:JAVA_HOME
)

$ErrorActionPreference = "Stop"
$projectRoot = Split-Path -Parent $PSScriptRoot

if (-not $JavaHome) {
  $candidates = @(
    "C:\Program Files\Microsoft\jdk-17.0.19.10-hotspot",
    "C:\Program Files\Java\jdk-17",
    "C:\Program Files\Eclipse Adoptium\jdk-17*"
  )
  foreach ($path in $candidates) {
    $resolved = Get-Item $path -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($resolved) {
      $JavaHome = $resolved.FullName
      break
    }
  }
}

if (-not $JavaHome -or -not (Test-Path $JavaHome)) {
  Write-Error "JDK 17을 찾을 수 없습니다. JAVA_HOME 환경 변수를 설정하거나 -JavaHome 인자를 지정하세요."
}

$env:JAVA_HOME = $JavaHome
$env:SPRING_PROFILES_ACTIVE = "local"

Set-Location $projectRoot
Write-Host "JAVA_HOME=$env:JAVA_HOME"
Write-Host "Starting Spring Boot (profile=local)..."

& "$projectRoot\mvnw.cmd" spring-boot:run "-Dspring-boot.run.profiles=local"
