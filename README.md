# LLION Dairy API

API de **LLION Dairy** (Livestock, Lactation, Inventory, Operations & Nutrition).

- **Alcance actual (opción C):** solo dominio ganadero/lechero. Sin contabilidad, compras ni ventas ERP.
- **Base técnica:** mismo stack que `llionAPI` (ASP.NET Core + BaseLib + MySQL + JWT + Dapper/SPs).
- **Futuro:** puente a **llionPlus** vía `OrganizationId` compartido y `/api/LlionPlus/*`.

## Ubicación

`D:\DESARROLLO\APIs\LLIONDairyAPI`

## Arranque

1. Crear BD y objetos:

```text
DataBase/Tables/001_dairy_schema.sql
DataBase/StoreProcedures/002_dairy_core_procs.sql
DataBase/StoreProcedures/003_dairy_events_procs.sql
```

2. Ajustar `appsettings.json` (`ConnectionStrings`, `Jwt:Key`).

3. Ejecutar:

```bash
dotnet run --launch-profile https
```

- Health (anónimo): `GET /api/HealthCheck`
- Swagger (Development): `/swagger`

## Módulos (inspirados en ProGan)

| Módulo | Controllers | Flujo ProGan |
|---|---|---|
| Finca | `Sectors`, `Pastures`, `Lots` | 1. Sectores / potreros |
| Hato | `Breeds`, `Animals` | 3. Ficha animal |
| Reproducción | `Reproduction` | 4. Servicios / palpación / partos |
| Sanidad | `Health` | Vacunas |
| Producción | `DairyProduction` | Pesos / leche |
| Movimientos | `Movements` | Reubicación / venta / muerte |
| Integración | `LlionPlus` | Puente futuro a llionPlus |

Orden recomendado de datos: **Sector → Potrero → (Raza/Lote) → Animal (compra) → Palpación → resto**.

## Conexión futura con llionPlus

Configuración en `LlionPlus`:

```json
"LlionPlus": {
  "Enabled": false,
  "BaseUrl": "http://localhost:5000",
  "SyncEmployees": false,
  "SyncMerchandiseAsFeed": false,
  "SyncCustomersAsBuyers": false,
  "SyncVendorsAsSellers": false
}
```

Campos puente ya previstos:

- `OrganizationId` en todas las entidades
- `Animal.LlionMerchandiseId`
- `Vaccine.LlionMerchandiseId`
- `AnimalSale.LlionCustomerId` / `LlionInvoiceId`
- tabla `dairy_llion_link`

JWT usa el mismo patrón `Issuer`/`Audience` que llionAPI para poder compartir tokens más adelante.

## Frontend

El Angular de Dairy irá en `D:\DESARROLLO\Angular\LLIONDairy` (shell tipo `llionPlus`, solo menú Dairy).
