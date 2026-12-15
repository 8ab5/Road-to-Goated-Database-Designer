# Order Management Database

A relational schema for a small business that sells products from suppliers to customers: orders, the items on each order, payments, order records, and the employees who handle them.

Designed in [dbdiagram.io](https://dbdiagram.io/d/Road-to-Data-base-Architect-6adfbbf6ed134e407e119aca) with DBML, exported to SQL Server.

![Order management ER diagram](diagram.svg)

## Files

| File | What it is |
|---|---|
| [`schema.dbml`](schema.dbml) | The source design in DBML |
| [`schema.sql`](schema.sql) | SQL Server (T-SQL) `CREATE TABLE` script with primary and foreign keys |
| [`diagram.svg`](diagram.svg) / [`diagram.png`](diagram.png) | The entity-relationship diagram |

## Tables

| Table | Purpose | Key |
|---|---|---|
| `Orders` | One row per order, linked to the customer who placed it and the employee who handled it | `OrderId` |
| `OrderDetails` | The products on each order, with quantity and the price charged | `(OrderId, ProductId)` |
| `Customers` | People or businesses who place orders | `CustomerId` |
| `Products` | Items for sale, each from one supplier | `ProductId` |
| `Suppliers` | Companies that supply products | `SupplierId` |
| `Employees` | Staff who handle orders | `EmployeeId` |
| `Payments` | Payments made against an order | `PaymentId` |
| `Records` | Dated records logged for an order | `RecordId` |

## Relationships

- A customer can place many orders; every order belongs to exactly one customer (`Orders.CustomerId` is required).
- An employee can handle many orders; `Orders.EmployeeId` is optional, so an order can exist before it is assigned.
- An order can contain many products and a product can appear on many orders. `OrderDetails` resolves this many-to-many relationship.
- A supplier can supply many products; every product has one supplier.
- An order can have many payments and many records.

## Design decisions

- **Composite primary key on `OrderDetails`.** `(OrderId, ProductId)` stops the same product from being listed twice on one order; quantity changes go on the existing row.
- **Price stored on the order line.** `OrderDetails.UnitPrice` records what the customer was charged at the time of the order, separate from `Products.CostPerUnit`, so later price changes don't rewrite order history.
- **Payments in their own table.** An order can be paid in more than one payment, so payments are one-to-many instead of columns on `Orders`.
- **Normalized lookups.** Customer, employee, product and supplier details live in one place each and are referenced by key, so a name change is a single-row update.

## Run it

Open `schema.sql` in SQL Server Management Studio (or `sqlcmd`) against an empty database and execute it. It creates the tables first, then adds the foreign keys.

<details>
<summary>Mermaid version of the diagram</summary>

```mermaid
erDiagram
    Customers ||--o{ Orders : places
    Employees |o--o{ Orders : handles
    Orders ||--|{ OrderDetails : contains
    Products ||--o{ OrderDetails : "appears on"
    Suppliers ||--o{ Products : supplies
    Orders ||--o{ Payments : "paid by"
    Orders ||--o{ Records : "logged in"

    Orders {
        integer OrderId PK
        integer CustomerId FK
        integer EmployeeId FK
        varchar OrderType
        datetime2 OrderDate
        datetime2 ShippedDate
        varchar ShippedDetails
    }
    OrderDetails {
        integer OrderId PK, FK
        integer ProductId PK, FK
        integer Quantity
        money UnitPrice
    }
    Customers {
        integer CustomerId PK
        varchar CustomerName
        varchar CustomerType
    }
    Payments {
        integer PaymentId PK
        integer OrderId FK
        money PaymentAmount
        datetime2 PaymentDate
    }
    Records {
        integer RecordId PK
        integer OrderId FK
        datetime2 RecordDate
    }
    Products {
        integer ProductId PK
        integer SupplierId FK
        varchar ProductName
        money CostPerUnit
    }
    Suppliers {
        integer SupplierId PK
        varchar SupplierName
    }
    Employees {
        integer EmployeeId PK
        varchar EmployeeName
        money Salary
    }
```

</details>
