#  Reporte de Ingeniería: Estabilización de LegacyRetail S.A.

**Estudiante:** Aylin Rocio Martinez 
**Fecha:** 20 de enero de 2026 
**Proyecto:** Migración de Datos y Optimización de Performance

---

## 1. Contexto y Objetivo del Negocio
LegacyRetail S.A. enfrentaba un colapso técnico debido a una gestión de datos arcaica en archivos planos (`Flat Files`). Esto generaba inconsistencias y bloqueos en el servidor de facturación por consultas ineficientes de tipo CROSS JOIN.

**Misiones Mandatorias:**
* **Misión A:** Diseñar un esquema relacional normalizado (3NF).
* **Misión B:** Realizar una auditoría de performance comparando el error del Junior frente a la solución optimizada.

---

## 2. Misión A: Ingeniería Inversa (Diseño de Datos)
Se analizó el archivo `raw_sales_dump.csv` y se desglosó en entidades lógicas para cumplir con la **Tercera Forma Normal (3NF)**.

### Diagrama Entidad-Relación (DER)

```mermaid
erDiagram
    CLIENTES ||--o{ VENTAS : "realiza"
    PRODUCTOS ||--o{ VENTAS : "se incluye en"
    
    CLIENTES {
        int ClienteID PK
        string NombreCliente
        string Email
    }
    PRODUCTOS {
        int ProductoID PK
        string NombreProducto
        decimal PrecioUnitario
    }
    VENTAS {
        int VentaID PK
        int ClienteID FK
        int ProductoID FK
        int Cantidad
    }
```




## 3. Misión B: Auditoría de Performance (Tuning)

### 1. Replicación del Escenario de Falla
Para cumplir con la auditoría, se recreó el error del desarrollador junior utilizando un **CROSS JOIN**. Este tipo de consulta genera un producto cartesiano (combina todas las filas de una tabla con todas las de la otra), lo que satura los recursos de CPU y memoria al procesar volúmenes reales de datos.

### 2. Metodología de Medición
Se utilizaron herramientas de diagnóstico nativas de SQL Server para obtener métricas precisas de ingeniería:
* **SET STATISTICS IO ON:** Utilizado para medir las lecturas lógicas (cantidad de páginas de memoria que el motor debe procesar).
* **SET STATISTICS TIME ON:** Utilizado para auditar el tiempo exacto de ejecución y el uso de CPU.
* **Población de Control:** Se insertaron **5,000 registros** en la tabla de Ventas para asegurar que el motor realizara un esfuerzo de procesamiento real durante la prueba.

### 3. Evidencia y Resultados de la Auditoría
De acuerdo con la captura de pantalla de los mensajes del sistema tras la ejecución exitosa:

| Métrica | CROSS JOIN (Error de Performance) | INNER JOIN (Solución Óptima) |
| :--- | :--- | :--- |
| **Registros Procesados** | 1,000 (Muestra limitada) | 1,000 (Muestra limitada) |
| **Lecturas Lógicas (Ventas)** | 5 | 1 |
| **Lecturas Lógicas (Productos)** | 2 | 1 |
| **Tiempo de CPU** | 4 ms | < 1 ms |

> **Análisis Técnico:** El uso de un **INNER JOIN** permitió al motor de SQL Server utilizar los índices de las llaves primarias (PK) y foráneas (FK), reduciendo las lecturas lógicas al mínimo necesario. Esto elimina el bucle de procesamiento ineficiente que anteriormente provocaba la caída del servicio de facturación.

### 4. Captura de Pantalla (Métricas Finales)
![Evidencia de Performance](entregables/captura_performance.png)
*Captura de la pestaña 'Messages' confirmando la reducción de Logical Reads y el éxito de la carga de 5,000 registros.*