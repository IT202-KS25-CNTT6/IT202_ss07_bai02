CREATE DATABASE IF NOT EXISTS ss07_bai02;
USE ss07_bai02;

CREATE TABLE Payments (
	pay_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    pay_amount DECIMAL(15,2) NOT NULL CHECK (pay_amount >= 0)
);

INSERT INTO Payments
VALUES (NULL, 1, 6000000),
(NULL, 1, 5000000),
(NULL, 2, 3000000),
(NULL, 2, 4000000),
(NULL, 3, 8000000),
(NULL, 3, 7000000),
(NULL, 4, 2000000);

-- Derived Table la subquery nam trong FROM
-- MySQL chay subquery truoc, tao bang tam trong bo nho
-- bang tam nay bat buoc phai co ten (alias)
-- khong co ten => MySQL khong biet goi no la gi => bao loi

-- code loi: thieu alias cho subquery
-- FROM (...) -- khong co ten => "Every derived table must have its own alias"

-- fix: them AS vip sau dau ) dong subquery
SELECT SUM(vip.total_spent) AS tong_doanh_thu_vip
FROM (
    SELECT student_id, SUM(pay_amount) AS total_spent
    FROM Payments
    GROUP BY student_id
    HAVING SUM(pay_amount) > 10000000
)
 AS vip; -- dat ten "vip" cho bang tam, ten gi cung duoc mien la co