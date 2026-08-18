# SkillBazaar — Online Course / Tuition Marketplace
> A three-tier marketplace platform connecting independent instructors and coaching centers with students, with automatic commission-based revenue sharing.

**Course:** CSC 2210 — Object Oriented Programming 2
**Semester:** Summer 2025–2026 · **Section:** D · **Group:** 08
**Supervised by:** Dr. Md. Iftekharul Mobin

## Team Members
| Name | ID | Contribution |
|------|----|--------------|
| Samorpita Paul | 24-59060-3 | 28% — Database schema design (schema.sql, ER diagram, SQL schema diagram), UI navigation diagram, all 12 UI mockups |
| Sadia Islam Shorna | 23-51988-2 | 24% — Case study, functional requirements & user stories |
| Redwan Ahmed Chowdhury | 24-56819-1 | 24% — SQL queries (Section 6), work distribution & conclusion |
| Saurav Avik Biswas | 25-60982-1 | 24% — Report compilation, README.md |

## Table of Contents
1. [Case Study](#1-case-study)
2. [Functional Requirements](#2-functional-requirements)
3. [User Stories](#3-user-stories)
4. [UI Navigation Diagram](#4-ui-navigation-diagram)
5. [Database Design](#5-database-design)
6. [SQL Queries](#6-sql-queries)
7. [User Interface Design](#7-user-interface-design)
8. [Technology Stack](#8-technology-stack)
9. [How to Run (planned)](#9-how-to-run-planned)
10. [Future Work](#10-future-work)
11. [Report](#11-report)

## 1. Case Study

Bangladesh has seen rapid growth in demand for supplementary education — university students preparing for admission tests, professionals learning new technical skills, and school students seeking subject tutoring. Currently, independent instructors and small coaching centers rely on scattered channels — Facebook pages, WhatsApp groups, or word-of-mouth — to sell their courses, with no central platform to manage payments, track enrollment, or build credibility through reviews.

SkillBazaar is a three-tier online marketplace that solves this by connecting independent instructors and coaching centers with students, while the platform owner (Super Admin) earns a commission on every transaction. It follows a "one platform, many sellers" model similar to Daraz or Foodpanda, but applied to online education.

Instructors register on the platform and submit their institute details for approval by the Super Admin — a required step so the platform maintains quality and prevents scam listings. Once approved, an instructor can list unlimited courses, setting the price, category, available seats, and whether the course is a one-time purchase or a recurring subscription. Students browse the catalog, filter by category or price, add courses to a cart, and check out using mobile financial services (bKash/Nagad) or card payment. On every successful payment, the system automatically splits the amount — a fixed 20% commission is credited to the platform's revenue, and the remaining 80% is added to the instructor's pending balance. Instructors can request a payout of their accumulated balance at any time, which the Super Admin reviews and approves.

Beyond transactions, the platform builds trust through a review system — students who complete a course can rate and comment on it, helping future students choose quality courses and giving the Super Admin visibility into underperforming instructors. The Super Admin also monitors platform-wide metrics: total revenue, best-selling courses, and top-earning instructors, giving them the tools to run the business effectively. This model creates a sustainable revenue stream for all three parties, scaling naturally as more instructors and students join.

## 2. Functional Requirements

### 2.1 Super Admin
- FR1. Log in through a dedicated portal.
- FR2. View all pending instructor registrations and approve or reject them.
- FR3. Suspend or reactivate any instructor account.
- FR4. View/delete any course that violates platform policy.
- FR5. View platform-wide reports: total revenue, best-selling courses, top-earning instructors.
- FR6. View and approve/reject instructor payout requests.
- FR7. View courses/instructors with an average rating below a threshold (e.g. 2.5).

### 2.2 Admin (Instructor / Course Provider)
- FR8. Register and submit institute details for approval.
- FR9. Log in only after Super Admin approval.
- FR10. Create, edit, and delete own courses.
- FR11. Set course price, seat count, category, and pricing type (one-time/subscription).
- FR12. View a list of students enrolled in own courses.
- FR13. View current earnings balance (after 20% platform commission).
- FR14. Request a payout of the balance.
- FR15. View ratings/reviews left on own courses.

### 2.3 Customer (Student)
- FR16. Register and log in.
- FR17. Browse/search courses by title.
- FR18. Filter courses by category, price range, and rating.
- FR19. Add a course to cart, update quantity, or remove it.
- FR20. Check out and pay via bKash/Nagad/Card (simulated).
- FR21. View active discount offers applied at checkout.
- FR22. View enrolled/purchased courses ("My Learning").
- FR23. Leave a rating and review for a course enrolled in.

## 3. User Stories

**Super Admin**
- As a Super Admin, I want to review pending instructor applications so that only legitimate instructors can sell courses.
- As a Super Admin, I want to see total platform revenue so that I can track business performance.
- As a Super Admin, I want to suspend an instructor with repeated bad reviews so that the platform maintains quality.
- As a Super Admin, I want to approve instructor payout requests so that instructors receive their earnings.

**Admin (Instructor)**
- As an Instructor, I want to create a new course listing so that students can find and buy it.
- As an Instructor, I want to see how many seats are left so that I don't oversell a course.
- As an Instructor, I want to view my earnings balance so that I know how much I can withdraw.
- As an Instructor, I want to request a payout so that I receive my money from course sales.

**Customer (Student)**
- As a Student, I want to filter courses by price so that I can find one within my budget.
- As a Student, I want to add multiple courses to a cart so that I can check out together.
- As a Student, I want to pay with bKash so that I can complete my purchase easily.
- As a Student, I want to leave a review after finishing a course so that I can help other students decide.
- As a Student, I want to see my enrolled courses in one place so that I can access them anytime.

## 4. UI Navigation Diagram
![UI Navigation Diagram](docs/diagrams/ui-navigation-diagram.png)

A new user starts at Sign Up, then logs in. The Login form validates credentials against the Users table and reads UserType to decide the landing dashboard. Super Admins land on moderation and reporting tools (Approve/Reject Instructors, Manage Instructors, Sales & Commission Report, Approve Payouts). Instructors land on course management tools (Course CRUD, Seat Availability, Earnings & Payout, Reviews). Customers land on the course catalog, and move forward through Course Detail → Cart → Checkout → Invoice → My Learning → Rate & Review, with Back/Continue-Browsing arrows allowing backward navigation at each step. Modal or transient states — Invoice confirmation and the Rate & Review popup — are drawn with a dashed border. Every dashboard has a Logout arrow that resets the session back to the Login form.

## 5. Database Design

### 5.1 SQL Schema Diagram
![SQL Schema](docs/diagrams/sql-schema-diagram.png)

### 5.2 Table Descriptions

**Users**
| Column | Data Type | Constraint | Description |
|---|---|---|---|
| UserId | INT | PK, Auto Increment | Unique identifier for every user |
| FullName | VARCHAR(100) | NOT NULL | User's full name |
| Email | VARCHAR(100) | UNIQUE, NOT NULL | Login identifier |
| Password | VARCHAR(255) | NOT NULL | Hashed password |
| UserType | ENUM | SuperAdmin/Admin/Customer | Determines role-based routing |
| Status | ENUM | Pending/Approved/Suspended | Account moderation state |

**Institutes**
| Column | Data Type | Constraint | Description |
|---|---|---|---|
| InstituteId | INT | PK, Auto Increment | Unique identifier |
| OwnerId | INT | FK → Users(UserId) | Instructor who owns this institute |
| InstituteName | VARCHAR(100) | NOT NULL | Display name |
| Category | VARCHAR(50) | NOT NULL | Subject area |
| Status | ENUM | Pending/Approved/Suspended | Approval state set by Super Admin |

**Courses**
| Column | Data Type | Constraint | Description |
|---|---|---|---|
| CourseId | INT | PK, Auto Increment | Unique identifier |
| InstituteId | INT | FK → Institutes | Owning institute |
| Title | VARCHAR(150) | NOT NULL | Course name |
| Price | DECIMAL(10,2) | CHECK (Price >= 0) | Listed price |
| PricingType | ENUM | OneTime/Subscription | Billing model |
| SeatsAvailable | INT | DEFAULT 0 | Remaining capacity |
| MinSeats | INT | DEFAULT 5 | Low-seat alert threshold |

**Cart / Orders / OrderItems**
| Column | Data Type | Constraint | Description |
|---|---|---|---|
| CartId | INT | PK, Auto Increment | Basket line item |
| OrderId | INT | PK, Auto Increment | One row per checkout |
| TotalAmount | DECIMAL(10,2) | CHECK (>= 0) | Sum paid |
| PaymentMethod | ENUM | bKash/Nagad/Card/Cash | Payment channel |
| OrderItemId | INT | PK, Auto Increment | Junction table row (resolves Orders ↔ Courses many-to-many) |

**Reviews / Offers**
| Column | Data Type | Constraint | Description |
|---|---|---|---|
| ReviewId | INT | PK, Auto Increment | Unique identifier |
| Rating | INT | CHECK (1-5) | Star rating |
| OfferId | INT | PK, Auto Increment | Unique identifier |
| DiscountPercent | DECIMAL(5,2) | CHECK (0-100) | Percentage off |

### 5.3 ER Diagram (optional)
![ER Diagram](docs/diagrams/er-diagram.png)

### 5.4 Normalisation

The schema satisfies Third Normal Form (3NF):
- **1NF:** every column holds a single atomic value — an order's courses are not stored as a comma-separated list but broken into separate `OrderItems` rows.
- **2NF:** every non-key column depends on the whole primary key. Each table uses a single-column surrogate key (e.g. `CourseId`), so partial dependency cannot occur.
- **3NF:** no non-key column depends on another non-key column. `InstituteName` is stored only in `Institutes`, not repeated in `Courses` — `Courses` only stores the `InstituteId` foreign key, avoiding transitive dependency.
- The many-to-many relationship between `Orders` and `Courses` is correctly resolved with the `OrderItems` junction table rather than a repeating group.

## 6. SQL Queries

**Database & Table Creation**
```sql
CREATE DATABASE IF NOT EXISTS SkillBazaar;
USE SkillBazaar;

CREATE TABLE Users (
    UserId        INT AUTO_INCREMENT PRIMARY KEY,
    FullName      VARCHAR(100) NOT NULL,
    Email         VARCHAR(100) NOT NULL UNIQUE,
    Password      VARCHAR(255) NOT NULL,
    Phone         VARCHAR(20),
    Address       VARCHAR(200),
    UserType      ENUM('SuperAdmin','Admin','Customer') NOT NULL,
    Status        ENUM('Pending','Approved','Suspended') NOT NULL DEFAULT 'Approved',
    CreatedAt     DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);
```
Creates the database and the core `Users` table storing all three roles.

**User Registration & Authentication**
```sql
-- Sign Up
INSERT INTO Users (FullName, Email, Password, Phone, Address, UserType, Status)
VALUES ('Samorpita Islam', 'samorpita@student.com', 'hashed_pw_4',
        '01700000004', 'Mirpur, Dhaka', 'Customer', 'Approved');

-- Sign In (returns role for landing-page routing)
SELECT UserId, FullName, UserType
FROM Users
WHERE Email = 'samorpita@student.com' AND Password = 'hashed_pw_4';

-- Update Password
UPDATE Users SET Password = 'newHashedPassword123' WHERE UserId = 4;
```

**Course Browsing, Filtering & Search**
```sql
-- Filter by price range
SELECT * FROM Courses WHERE Price BETWEEN 1000 AND 2500;

-- Filter by category and availability
SELECT * FROM Courses WHERE Category = 'Programming' AND SeatsAvailable > 0;

-- Search by keyword
SELECT * FROM Courses WHERE Title LIKE '%web%' OR Description LIKE '%web%';
```

**Shopping Cart & Checkout**
```sql
-- Add to cart
INSERT INTO Cart (StudentId, CourseId, Quantity) VALUES (4, 2, 1);

-- Remove from cart
DELETE FROM Cart WHERE CartId = 1;

-- View cart with line totals
SELECT c.CartId, co.Title, co.Price, c.Quantity, (co.Price * c.Quantity) AS LineTotal
FROM Cart c JOIN Courses co ON c.CourseId = co.CourseId
WHERE c.StudentId = 4;

-- Checkout: create Order + OrderItems + decrement seats
INSERT INTO Orders (StudentId, TotalAmount, PaymentMethod, Status)
VALUES (4, 1500.00, 'bKash', 'Paid');

INSERT INTO OrderItems (OrderId, CourseId, Quantity, UnitPrice, Subtotal)
VALUES (LAST_INSERT_ID(), 1, 1, 1500.00, 1500.00);

UPDATE Courses SET SeatsAvailable = SeatsAvailable - 1 WHERE CourseId = 1;
```

**Instructor Earnings (JOIN + GROUP BY + SUM)**
```sql
SELECT i.InstituteName AS Instructor,
       SUM(oi.Subtotal) * 0.80 AS NetEarnings,
       SUM(oi.Subtotal) * 0.20 AS PlatformCommission
FROM OrderItems oi
JOIN Courses c ON oi.CourseId = c.CourseId
JOIN Institutes i ON c.InstituteId = i.InstituteId
GROUP BY i.InstituteName;
```
Splits every completed sale into the instructor's 80% share and the platform's 20% commission.

**Low Seat Alert**
```sql
SELECT Title, SeatsAvailable, MinSeats FROM Courses WHERE SeatsAvailable < MinSeats;
```

**Reviews (JOIN)**
```sql
SELECT u.FullName, r.Rating, r.Comment, r.ReviewDate
FROM Reviews r JOIN Users u ON r.StudentId = u.UserId
WHERE r.CourseId = 1;
```

**Super Admin: Low-Rated Instructors (JOIN + GROUP BY + HAVING)**
```sql
SELECT i.InstituteName, AVG(r.Rating) AS AvgRating
FROM Reviews r
JOIN Courses c ON r.CourseId = c.CourseId
JOIN Institutes i ON c.InstituteId = i.InstituteId
GROUP BY i.InstituteName
HAVING AVG(r.Rating) < 2.5;
```

**Offers & Discounts**
```sql
SELECT c.Title, c.Price, o.DiscountPercent,
       ROUND(c.Price * (1 - o.DiscountPercent / 100), 2) AS DiscountedPrice
FROM Offers o JOIN Courses c ON o.CourseId = c.CourseId
WHERE CURDATE() BETWEEN o.StartDate AND o.EndDate;
```

The complete script — all `CREATE TABLE` statements, sample data (minimum 3 rows per table), and every feature query — is at [`database/schema.sql`](database/schema.sql).

## 7. User Interface Design

### 7.1 Login
![Login](docs/screenshots/01-login.png)

### 7.2 Sign Up / Registration
![Sign Up](docs/screenshots/02-signup.png)

### 7.3 Super Admin Dashboard
![Super Admin Dashboard](docs/screenshots/03-superadmin-dashboard.png)

### 7.4 Super Admin — Manage Instructors
![Manage Instructors](docs/screenshots/04-superadmin-manage-instructors.png)

### 7.5 Super Admin — Platform Sales & Commission Report
![Sales Report](docs/screenshots/05-superadmin-sales-report.png)

### 7.6 Instructor — Course CRUD
![Course CRUD](docs/screenshots/06-instructor-course-crud.png)

### 7.7 Instructor — Seat Availability Dashboard
![Seat Dashboard](docs/screenshots/07-instructor-seat-dashboard.png)

### 7.8 Instructor — Earnings Dashboard
![Earnings Dashboard](docs/screenshots/08-instructor-earnings-dashboard.png)

### 7.9 Customer — Course Catalog (Search & Filter)
![Course Catalog](docs/screenshots/09-customer-catalog.png)

### 7.10 Customer — Course Details + Reviews
![Course Details](docs/screenshots/10-customer-course-details-reviews.png)

### 7.11 Customer — Cart
![Cart](docs/screenshots/11-customer-cart.png)

### 7.12 Customer — Checkout / Invoice
![Checkout](docs/screenshots/12-customer-checkout-invoice.png)

## 8. Technology Stack
- **Frontend:** C# WinForms (.NET)
- **Database:** MySQL 8.0
- **IDE:** Visual Studio 2022
- **Architecture:** 3-tier (Presentation / Business Logic / Data Access)

## 9. How to Run (planned)
1. Install MySQL 8.0 (or use XAMPP / MySQL Workbench).
2. Run the script:
   ```sql
   SOURCE database/schema.sql;
   ```
3. This creates the `SkillBazaar` database with 8 tables, sample data, and all feature queries.
4. Open the C# WinForms solution in Visual Studio 2022 and update the connection string to point to the local MySQL instance.
5. Build and run.

## 10. Future Work
- Build the C# WinForms application implementing every form shown in Section 7, connected to a live MySQL database via a dedicated Database Connection class.
- Implement full CRUD operations for courses, cart, and orders using parameterized queries to prevent SQL injection.
- Implement proper OOP structure: a base `User` class with `Student`, `Instructor`, and `SuperAdmin` subclasses using inheritance and polymorphism.
- Add real payment gateway integration in place of the current simulated bKash/Nagad/Card flow.
- Add form-level validation and exception handling throughout.
- Test the low-seat alert and payout-approval workflows end-to-end.

## 11. Report
[Download the full PDF report](docs/Project_Report.pdf)
