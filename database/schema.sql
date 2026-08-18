-- ============================================================
-- SkillBazaar : Online Course / Tuition Marketplace
-- CSC 2210 - Object Oriented Programming 2
-- Database: MySQL 8.0
-- ============================================================

CREATE DATABASE IF NOT EXISTS SkillBazaar;
USE SkillBazaar;

-- ============================================================
-- 1. TABLE CREATION
-- ============================================================

-- Users: stores all three roles (SuperAdmin, Admin/Instructor, Customer/Student)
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

-- Institutes: one row per Admin (instructor / coaching center / course provider)
CREATE TABLE Institutes (
    InstituteId   INT AUTO_INCREMENT PRIMARY KEY,
    OwnerId       INT NOT NULL,
    InstituteName VARCHAR(100) NOT NULL,
    Category      VARCHAR(50) NOT NULL,
    Address       VARCHAR(200),
    ContactPhone  VARCHAR(20),
    Status        ENUM('Pending','Approved','Suspended') NOT NULL DEFAULT 'Pending',
    FOREIGN KEY (OwnerId) REFERENCES Users(UserId)
);

-- Courses: items for sale, owned by exactly one Institute
CREATE TABLE Courses (
    CourseId       INT AUTO_INCREMENT PRIMARY KEY,
    InstituteId    INT NOT NULL,
    Title          VARCHAR(150) NOT NULL,
    Category       VARCHAR(50) NOT NULL,
    Price          DECIMAL(10,2) NOT NULL CHECK (Price >= 0),
    PricingType    ENUM('OneTime','Subscription') NOT NULL DEFAULT 'OneTime',
    DurationMonths INT NULL,                       -- used only when PricingType = 'Subscription'
    SeatsAvailable INT NOT NULL DEFAULT 0 CHECK (SeatsAvailable >= 0),
    MinSeats       INT NOT NULL DEFAULT 5,          -- low-availability alert threshold
    Description    VARCHAR(1000),
    ImagePath      VARCHAR(255),
    FOREIGN KEY (InstituteId) REFERENCES Institutes(InstituteId)
);

-- Cart: a student's active basket before checkout
CREATE TABLE Cart (
    CartId        INT AUTO_INCREMENT PRIMARY KEY,
    StudentId     INT NOT NULL,
    CourseId      INT NOT NULL,
    Quantity      INT NOT NULL DEFAULT 1 CHECK (Quantity > 0),
    AddedDate     DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (StudentId) REFERENCES Users(UserId),
    FOREIGN KEY (CourseId) REFERENCES Courses(CourseId)
);

-- Orders: one row per completed purchase/enrollment
CREATE TABLE Orders (
    OrderId       INT AUTO_INCREMENT PRIMARY KEY,
    StudentId     INT NOT NULL,
    OrderDate     DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    TotalAmount   DECIMAL(10,2) NOT NULL CHECK (TotalAmount >= 0),
    PaymentMethod ENUM('bKash','Nagad','Card','Cash') NOT NULL,
    Status        ENUM('Pending','Paid','Cancelled') NOT NULL DEFAULT 'Pending',
    FOREIGN KEY (StudentId) REFERENCES Users(UserId)
);

-- OrderItems: junction table -- an order has many courses, a course appears in many orders
CREATE TABLE OrderItems (
    OrderItemId   INT AUTO_INCREMENT PRIMARY KEY,
    OrderId       INT NOT NULL,
    CourseId      INT NOT NULL,
    Quantity      INT NOT NULL DEFAULT 1 CHECK (Quantity > 0),
    UnitPrice     DECIMAL(10,2) NOT NULL,
    Subtotal      DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (OrderId) REFERENCES Orders(OrderId),
    FOREIGN KEY (CourseId) REFERENCES Courses(CourseId)
);

-- Reviews: ratings & comments left by students on courses
CREATE TABLE Reviews (
    ReviewId      INT AUTO_INCREMENT PRIMARY KEY,
    StudentId     INT NOT NULL,
    CourseId      INT NOT NULL,
    Rating        INT NOT NULL CHECK (Rating BETWEEN 1 AND 5),
    Comment       VARCHAR(500),
    ReviewDate    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (StudentId) REFERENCES Users(UserId),
    FOREIGN KEY (CourseId) REFERENCES Courses(CourseId)
);

