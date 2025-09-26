SELECT name AS author_name,
       (SELECT COUNT(*) 
        FROM Book_Author 
        WHERE Book_Author.author_id = Author.author_id) AS total_books
FROM Author
GROUP BY author_id, name
ORDER BY total_books asc;


SELECT name AS member_name,
       (SELECT COUNT(*) 
        FROM Loan 
        WHERE Loan.member_id = Member.member_id) AS books_borrowed
FROM Member
GROUP BY member_id, name
ORDER BY books_borrowed asc;


SELECT YEAR(loan_date) AS loan_year,
       COUNT(loan_id)  AS total_loans
FROM Loan
GROUP BY YEAR(loan_date)
ORDER BY loan_year;


SELECT name AS author_name,
       (SELECT COUNT(*) 
        FROM Book_Author 
        WHERE Book_Author.author_id = Author.author_id) AS total_books
FROM Author
GROUP BY author_id, name
HAVING total_books > 2
ORDER BY total_books DESC;


SELECT ROUND(AVG(YEAR(CURRENT_DATE) -
                (SELECT published_year 
                 FROM Book 
                 WHERE Book.book_id = Loan.book_id)),1) AS avg_book_age
FROM Loan
WHERE (SELECT published_year 
       FROM Book 
       WHERE Book.book_id = Loan.book_id) IS NOT NULL;


SELECT title,
       (SELECT COUNT(*) 
        FROM Loan 
        WHERE Loan.book_id = Book.book_id) AS times_borrowed
FROM Book
GROUP BY book_id, title
ORDER BY times_borrowed DESC
LIMIT 5;


SELECT name AS member_name,
       (SELECT COUNT(*) 
        FROM Loan 
        WHERE Loan.member_id = Member.member_id) AS total_loans
FROM Member
GROUP BY member_id, name
HAVING (SELECT COUNT(*) 
        FROM Loan 
        WHERE Loan.member_id = Member.member_id
          AND return_date IS NULL) = 0;
