$query = @'
SET NOCOUNT ON;
IF (SELECT COUNT(*) FROM dbo.Products) <> 4
  THROW 50000, 'Expected exactly four products.', 1;
IF (SELECT COUNT(DISTINCT Id) FROM dbo.Products) <> 4
  THROW 50001, 'Expected four distinct product IDs.', 1;
SELECT 'PASS: four distinct products' AS Result;
'@

$query | docker compose exec -T catalog-db bash -c 'export SQLCMDPASSWORD="$MSSQL_SA_PASSWORD"; exec /opt/mssql-tools18/bin/sqlcmd -S localhost -U sa -C -b -d CatalogDB'
exit $LASTEXITCODE
