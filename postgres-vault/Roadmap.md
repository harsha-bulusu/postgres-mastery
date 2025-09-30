
# Postgres Mastery Curriculum 

---

## **Phase 0 – Setup & Tools**

**Tasks:**

- Install Postgres (Docker or native)
    
- Install pgAdmin / TablePlus
    
- Enable `pg_stat_statements` and logging
    
- Install `pgbench`
    
- Create practice database:
    

```sql
CREATE DATABASE postgres_mastery;
\c postgres_mastery
```

**Tip:** Keep datasets in a folder and organized by topic for easy load.

---

## **Phase 1 – SQL Basics & Aggregates (Dataset: Employees & Departments)**

**Dataset:**  
[Employees & Departments](https://www.kaggle.com/datasets/anninasimon/employees-department-dataset)

**Tables:** `employees(employee_id, name, department_id, salary, hire_date)`, `departments(department_id, department_name)`

**Questions (Practicals):**

**Level 1 – Beginner:**

- List all employees.
    
- Show employees with salary > 50,000.
    
- List employees hired after 2020.
    
- List all departments.
    

**Level 2 – Intermediate:**

- Count employees per department.
    
- Average, min, max salary per department.
    
- Top 5 highest-paid employees per department.
    
- Employees who joined in the same year as their manager (add a `manager_id` column).
    

**Level 3 – Advanced:**

- Employees earning more than department average.
    
- Departments without employees.
    
- Rank employees by salary within departments (window functions).
    
- Find employees whose salary increased compared to their previous hire year (if historical salary table exists).
    

**Database Design Exercises:**

- Extend employees + departments with `projects` table.
    
- Normalize to 3NF, define relationships, primary & foreign keys.
    
- Add `history_salary` table for tracking salary changes (temporal data design).
    

---

## **Phase 2 – Joins, Subqueries & Complex Queries (Dataset: E-commerce Orders)**

**Dataset:**  
[Kaggle E-commerce Orders](https://www.kaggle.com/datasets/bytadit/ecommerce-order-dataset)

**Tables:** `customers, orders, products, order_items, payments`

**Questions:**

**Level 1:**

- List all orders with customer names.
    
- Products ordered by a specific customer.
    
- Orders without payments.
    

**Level 2:**

- Total revenue per customer.
    
- Products never ordered.
    
- Customers with more than 5 orders.
    
- Orders with quantity > 1 for the same product.
    

**Level 3:**

- Find repeat customers for the same product.
    
- Identify high-value orders (> 95th percentile).
    
- Nested subqueries: most expensive product each customer bought.
    
- CTE to find the top N products per category.
    

**Database Design Scenarios:**

- Design full e-commerce schema: customers, orders, payments, shipping, product categories.
    
- Implement multi-currency pricing.
    
- Add inventory tracking with triggers to decrement stock on orders.
    
- Design order history table for auditability.
    

---

## **Phase 3 – Window Functions, CTEs & Analytics**

**Dataset:** Stock Market / Sales Transactions  
[Download](https://www.kaggle.com/datasets/camnugent/sandp500)

**Questions:**

**Level 1:**

- Calculate daily cumulative sales.
    
- Rank products by monthly sales.
    

**Level 2:**

- Moving average per product/customer.
    
- Lead/lag comparison for previous day/week sales.
    
- Identify customers with increasing purchase trend.
    

**Level 3:**

- Recursive CTE to build hierarchy (departments, teams).
    
- Identify top N products per month per region.
    
- Calculate running totals and % contribution per category.
    

**Database Design Scenarios:**

- Schema for analytics: fact tables and dimension tables (Star schema).
    
- Implement slowly changing dimensions for customer data.
    
- Partition historical sales by year/month for faster queries.
    
- Design aggregate tables for monthly KPIs.
    

---

## **Phase 4 – Transactions, Constraints & Concurrency**

**Dataset:** Banking / Transactions  
[Download](https://www.kaggle.com/datasets/apoorvwatsky/bank-transaction-data)

**Questions:**

**Level 1:**

- Insert/update/delete transactions.
    
- Ensure account balance ≥ 0 (CHECK constraint).
    
- List accounts with balance < 1000.
    

**Level 2:**

- Implement transfers with `SERIALIZABLE` isolation.
    
- Detect duplicate transactions.
    
- Prevent overdraft in concurrent transactions.
    

**Level 3:**

- Simulate 100 concurrent transfers between accounts.
    
- Implement audit table with triggers to log every transaction.
    
- MVCC observation: see transaction visibility before and after commit.
    

**Database Design Scenarios:**

- Full banking schema: accounts, transactions, audit, branches.
    
- Historical transaction table for compliance.
    
- Indexing for high-frequency queries on accounts/transactions.
    

---

## **Phase 5 – Multi-tenant SaaS Analytics**

**Dataset:** Multi-tenant SaaS Metrics  
[Guide](https://docs.citusdata.com/en/stable/get_started/tutorial_multi_tenant.html)

**Questions:**

**Level 1:**

- List users per tenant.
    
- Count active users per tenant.
    

**Level 2:**

- Monthly active users per tenant.
    
- Tenants with highest growth.
    
- Aggregate revenue per tenant.
    

**Level 3:**

- Partition table by tenant_id and month.
    
- Find top N customers per tenant by usage.
    
- Optimize queries for 50k+ rows per tenant.
    

**Database Design Scenarios:**

- Compare schema strategies: shared table vs shared schema vs separate schema per tenant.
    
- Design multi-tenant partitioned tables.
    
- Implement row-level security per tenant.
    

---

## **Phase 6 – Sensor / Time-Series Data**

**Dataset:** IoT / Sensor Data  
[Download](https://www.kaggle.com/datasets/marcpaulo/sensor-data)

**Questions:**

**Level 1:**

- Count readings per sensor per hour.
    
- Max/min readings per sensor.
    

**Level 2:**

- Moving average per sensor.
    
- Detect readings above threshold.
    
- Group anomalies by day.
    

**Level 3:**

- Implement continuous aggregates using TimescaleDB.
    
- Detect sudden spikes per sensor.
    
- Compare partitioned vs non-partitioned table performance.
    

**Database Design Scenarios:**

- Time-series schema for multiple sensors.
    
- Partition by time and sensor_id.
    
- Aggregate table for daily/hourly metrics.
    

---

## **Phase 7 – Postgres Internals, Indexing & Performance**

**Dataset:** Use any from previous phases

**Hands-on Exercises:**

- Use `EXPLAIN ANALYZE` to optimize queries.
    
- Add indexes: B-tree, GIN, GiST, BRIN.
    
- Compare query plans before/after indexes.
    
- Partition large tables (by date/tenant).
    
- Simulate concurrent transactions & observe locks/MVCC.
    
- Set up streaming replication or logical replication.
    
- Benchmark with `pgbench`.
    

---

## **Phase 8 – Capstone Projects**

1. **E-commerce OLTP System**
    
    - Schema: customers, orders, payments, shipping, inventory.
        
    - Tasks: indexing, partitioning, ACID transactions, replication, audit history.
        
2. **Banking System**
    
    - Schema: accounts, transactions, audit, branches.
        
    - Tasks: concurrency simulation, PITR, WAL observation, replication, high-frequency transactions.
        
3. **Multi-tenant SaaS Analytics**
    
    - Schema: tenants, users, metrics, KPIs.
        
    - Tasks: multi-tenant partitioning, aggregate tables, row-level security, replication for HA.
        

---

✅ **Outcome of This Redesigned Curriculum:**

- Covers **all practical SQL scenarios**: basic → advanced → complex queries
    
- **Multiple database designs** for e-commerce, banking, SaaS, IoT
    
- **Hands-on exercises**: beginner → intermediate → advanced
    
- **Internals, replication, and performance tuning**
    
- Datasets attached for **immediate practice**
    