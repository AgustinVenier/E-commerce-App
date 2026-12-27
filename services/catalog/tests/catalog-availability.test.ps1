$query = @'
SET NOCOUNT ON;
IF NOT EXISTS (SELECT 1 FROM dbo.Products WHERE Stock > 0)
  THROW 50002, 'Expected an available product.', 1;
IF NOT EXISTS (SELECT 1 FROM dbo.Products WHERE Stock = 0)
  THROW 50003, 'Expected an unavailable product.', 1;
SELECT 'PASS: available and unavailable products' AS Result;
'@

$query | docker compose exec -T catalog-db bash -c 'export SQLCMDPASSWORD="$MSSQL_SA_PASSWORD"; exec /opt/mssql-tools18/bin/sqlcmd -S localhost -U sa -C -b -d CatalogDB'
exit $LASTEXITCODE
