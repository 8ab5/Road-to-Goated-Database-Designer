# Road to Goated Database Designer

Relational database designs by Akhilesh Battina: entity-relationship diagrams, the DBML they were designed in, and SQL Server scripts that build them.

| Design | Tables | Highlights |
|---|---|---|
| [Order Management](order-management/) | 8 | Many-to-many resolved with a junction table and composite key, order-time pricing, one-to-many payments |

Each design folder contains:

- `schema.dbml`: the design source, made in [dbdiagram.io](https://dbdiagram.io)
- `schema.sql`: a SQL Server script with primary and foreign keys
- `diagram.svg` / `diagram.png`: the ER diagram
- `README.md`: what each table is for and why it was designed that way

## Tools

DBML · dbdiagram.io · SQL Server / SSMS
