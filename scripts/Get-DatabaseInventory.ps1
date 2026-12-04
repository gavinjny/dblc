
$ErrorActionPreference = "Stop"

Install-Module SqlServer -Scope AllUsers -Force -AllowClobber

Import-Module SqlServer

$query = @"
SELECT
    d.name AS DatabaseName,
    d.state_desc AS Status,
    d.recovery_model_desc AS RecoveryModel,
    CONVERT(varchar(19), d.create_date, 120) AS CreatedDate,
    CAST(SUM(f.size) * 8.0 / 1024 AS decimal(18,2)) AS SizeMB
FROM sys.databases d
JOIN sys.master_files f
    ON d.database_id = f.database_id
WHERE d.database_id > 4
GROUP BY
    d.name,
    d.state_desc,
    d.recovery_model_desc,
    d.create_date
ORDER BY d.name
"@

$databases = Invoke-Sqlcmd `
    -ServerInstance "localhost" `
    -Database "master" `
    -Query $query `
    -TrustServerCertificate `
    -AbortOnError |
    Select-Object DatabaseName, Status, RecoveryModel, CreatedDate, SizeMB

@{
    LastUpdated = [DateTime]::UtcNow.ToString("yyyy-MM-ddTHH:mm:ssZ")
    Databases = @($databases | Where-Object { $_ })
} | ConvertTo-Json -Depth 4 -Compress
