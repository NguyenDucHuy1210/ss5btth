CREATE database users;
use users;

DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL
);

CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    total_amount INT NOT NULL,
    status VARCHAR(20), 
    user_id INT NULL,   
    note TEXT,          
    CONSTRAINT fk_user_id
        FOREIGN KEY (user_id) REFERENCES users(id)
);

INSERT INTO users (name) VALUES 
('Nguyen Van A'), ('Tran Thi B'), ('Le Van C'), ('Pham Thi D'), ('Hoang Van E');

INSERT INTO orders (total_amount, status, user_id, note) VALUES
(4500000, 'Success', 1, 'Giao gap chieu nay'),
(2500000, 'Success', NULL, 'Don ao he thong'),
(3000000, 'CANCELLED', 2, 'Can gap nhung huy'),
(6000000, 'Success', 3, 'Giao gap qua tai'),
(1500000, 'Success', 4, 'Giao gap gia thap'),
(3500000, 'Success', 5, 'Giao binh thuong'),
(4000000, 'Success', 1, 'Lam gap ho minh'),
(4200000, 'Pending', NULL, 'Don ao test 1'),
(2100000, 'Success', 2, 'Gap gap gap'),
(4800000, 'Success', NULL, 'He thong tu sinh'),
(5000000, 'Success', 3, 'Muc tran gap'),
(2000000, 'Success', NULL, 'Muc san don ao'),
(3200000, 'Success', 4, 'Co tu gap o day'),
(4100000, 'Success', 5, 'Don cao gap'),
(2700000, 'Success', NULL, 'Don ao nhe'),
(3300000, 'Success', 1, 'Can ship gap'),
(4900000, 'Success', NULL, 'Don ao nguy hiem'),
(2200000, 'Success', 2, 'Don hang gap'),
(3800000, 'Success', NULL, 'Tu dong tao'),
(4300000, 'Success', 3, 'Xu ly gap'),
(2400000, 'Success', 4, 'Don nay gap'),
(4600000, 'Success', NULL, 'Don he thong'),
(2900000, 'Success', 5, 'Phai gap nhe'),
(3100000, 'Success', NULL, 'Don ao 123'),
(4400000, 'Success', 1, 'Sieu gap'),
(2300000, 'Success', NULL, 'Check gap'),
(3700000, 'Success', 2, 'Gui gap'),
(4700000, 'Success', NULL, 'He thong ao'),
(2600000, 'Success', 3, 'Don gap lam'),
(3900000, 'Success', NULL, 'Don ao test'),
(2050000, 'Success', 4, 'Gap nhe'),
(4150000, 'Success', NULL, 'Lanh dao gap'),
(3400000, 'Success', 5, 'Khan cap gap'),
(4250000, 'Success', NULL, 'Don ao nua'),
(2800000, 'Success', 1, 'Ho tro gap'),
(3600000, 'Success', NULL, 'Loi he thong'),
(4950000, 'Success', 2, 'Sieu sieu gap'),
(2150000, 'Success', NULL, 'Tao tu dong'),
(3050000, 'Success', 3, 'Dinh kem gap'),
(4350000, 'Success', NULL, 'Test don ao'),
(2250000, 'Success', 4, 'Bao gap'),
(4550000, 'Success', NULL, 'Don ao moi'),
(2350000, 'Success', 5, 'Lam gap luon'),
(4750000, 'Success', NULL, 'Don ao nua ne'),
(2450000, 'Success', 1, 'Chay gap'),
(3150000, 'Success', NULL, 'He thong 01'),
(4450000, 'Success', 2, 'Uu tien gap'),
(2550000, 'Success', NULL, 'Don gia lap'),
(3250000, 'Success', 3, 'Chu y gap'),
(4850000, 'Success', NULL, 'Ao hoa'),
(2650000, 'Success', 4, 'Don hang gap day'),
(3950000, 'Success', NULL, 'Don tu sinh'),
(2750000, 'Success', 5, 'Gui hang gap'),
(4050000, 'Success', NULL, 'Loi ao'),
(2850000, 'Success', 1, 'Chuyen gap'),
(3550000, 'Success', NULL, 'Don ao 99'),
(4650000, 'Success', 2, 'Ti le gap'),
(2950000, 'Success', NULL, 'He thong 99'),
(3350000, 'Success', 3, 'Can gap ngay'),
(4120000, 'Success', NULL, 'Don ao cuoi');


SELECT *,
	CASE
		WHEN total_amount  > 4000000 then 'NGUY HIỂM' 
        ELSE 'Bình thường'
	END AS 'Alert_Level'
FROM Orders
WHERE total_amount BETWEEN 2000000 AND 5000000 
AND status <> 'CANCELLED' 
AND (note LIKE '%gap%' OR user_id IS NULL) 
ORDER BY total_amount DESC
LIMIT 20
OFFSET 40;