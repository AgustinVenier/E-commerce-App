$seedPath = Join-Path $PSScriptRoot '../data/products.json'
$products = (Get-Content -Raw $seedPath | ConvertFrom-Json).products
$rows = $products | ForEach-Object { "(N'$($_.id.Replace("'", "''"))', $($_.stock))" }
$values = $rows -join ",`n"

$query = @"
IF DB_ID(N'CatalogDB') IS NULL CREATE DATABASE CatalogDB;
GO
USE CatalogDB;
GO
IF OBJECT_ID(N'dbo.Products', N'U') IS NULL
  CREATE TABLE dbo.Products (Id nvarchar(50) NOT NULL PRIMARY KEY);
GO
IF COL_LENGTH(N'dbo.Products', N'Stock') IS NULL
  ALTER TABLE dbo.Products ADD Stock int NULL;
GO
UPDATE p SET Stock = seed.Stock
FROM dbo.Products AS p JOIN (VALUES
$values
) AS seed (Id, Stock) ON p.Id = seed.Id
WHERE p.Stock IS NULL;
INSERT INTO dbo.Products (Id, Stock)
SELECT seed.Id, seed.Stock FROM (VALUES
$values
) AS seed (Id, Stock)
WHERE NOT EXISTS (SELECT 1 FROM dbo.Products AS p WHERE p.Id = seed.Id);
GO
"@

$query | docker compose exec -T catalog-db bash -c 'export SQLCMDPASSWORD="$MSSQL_SA_PASSWORD"; exec /opt/mssql-tools18/bin/sqlcmd -S localhost -U sa -C -b'
exit $LASTEXITCODE
