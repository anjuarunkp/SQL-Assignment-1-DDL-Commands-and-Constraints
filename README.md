 Employee Database | MySQL DDL Practice

This project uses MySQL to create an `employee` database and practise Data Definition Language (DDL). The script first creates a basic schema, demonstrates how to change and remove database objects, and then rebuilds the schema with additional constraints.

## Final database schema

| Table | Purpose | Key columns and constraints |
| --- | --- | --- |
| `department` | Stores departments | `department_id` is an auto-incrementing primary key. `department_name` is required. |
| `Location` | Stores work locations | `Location_id` is an auto-incrementing primary key. `Location_name` is required and unique. |
| `Employees` | Stores employee details | `employee_id` is an auto-incrementing primary key. `employee_name` is required. `department_id` and `Location_id` are foreign keys. |

Each department or location can be linked to multiple employees. When an employee row specifies a department or location ID, that ID must exist in the corresponding parent table. Both foreign key columns allow `NULL` in this schema.

### Employee constraints

| Column | Rule |
| --- | --- |
| `employee_name` | Requires a value and accepts up to 50 characters. |
| `gender` | Defines the choices `M` and `F` using `ENUM`. |
| `age` | Uses `CHECK (age >= 18)` to reject ages below 18 when a value is supplied. |
| `hire_date` | Uses `DEFAULT (CURRENT_DATE)` to fill in the current date when the column is omitted from an `INSERT`. |
| `salary` | Uses `DECIMAL(10,2)` to store salary with two decimal places. |