-- Offers: discount campaigns on a course for a date range
CREATE TABLE Offers (
    OfferId          INT AUTO_INCREMENT PRIMARY KEY,
    CourseId         INT NOT NULL,
    DiscountPercent  DECIMAL(5,2) NOT NULL CHECK (DiscountPercent BETWEEN 0 AND 100),
    StartDate        DATE NOT NULL,
    EndDate          DATE NOT NULL,
    FOREIGN KEY (CourseId) REFERENCES Courses(CourseId)
);


-- ============================================================
-- 2. SAMPLE DATA (>=3 rows per table: 1 SuperAdmin, 2 Institutes/Admins, 3 Students)
-- ============================================================

INSERT INTO Users (FullName, Email, Password, Phone, Address, UserType, Status) VALUES
('Platform Owner',   'owner@skillbazaar.com',   'hashed_pw_1', '01700000001', 'Dhaka, Bangladesh',      'SuperAdmin', 'Approved'),
('Rafiq Ahmed',      'rafiq@codersbd.com',      'hashed_pw_2', '01700000002', 'Uttara, Dhaka',          'Admin',      'Approved'),
('Nusrat Jahan',     'nusrat@examprep.com',     'hashed_pw_3', '01700000003', 'Dhanmondi, Dhaka',       'Admin',      'Pending'),
('Samorpita Islam',  'samorpita@student.com',   'hashed_pw_4', '01700000004', 'Mirpur, Dhaka',          'Customer',   'Approved'),
('Tosim Hossain',    'tosim@student.com',       'hashed_pw_5', '01700000005', 'Banani, Dhaka',          'Customer',   'Approved'),
('Fahim Rahman',     'fahim@student.com',       'hashed_pw_6', '01700000006', 'Mohammadpur, Dhaka',     'Customer',   'Approved');

INSERT INTO Institutes (OwnerId, InstituteName, Category, Address, ContactPhone, Status) VALUES
(2, 'Coders BD Academy',   'Programming',   'Uttara, Dhaka',    '01700000002', 'Approved'),
(3, 'ExamPrep Institute',  'Admission Prep','Dhanmondi, Dhaka', '01700000003', 'Pending');

INSERT INTO Courses (InstituteId, Title, Category, Price, PricingType, DurationMonths, SeatsAvailable, MinSeats, Description, ImagePath) VALUES
(1, 'C# OOP Fundamentals',        'Programming',    1500.00, 'OneTime',     NULL, 40, 10, 'Learn classes, inheritance, polymorphism in C#.', 'img/csharp.png'),
(1, 'Full Stack Web Development', 'Programming',    3000.00, 'Subscription', 6,   25, 5,  'HTML, CSS, JS, React and Node in 6 months.',       'img/webdev.png'),
(2, 'AIUB Admission Crash Course','Admission Prep', 2000.00, 'OneTime',     NULL, 60, 15, 'Complete prep for AIUB admission test.',           'img/admission.png');

INSERT INTO Cart (StudentId, CourseId, Quantity) VALUES
(4, 1, 1),
(5, 3, 1),
(6, 2, 1);

INSERT INTO Orders (StudentId, OrderDate, TotalAmount, PaymentMethod, Status) VALUES
(4, '2026-08-01 10:15:00', 1500.00, 'bKash', 'Paid'),
(5, '2026-08-05 14:30:00', 2000.00, 'Card',  'Paid'),
(6, '2026-08-10 09:00:00', 3000.00, 'Nagad', 'Pending');

INSERT INTO OrderItems (OrderId, CourseId, Quantity, UnitPrice, Subtotal) VALUES
(1, 1, 1, 1500.00, 1500.00),
(2, 3, 1, 2000.00, 2000.00),
(3, 2, 1, 3000.00, 3000.00);

INSERT INTO Reviews (StudentId, CourseId, Rating, Comment, ReviewDate) VALUES
(4, 1, 5, 'Excellent explanation of OOP concepts, very practical.', '2026-08-03 12:00:00'),
(5, 3, 2, 'Content was too basic for the price.',                  '2026-08-06 18:20:00'),
(6, 2, 4, 'Good course but the pace is fast.',                      '2026-08-11 20:10:00');

