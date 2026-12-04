$ErrorActionPreference = "Stop"

Import-Module SqlServer

$query = @"
SELECT
    d.name AS DatabaseName,
    d.state_desc AS Status,
    d.recovery_model_desc AS RecoveryModel,
    CONVERT(varchar(19), d.create_date, 120) AS CreatedDate,
    (
        SELECT SUM(CAST(size AS bigint)) * 8.0 / 1024
        FROM sys.master_files
        WHERE database_id = d.database_id
    ) AS SizeMB
FROM sys.databases d
WHERE d.database_id > 4
ORDER BY d.name
"@

$result = Invoke-Sqlcmd `
    -ServerInstance "localhost" `
    -Database "master" `
    -Query $query `
    -TrustServerCertificate `
    -AbortOnError

$databases = foreach ($db in $result) {
    [PSCustomObject]@{
        DatabaseName  = [string]$db.DatabaseName
        Status        = [string]$db.Status
        RecoveryModel = [string]$db.RecoveryModel
        CreatedDate   = [string]$db.CreatedDate
        SizeMB        = [math]::Round([double]$db.SizeMB, 2)
    }
}

@{
    LastUpdated = [DateTime]::UtcNow.ToString("yyyy-MM-ddTHH:mm:ssZ")
    Databases   = @($databases | Where-Object { $_ })
} | ConvertTo-Json -Depth 5 -Compress