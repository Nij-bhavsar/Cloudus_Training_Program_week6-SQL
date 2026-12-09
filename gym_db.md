# Gym Management Database
---

# 1. Database relationship overview

Your database has six tables:

- `members` — stores gym member details.
- `trainers` — stores trainer details.
- `memberships` — stores each member's membership and monthly fee.
- `classes` — stores scheduled class sessions and the trainer conducting each session.
- `bookings` — connects members to the classes they book or attend.
- `payments` — stores payments made for membership periods.

## Entity relationship diagram

```mermaid
erDiagram
    MEMBERS ||--o{ MEMBERSHIPS : has
    MEMBERS ||--o{ BOOKINGS : makes
    CLASSES ||--o{ BOOKINGS : receives
    TRAINERS ||--o{ CLASSES : conducts
    MEMBERSHIPS ||--o{ PAYMENTS : has

    MEMBERS {
        int member_id PK
        varchar name
        varchar email
        varchar phone
        date join_date
    }

    TRAINERS {
        int trainer_id PK
        varchar name
        varchar specialization
        varchar phone
        varchar status
    }

    MEMBERSHIPS {
        int membership_id PK
        int member_id FK
        date start_date
        date end_date
        decimal monthly_fee
        varchar status
    }

    CLASSES {
        int class_id PK
        varchar class_name
        int trainer_id FK
        datetime class_time
        int max_capacity
        varchar status
    }

    BOOKINGS {
        int booking_id PK
        int member_id FK
        int class_id FK
        datetime booking_date
        varchar status
    }

    PAYMENTS {
        int payment_id PK
        int membership_id FK
        decimal amount
        date payment_date
        date period_start
        date period_end
        varchar payment_status
    }
```

**How to read the diagram:** `||` means one, and `o{` means zero or many. For example, one member can have multiple membership records, but each membership record belongs to one member.

## Relationship summary

| Parent table | Child table | Relationship | Why? |
|---|---|---|---|
| `members` | `memberships` | One-to-many (1:N) | A member can have membership records over time. |
| `members` | `bookings` | One-to-many (1:N) | A member can make many class bookings. |
| `classes` | `bookings` | One-to-many (1:N) | A class session can have bookings from many members. |
| `trainers` | `classes` | One-to-many (1:N) | One trainer can conduct many class sessions. |
| `memberships` | `payments` | One-to-many (1:N) | One membership can have monthly payment records. |

**Important:** `members` and `classes` have a many-to-many relationship. The `bookings` table resolves it:
- One member can book many classes.
- One class can be booked by many members.
- Each booking connects one member to one class.

---

# 2. Table-by-table relationships

## Table 1 — `members`

**Purpose:** Stores the personal details of gym members.

| Column | Meaning |
|---|---|
| `member_id` | Primary key; unique ID for each member. |
| `name` | Member's name. |
| `email` | Email address; must be unique when supplied. |
| `phone` | Contact number. |
| `join_date` | Date the member joined the gym. |

**Relationships:**
- `members.member_id` is referenced by `memberships.member_id`.
- `members.member_id` is referenced by `bookings.member_id`.

**Example:** Rahul has `member_id = 1`. His membership and bookings use this ID to identify him.

## Table 2 — `trainers`

**Purpose:** Stores trainer details.

| Column | Meaning |
|---|---|
| `trainer_id` | Primary key; unique ID for each trainer. |
| `name` | Trainer's name. |
| `specialization` | Trainer's area, such as Yoga or Zumba. |
| `phone` | Contact number. |
| `status` | `ACTIVE` or `LEFT`. |

**Relationship:**
- `trainers.trainer_id` is referenced by `classes.trainer_id`.

**Example:** John has `trainer_id = 1`. Yoga sessions conducted by John store `trainer_id = 1` in `classes`.

## Table 3 — `memberships`

**Purpose:** Stores a member's membership period, monthly fee, and membership status.

| Column | Meaning |
|---|---|
| `membership_id` | Primary key; unique membership record. |
| `member_id` | Foreign key referring to `members`. |
| `start_date` | Membership start date. |
| `end_date` | Membership end date; can be `NULL` for an ongoing membership. |
| `monthly_fee` | Monthly membership price. |
| `status` | `ACTIVE`, `PAUSED`, or `EXPIRED`. |

**Relationship:**
- Many membership records can belong to one member.
- `payments.membership_id` refers to a membership record.

**Example:** Rahul's membership has `membership_id = 1`, `member_id = 1`, and `monthly_fee = 1000`.

## Table 4 — `classes`

**Purpose:** Stores individual scheduled class sessions.

| Column | Meaning |
|---|---|
| `class_id` | Primary key; unique class-session ID. |
| `class_name` | Name, such as Yoga or Zumba. |
| `trainer_id` | Foreign key referring to `trainers`; nullable. |
| `class_time` | Date and time of the session. |
| `max_capacity` | Maximum number of members allowed. |
| `status` | `SCHEDULED`, `CANCELLED`, or `COMPLETED`. |

**Relationship:**
- Each class session can have many bookings.
- A trainer can conduct many class sessions.

**Example:** Your two Yoga sessions on December 2 and December 4 have different `class_id` values, even though their `class_name` is the same.

## Table 5 — `bookings`

**Purpose:** Connects members to class sessions and records whether they attended.

| Column | Meaning |
|---|---|
| `booking_id` | Primary key; unique booking ID. |
| `member_id` | Foreign key referring to `members`. |
| `class_id` | Foreign key referring to `classes`. |
| `booking_date` | Date and time the booking was made. |
| `status` | `BOOKED`, `ATTENDED`, `CANCELLED`, or `NO_SHOW`. |

