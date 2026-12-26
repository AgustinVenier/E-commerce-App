# Ecommerce-App

Proyecto de aprendizaje para una tienda online con frontend React y servicios backend en Node.js.

## Estructura inicial

```text
frontend/             Aplicación web React + TypeScript + Vite
services/auth/        Servicio de cuentas opcionales
services/cart/        Servicio de carrito para usuarios y visitantes
services/catalog/     Servicio de catálogo e importación inicial de productos
services/orders/      Servicio de creación y confirmación de pedidos
infra/docker/         Archivos de infraestructura local con Docker
docs/architecture/    Diagramas y decisiones de arquitectura
```

La estructura es un esqueleto; todavía no contiene código de aplicación ni configuración de ejecución.

El catálogo inicial de ejemplo está en `services/catalog/data/products.json`: cuatro productos ficticios seleccionados del conjunto CC0 de Aptdot. Sus imágenes ilustrativas CC0 están en `services/catalog/data/images/`; el archivo conserva la atribución y los enlaces de origen de Wikimedia Commons.

## MVP planificado

- Catálogo, carrito para visitantes y clientes, y creación de pedidos sin pago.
- Las cuentas son opcionales; comprar no requiere iniciar sesión.
- Los pagos y el panel administrativo quedan para una etapa posterior.
- Motores planeados: SQL Server para catálogo, autenticación y pedidos, con bases y credenciales separadas por servicio. Redis se usará para el carrito.

Consulta [docs/architecture/c4.md](docs/architecture/c4.md) para el alcance y el diagrama C4 en borrador.
