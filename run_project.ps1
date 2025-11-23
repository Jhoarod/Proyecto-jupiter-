[Console]::InputEncoding = [System.Text.Encoding]::UTF8
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

Write-Host "Verificando si Docker esta corriendo..."

$maxTries = 5
$count = 0
$dockerOk = $false
$dockerPath = "C:\Program Files\Docker\Docker\Docker Desktop.exe"

do {    
    try {
        docker version --format '{{.Server.Version}}' 2>$null | Out-Null
        if ($?) { 
            $dockerOk = $true 
        }
    } catch {
        $dockerOk = $false
    }

    if (-not $dockerOk) {
        if ($count -eq 0) {
            Write-Host "Docker no esta corriendo. Intentando abrir Docker Desktop..."
            Start-Process -FilePath $dockerPath
        }
        Start-Sleep -Seconds 5
        $count++
        Write-Host "Esperando Docker... intento $count de $maxTries"
    }
} until ($dockerOk -or $count -ge $maxTries)

if (-not $dockerOk) {
    Write-Host "Docker no logro iniciar en el tiempo esperado."
    exit 1
}

Write-Host "Docker esta corriendo."
docker compose up --build -d
