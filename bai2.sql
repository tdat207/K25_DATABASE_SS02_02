CREATE TABLE CUSTOMERS (
    CUSTOMERID INT PRIMARY KEY,
    FULLNAME VARCHAR(100),
    EMAIL VARCHAR(100),
    AGE INT
);

-- FULLNAME không được để trống
ALTER TABLE CUSTOMERS
MODIFY FULLNAME VARCHAR(100) NOT NULL;

-- EMAIL không được để trống
ALTER TABLE CUSTOMERS
MODIFY EMAIL VARCHAR(100) NOT NULL;

-- điều kiện cho AGE
ALTER TABLE CUSTOMERS
ADD CHECK (AGE >= 0);

/*
PHÂN TÍCH:
- EMAIL đang cho phép để trống → dễ gây lỗi khi gửi email
-> cần thêm NOT NULL
- FULLNAME chưa bắt buộc nhập → dữ liệu không đầy đủ
-> cần thêm NOT NULL
- AGE chưa có điều kiện → có thể nhập số âm
-> cần thêm CHECK để kiểm soát
*/