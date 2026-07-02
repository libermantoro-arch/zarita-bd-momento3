[README.md](https://github.com/user-attachments/files/29613049/README.md)
# 📄 README — Base de Datos Zarita Oro Laminado 18K
### Entregable Momento 3 · Submódulo: Base de Datos

---

## 1. Descripción Técnica de la Base de Datos

| Atributo | Detalle |
|---|---|
| **Motor de BD** | Microsoft SQL Server (versión 2019 o superior) |
| **Nombre de la base** | `ZaritaDB` |
| **Cantidad de tablas** | 6 tablas relacionales |
| **Stored Procedures** | 2 procedimientos almacenados |
| **Dominio del negocio** | Joyería en oro laminado 18K — venta directa al consumidor |
| **Canales de venta registrados** | Instagram, WhatsApp, Sitio Web, Punto físico |

---

## 2. Diagrama Entidad-Relación (Descripción Textual)

```
Proveedores ──< Inventario >── Productos ──< DetallePedidos >── Pedidos >── Clientes
                                   │
                               Categorias
```

- Un **Cliente** puede tener muchos **Pedidos**.
- Un **Pedido** puede contener muchos **Productos** a través de **DetallePedidos**.
- Cada **Producto** pertenece a una **Categoría**.
- Los movimientos de stock se registran en **Inventario**, con referencia opcional al **Proveedor**.

---

## 3. Diccionario de Datos

### 🗂️ Tabla: `Clientes`
| Columna | Tipo | Descripción |
|---|---|---|
| ClienteID | INT (PK, IDENTITY) | Identificador único del cliente |
| Nombre | VARCHAR(100) | Nombre del cliente |
| Apellido | VARCHAR(100) | Apellido del cliente |
| Telefono | VARCHAR(20) | Teléfono de contacto |
| Email | VARCHAR(120) | Correo electrónico |
| Ciudad | VARCHAR(80) | Ciudad de residencia (default: Medellín) |
| FechaRegistro | DATE | Fecha en que se registró en el sistema |

---

### 🗂️ Tabla: `Categorias`
| Columna | Tipo | Descripción |
|---|---|---|
| CategoriaID | INT (PK, IDENTITY) | Identificador de categoría |
| NombreCateg | VARCHAR(80) | Nombre de la categoría (Collares, Aretes, etc.) |
| Descripcion | VARCHAR(200) | Descripción breve de la categoría |

---

### 🗂️ Tabla: `Productos`
| Columna | Tipo | Descripción |
|---|---|---|
| ProductoID | INT (PK, IDENTITY) | Identificador único del producto |
| Nombre | VARCHAR(150) | Nombre descriptivo del producto |
| CategoriaID | INT (FK) | Referencia a la categoría |
| PrecioUnitario | DECIMAL(10,2) | Precio de venta en pesos colombianos |
| StockActual | INT | Unidades disponibles en inventario |
| Material | VARCHAR(80) | Material (default: Oro Laminado 18K) |
| Activo | BIT | 1 = activo / 0 = descontinuado |

---

### 🗂️ Tabla: `Pedidos`
| Columna | Tipo | Descripción |
|---|---|---|
| PedidoID | INT (PK, IDENTITY) | Identificador del pedido |
| ClienteID | INT (FK) | Referencia al cliente |
| FechaPedido | DATE | Fecha en que se realizó el pedido |
| Estado | VARCHAR(30) | Estado del pedido (Pendiente / En proceso / Enviado / Entregado / Cancelado) |
| CanalVenta | VARCHAR(40) | Canal por el que llegó el pedido (Instagram / WhatsApp / Sitio Web / Físico) |

---

### 🗂️ Tabla: `DetallePedidos`
| Columna | Tipo | Descripción |
|---|---|---|
| DetalleID | INT (PK, IDENTITY) | Identificador de la línea de detalle |
| PedidoID | INT (FK) | Referencia al pedido |
| ProductoID | INT (FK) | Referencia al producto |
| Cantidad | INT | Unidades compradas |
| PrecioVenta | DECIMAL(10,2) | Precio al momento de la venta (puede diferir del precio actual) |

---

### 🗂️ Tabla: `Proveedores`
| Columna | Tipo | Descripción |
|---|---|---|
| ProveedorID | INT (PK, IDENTITY) | Identificador del proveedor |
| NombreEmpresa | VARCHAR(120) | Razón social o nombre comercial |
| Contacto | VARCHAR(100) | Nombre de la persona de contacto |
| Ciudad | VARCHAR(80) | Ciudad del proveedor |
| Telefono | VARCHAR(20) | Teléfono del proveedor |

---

### 🗂️ Tabla: `Inventario`
| Columna | Tipo | Descripción |
|---|---|---|
| MovimientoID | INT (PK, IDENTITY) | Identificador del movimiento |
| ProductoID | INT (FK) | Referencia al producto afectado |
| ProveedorID | INT (FK, NULL) | Proveedor asociado (solo en entradas) |
| TipoMovim | VARCHAR(20) | Tipo de movimiento: Entrada / Salida / Ajuste |
| Cantidad | INT | Unidades del movimiento |
| FechaMovim | DATE | Fecha del movimiento |
| Observacion | VARCHAR(200) | Nota descriptiva del movimiento |

---

## 4. Procedimientos Almacenados

### `sp_ReporteComprasCliente`
| | |
|---|---|
| **Propósito** | Generar un reporte detallado de los pedidos de un cliente en un rango de fechas específico |
| **Parámetros de entrada** | `@ClienteID INT`, `@FechaInicio DATE`, `@FechaFin DATE` |
| **Retorna** | Tabla 1: Líneas de detalle por pedido. Tabla 2: Resumen consolidado (total pedidos, unidades, gasto total) |
| **Caso de uso real** | Consultar el historial de una cliente frecuente para ofrecerle beneficios por lealtad |

**Ejemplo de ejecución:**
```sql
EXEC sp_ReporteComprasCliente
    @ClienteID   = 1,
    @FechaInicio = '2025-01-01',
    @FechaFin    = '2025-12-31';
```

---

### `sp_RegistrarPedido`
| | |
|---|---|
| **Propósito** | Automatizar la inserción completa de un pedido: crea el encabezado, el detalle, descuenta el stock y registra el movimiento en inventario, todo dentro de una transacción |
| **Parámetros de entrada** | `@ClienteID INT`, `@CanalVenta VARCHAR(40)`, `@ProductoID INT`, `@Cantidad INT` |
| **Retorna** | ID del pedido creado y mensaje de éxito, o mensaje de error si el stock es insuficiente |
| **Caso de uso real** | Registrar una venta recibida por Instagram o WhatsApp desde un panel administrativo sencillo |

**Ejemplo de ejecución:**
```sql
EXEC sp_RegistrarPedido
    @ClienteID  = 5,
    @CanalVenta = 'Instagram',
    @ProductoID = 3,
    @Cantidad   = 1;
```

---

## 5. Consultas JOIN Incluidas

| # | Tipo de JOIN | Descripción |
|---|---|---|
| 1 | `INNER JOIN` | Nombre del cliente + total histórico de sus compras (ranking de mejores clientes) |
| 2 | `INNER JOIN` | Productos más vendidos agrupados por categoría + ingreso generado |
| 3 | `LEFT JOIN` | Todos los clientes, incluyendo los que NO han comprado (para campañas de reactivación) |
| 4 | `INNER JOIN` | Detalle completo de pedidos con cliente, producto, categoría y canal de venta |

---

## 6. Integración Conceptual con los Otros Submódulos (Nivel 1)

> **Contexto:** El proyecto integrador cuenta con tres (3) submódulos desarrollados de forma independiente. En este **Nivel 1** los módulos coexisten conceptualmente, pero no están conectados técnicamente mediante APIs o servicios compartidos.

### 6.1 Mapa de Submódulos

| Submódulo | Tecnología | Responsabilidad |
|---|---|---|
| **Base de Datos** *(este módulo)* | SQL Server | Almacena clientes, productos, pedidos e inventario |
| **Sitio Web** | HTML + CSS + Bootstrap | Interfaz pública de Zarita para mostrar el catálogo y capturar contactos |
| **Lógica / Aplicación** | *(definido por el equipo)* | Capa de negocio: procesamiento de pedidos, notificaciones |

---

### 6.2 ¿Cómo conviven conceptualmente?

**Sitio Web → Base de Datos**

El sitio web de Zarita (`index.html`) presenta el catálogo de productos con fotos y precios. En un escenario de integración técnica (Nivel 2+), el sitio consultaría la tabla `Productos` de `ZaritaDB` para mostrar stock en tiempo real y precios actualizados. Por ahora, los datos del catálogo en el sitio web y en la base de datos son **equivalentes y coherentes**, pero gestionados de forma separada.

**Formulario de contacto / pedido → Tabla `Clientes` y `Pedidos`**

Cuando un visitante del sitio web expresa interés en un producto (vía WhatsApp o formulario), ese contacto se registra manualmente en la tabla `Clientes`. El pedido resultante se registra usando el procedimiento almacenado `sp_RegistrarPedido`. En Nivel 2, este proceso sería automatizado mediante un backend que llamaría al SP directamente.

**Canal de venta como punto de integración**

La columna `CanalVenta` en la tabla `Pedidos` (`Instagram`, `WhatsApp`, `Sitio Web`, `Físico`) actúa como **puente conceptual**: registra el origen de cada venta y permite analizar qué canal digital genera más conversiones, dato que el submódulo web podría explotar en el futuro con analíticas.

---

### 6.3 Flujo de datos esperado (Nivel 2 — visión futura)

```
[Sitio Web Zarita]
       │
       │  POST /pedido (JSON: clienteID, productoID, cantidad)
       ▼
[Backend / API REST]
       │
       │  EXEC sp_RegistrarPedido (...)
       ▼
[ZaritaDB - SQL Server]
       │
       │  Respuesta: PedidoID creado
       ▼
[Notificación WhatsApp al cliente]
```

En el **Nivel 1 actual**, cada paso de este flujo se ejecuta manualmente:
el pedido llega por Instagram → se verifica stock consultando la BD → se registra con el SP → se confirma al cliente por WhatsApp.

---

## 7. Instrucciones de Instalación

```sql
-- 1. Abrir SQL Server Management Studio (SSMS)
-- 2. Conectarse al servidor local (localhost o .\SQLEXPRESS)
-- 3. Abrir el archivo: zarita_script_final.sql
-- 4. Ejecutar TODO el script (F5 o botón "Execute")
-- 5. Verificar que la base ZaritaDB aparece en el explorador de objetos
```

> ⚠️ El script incluye `DROP DATABASE IF EXISTS ZaritaDB` al inicio.
> Si ya existe una versión anterior, será eliminada y recreada desde cero.

---

## 8. Archivos Entregados

| Archivo | Descripción |
|---|---|
| `zarita_script_final.sql` | Script completo: DDL + DML + Stored Procedures + JOINs |
| `README.md` | Este documento de integración |

---

*Entregable Momento 3 — Zarita Oro Laminado 18K*