INSERT INTO Offers (CourseId, DiscountPercent, StartDate, EndDate) VALUES
(1, 20.00, '2026-08-10', '2026-08-31'),
(3, 15.00, '2026-08-01', '2026-08-20');


-- ============================================================
-- 3. FEATURE QUERIES (one per major feature)
-- ============================================================

-- 1. LOGIN: verify credentials and get role for landing-page routing
SELECT UserId, FullName, UserType
FROM Users
WHERE Email = 'samorpita@student.com' AND Password = 'hashed_pw_4';

-- 2. FILTER: courses by price range
SELECT * FROM Courses
WHERE Price BETWEEN 1000 AND 2500;

-- 3. FILTER: courses by category + availability (seats > 0)
SELECT * FROM Courses
WHERE Category = 'Programming' AND SeatsAvailable > 0;

-- 4. SEARCH: courses by keyword
SELECT * FROM Courses
WHERE Title LIKE '%web%' OR Description LIKE '%web%';

-- 5a. CART: add item
INSERT INTO Cart (StudentId, CourseId, Quantity) VALUES (4, 2, 1);

-- 5b. CART: delete item
DELETE FROM Cart WHERE CartId = 1;

-- 5c. CART: view cart with total
SELECT c.CartId, co.Title, co.Price, c.Quantity, (co.Price * c.Quantity) AS LineTotal
FROM Cart c
JOIN Courses co ON c.CourseId = co.CourseId
WHERE c.StudentId = 4;

-- 6. CHECKOUT: insert Order + insert OrderItems + decrement seats
-- (run as a sequence / transaction from the application layer)
INSERT INTO Orders (StudentId, TotalAmount, PaymentMethod, Status)
VALUES (4, 1500.00, 'bKash', 'Paid');

INSERT INTO OrderItems (OrderId, CourseId, Quantity, UnitPrice, Subtotal)
VALUES (LAST_INSERT_ID(), 1, 1, 1500.00, 1500.00);

UPDATE Courses SET SeatsAvailable = SeatsAvailable - 1 WHERE CourseId = 1;

-- 7. INSTITUTE EARNINGS: total sales grouped by institute (JOIN + GROUP BY + SUM)
SELECT i.InstituteName, SUM(oi.Subtotal) AS TotalEarnings
FROM OrderItems oi
JOIN Courses c ON oi.CourseId = c.CourseId
JOIN Institutes i ON c.InstituteId = i.InstituteId
GROUP BY i.InstituteName;

-- 8. LOW SEAT ALERT: courses where SeatsAvailable < MinSeats
SELECT Title, SeatsAvailable, MinSeats
FROM Courses
WHERE SeatsAvailable < MinSeats;

-- 9. REVIEWS: all reviews for one course with reviewer name (JOIN)
SELECT u.FullName, r.Rating, r.Comment, r.ReviewDate
FROM Reviews r
JOIN Users u ON r.StudentId = u.UserId
WHERE r.CourseId = 1;

-- 10. SUPER ADMIN: institutes with average rating < 2.5 (JOIN + GROUP BY + HAVING)
SELECT i.InstituteName, AVG(r.Rating) AS AvgRating
FROM Reviews r
JOIN Courses c ON r.CourseId = c.CourseId
JOIN Institutes i ON c.InstituteId = i.InstituteId
GROUP BY i.InstituteName
HAVING AVG(r.Rating) < 2.5;

-- 11. SUPER ADMIN: suspend/delete an institute owner
UPDATE Institutes SET Status = 'Suspended' WHERE InstituteId = 2;

-- 12. OFFERS: active offers today with calculated discounted price
SELECT c.Title, c.Price, o.DiscountPercent,
       ROUND(c.Price * (1 - o.DiscountPercent/100), 2) AS DiscountedPrice
FROM Offers o
JOIN Courses c ON o.CourseId = c.CourseId
WHERE CURDATE() BETWEEN o.StartDate AND o.EndDate;
