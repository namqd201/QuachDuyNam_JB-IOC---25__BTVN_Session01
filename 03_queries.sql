-- 1. Get a list of all books currently in stock

SELECT 
    book_name, 
    publication_year, 
    inventory_quantity 
FROM book
WHERE 
    inventory_quantity > 0

-- 2. Find members who have not returned books

SELECT 
    m.full_name,
	m.phone_number,
	b.due_date,
	bd.*,
	book.*
FROM member m
JOIN borrowing b
ON m.member_id = b.member_id
JOIN borrowing_detail bd
ON b.borrowing_id = bd.borrowing_id
JOIN book
ON book.book_id = bd.book_id
WHERE 
    b.due_date < CURRENT_DATE AND b.return_date IS NULL AND m.status = TRUE


-- 3. List the top 3 most borrowed books

SELECT 
	book.book_name, COUNT(bd.book_id) AS total_max_book
FROM borrowing b
JOIN borrowing_detail bd
ON b.borrowing_id = bd.borrowing_id
JOIN book
ON bd.book_id = book.book_id
GROUP BY book.book_name
ORDER BY total_max_book DESC
LIMIT 3

-- 4. Calculate the total fines collected by the library.

SELECT
    SUM(BD.fine_amount) AS total_fines_calculated
FROM
    borrowing_detail AS BD
WHERE
    BD.fine_amount > 0;

-- 5. Filter loan tickets with a borrow date (borrow_date) within the specified range

SELECT
    BR.borrowing_id,
    M.full_name AS member_name,
    BR.borrow_date,
    BR.due_date,
    B.book_name,
    BD.fine_amount
FROM
    borrowing AS BR
JOIN
    member AS M ON BR.member_id = M.member_id
JOIN
    borrowing_detail AS BD ON BR.borrowing_id = BD.borrowing_id
JOIN
    book AS B ON BD.book_id = B.book_id
WHERE
    BR.borrow_date BETWEEN '2024-10-21' AND '2024-11-20'
ORDER BY
    BR.borrow_date, BR.borrowing_id;
    