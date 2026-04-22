/*
Toán tử IN cho phép kiểm tra xem một giá trị có nằm trong một danh sách hoặc tập hợp kết quả của Subquery hay không.
Logic: Câu lệnh này sẽ quét qua bảng courses. Nếu giá của bất kỳ khóa học nào khớp với bất kỳ mức giá nào trong danh sách giá của 
giảng viên ID 5,khóa học đó sẽ được hiển thị.
*/
SELECT * FROM courses 
WHERE price IN (
    SELECT price 
    FROM courses 
    WHERE instructor_id = 5
);