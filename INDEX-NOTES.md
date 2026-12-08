# INDEX-NOTES.md

# Indexing and Query Performance

## 1. Dataset Creation

I created a table named `orders_big` containing 200,000 randomly generated order records.

The table contains the following columns:

| Column | Description |
|---|---|
| `id` | Primary key with AUTO_INCREMENT |
| `customer_id` | Random customer ID between 1 and 5,000 |
| `status` | Random order status: pending, paid, or cancelled |
| `amount` | Random amount between 0 and 5,000 |
| `created_at` | Random order creation date and time |

I used a recursive CTE to generate 200,000 records for testing index performance.

## 2. Indexes Created

I created the following three indexes:

| Index Name | Column(s) | Purpose |
|---|---|---|
| `cust_ind` | `customer_id` | Improve customer-based searches |
| `ind_created_at` | `created_at` | Improve date-based searches |
| `ind_cust_id_status` | `customer_id`, `status` | Improve searches using both conditions |

## 3. Before and After Performance Comparison

### Test 1: Searching by customer_id

Query:

```sql
SELECT *
FROM orders_big
WHERE customer_id = 1234;
```

**Before creating the index:**

- Estimated rows examined: 199,917
- Actual matching rows returned: 46
- Access type: ALL (Full Table Scan)
- Index used: None

**After creating the index:**

Created the index:

```sql
CREATE INDEX cust_ind
ON orders_big(customer_id);
```

EXPLAIN results:

| Metric | Before | After |
|---|---:|---:|
| Access type | ALL | ref |
| Index used | None | cust_ind |
| Estimated rows examined | 199,917 | 46 |
| Actual matching rows | 46 | 46 |

**Observation:**

Before creating the index, MySQL performed a full table scan and estimated that it would examine 199,917 rows.

After creating the `cust_ind` index, MySQL used the `ref` access type and selected the `cust_ind` index.

The estimated rows examined decreased from 199,917 to 46, matching the actual number of records returned.

This demonstrates that an index can significantly reduce the number of rows MySQL needs to examine when searching a large table.

### Test 2: Searching by created_at

Created an index:

```sql
CREATE INDEX ind_created_at
ON orders_big(created_at);
```

Compared two queries.

**Query A: Using DATE()**

```sql
SELECT *
FROM orders_big
WHERE DATE(created_at) = '2026-06-15';
```

**Query B: Using a date range**

```sql
SELECT *
FROM orders_big
WHERE created_at >= '2026-06-15'
AND created_at < '2026-06-16';
```

**Observation:**

The second query can efficiently use the normal index on `created_at` because it directly compares the indexed column using a date range.

The first query applies the `DATE()` function to the indexed column, which generally prevents an efficient range lookup using the normal index.

The date-range approach is recommended for filtering records by a particular date.

### Test 3: Composite Index

Created a composite index:

```sql
CREATE INDEX ind_cust_id_status
ON orders_big(customer_id, status);
```

Tested three queries.

**Query A: Filtering by both columns**

```sql
EXPLAIN
SELECT *
FROM orders_big
WHERE customer_id = 1234
AND status = 'paid';
```

**Query B: Filtering by status alone**

```sql
EXPLAIN
SELECT *
FROM orders_big
WHERE status = 'paid';
```

**Query C: Filtering by customer_id alone**

```sql
EXPLAIN
SELECT *
FROM orders_big
WHERE customer_id = 1234;
```

**Observation:**

The composite index can support searches using `customer_id` alone and searches using both `customer_id` and `status`.

However, it generally cannot efficiently support a search using only `status`, because `status` is the second column in the index.

This demonstrates the Leftmost-Column Rule.

The order of columns in a composite index is important because MySQL can efficiently use the leftmost column or a leftmost sequence of columns.

## 4. Index I Decided Not to Add

I decided not to create another index on the `id` column because it is already the primary key.

MySQL automatically creates an index for the primary key.

Creating another index on the same column would be unnecessary and consume additional storage without providing a meaningful benefit.
