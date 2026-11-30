# Executa a API Baozi Store com o JDK local
$jdk = Join-Path $env:LOCALAPPDATA "Programs\jdk-17"
if (Test-Path $jdk) {
    $env:JAVA_HOME = $jdk
    $env:Path = "$jdk\bin;$env:Path"
}

if (-not $env:JAVA_HOME) {
    Write-Host "JAVA_HOME nao configurado. Instale o JDK 17 ou ajuste o caminho neste script." -ForegroundColor Red
    exit 1
}

.\mvnw.cmd spring-boot:run