**Relationships:**
- Each booking belongs to one member.
- Each booking belongs to one class session.

**Important constraint:**

```sql
UNIQUE (member_id, class_id)
```

This prevents the same member from having more than one booking row for the same class session.

## Table 6 — `payments`

**Purpose:** Stores the money paid for each membership period.

| Column | Meaning |
|---|---|
| `payment_id` | Primary key; unique payment ID. |
| `membership_id` | Foreign key referring to `memberships`. |
| `amount` | Amount paid or due. |
| `payment_date` | Date of payment. |
| `period_start` | First day of the paid period. |
| `period_end` | Last day of the paid period. |
| `payment_status` | `PAID`, `PENDING`, or `FAILED`. |

**Relationship:**
- One membership can have multiple payment records.
- Each payment record belongs to one membership.

**Example:** Rahul's November and December payments both refer to `membership_id = 1`, but have different `period_start` dates.

---

# 3. How the data flows

These are the main join paths used in your queries.

## To find popular classes

```text
classes
   |
   | class_id
   v
bookings
```

The `bookings` table tells us how many members attended each class.

## To find members who did not attend

```text
members
   |
   | member_id
   v
memberships

members
   |
   | member_id
   v
bookings
   |
   | class_id
   v
classes
```

We check whether an active member has any attended booking connected to a class in the last 30 days.

## To calculate revenue per trainer

```text
memberships
   |
   | member_id
   v
bookings
   |
   | class_id
   v
classes
   |
   | trainer_id
   v
trainers
```

The membership fee is allocated across the member's attended class bookings, then summed for each trainer. This is an allocation rule for the exercise, not a record of a separate payment made directly to each trainer.

---

# 4. Query 1 — Most popular classes

**Goal:** Find the class names with the highest number of attended bookings.

```sql
SELECT
    c.class_name,
    COUNT(b.booking_id) AS total_attendance
FROM classes c
JOIN bookings b
    ON c.class_id = b.class_id
WHERE b.status = 'ATTENDED'
GROUP BY c.class_name
ORDER BY total_attendance DESC;
```

**Expected result from your supplied sample data:**

| class_name | total_attendance |
|---|---:|
| Yoga | 5 |
| Strength Training | 2 |
| Zumba | 2 |

**Note:** This groups by `class_name`, so the two Yoga sessions are combined into one result.

---

# 5. Query 2 — Members with no attendance in the last 30 days

**Goal:** Find members who have an active membership but have not attended any class in the last 30 days.

```sql
SELECT
    m.name,
    m.email,
    m.phone
FROM members m
WHERE EXISTS (
    SELECT 1
    FROM memberships s
    WHERE s.member_id = m.member_id
      AND s.status = 'ACTIVE'
)
AND NOT EXISTS (
    SELECT 1
    FROM bookings b
    JOIN classes c
        ON b.class_id = c.class_id
    WHERE b.member_id = m.member_id
      AND b.status = 'ATTENDED'
      AND c.class_time >= NOW() - INTERVAL 30 DAY
      AND c.class_time <= NOW()
);
```

**Note:** This version uses `EXISTS` and `NOT EXISTS` to avoid duplicate member rows when a member has multiple membership records. The result changes depending on when you run it because it uses `NOW()`.

---

# 6. Query 3 — Revenue allocated to each trainer

**Goal:** Calculate how much of the members' monthly membership fees is allocated to each trainer.

**Business rule:** A member's monthly fee is divided equally among all class bookings that the member attended.

```sql
SELECT
    t.name AS trainer,
    ROUND(SUM(me.monthly_fee / x.total_classes), 2) AS total_revenue
FROM memberships me
JOIN bookings b
    ON me.member_id = b.member_id
JOIN classes c
    ON b.class_id = c.class_id
JOIN trainers t
    ON c.trainer_id = t.trainer_id
JOIN (
    SELECT
        member_id,
        COUNT(*) AS total_classes
    FROM bookings
    WHERE status = 'ATTENDED'
    GROUP BY member_id
) x
    ON me.member_id = x.member_id
WHERE b.status = 'ATTENDED'
GROUP BY t.trainer_id, t.name;
```

**Expected allocation using your sample data:**

| Trainer | Total allocated revenue |
|---|---:|
| John | ₹2,266.67 |
| David | ₹1,100.00 |
| Sarah | ₹833.33 |
| **Total** | **₹4,200.00** |

**Important notes:**
- This is an assumed revenue-allocation method, not a separate class fee or a record of money paid directly to each trainer.
- This query uses `memberships.monthly_fee` and counts all attended bookings for each member. It is suitable for the sample exercise when treating the fee as one period's fee.
- Your `payments` table contains November and December payment records. For accurate revenue in a particular month, use `payments.amount` and match attendance to the same payment period.
- The query allocates a share for every attended class booking. If a member attends multiple sessions with the same trainer, that trainer receives multiple shares.

---

# 7. Design decision

I have made this design of 6 tables which are `members`, `trainers`, `payments`, `classes`, `bookings`, `memberships`. all are connected with each other because these are the required tables, we can manage easily the gym members data.
`members` table stores the member's personal data, `trainers` table stores the trainer's personal data, `payments` table stores the payment paid by all members, `classes` table stores the information about the classes, `bookings` table stores the data for newly joind members according to their classes, `memberships` table stores the data in which the member is active or not.