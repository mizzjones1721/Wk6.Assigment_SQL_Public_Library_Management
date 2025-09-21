/*
--1.Basic Selection: Retrieve the titles and publication years of all books published after 2000, ordered by publication year (newest first).
SELECT title, publication_year
FROM books
WHERE publication_year >= 2000
ORDER by publication_year DESC
*/

/*
--2.Filtering: Find all books with more than 5 copies owned in the fiction genre (genre_id = 1).
SELECT title, genre_id as "Fiction" , copies_owned
FROM books
WHERE genre_id = 1 AND copies_owned > 5
*/

/*
--3.Pattern Matching: List all books whose titles contain the word "History".
SELECT title
FROM books
WHERE title like '%History%';
*/

/*
--4.JOIN Operations: Display loan information (loan_id, checkout_date, due_date) along with patron details (first_name, last_name, email) for all loans made in January 2023.
SELECT 
	loans.loan_id,
	loans.checkout_date,
	loans.due_date,
	patrons.first_name,
	patrons.last_name,
	patrons.email
FROM loans
LEFT JOIN patrons
	ON loans.loan_id = patrons.patron_id
WHERE due_date BETWEEN '2023-01-01' AND '2023-01-31';
*/

/*
--5.Multi-table JOIN: Show book details (title, author's full name, genre_name) for each loan, along with the checkout_date and due_date.
SELECT 
	b.books,
	l.loans,
	a.authors
FROM books b
INNER JOIN loans l
	ON b.book_id = b.book_id
INNER JOIN loans l
	ON l.loan_id = l.loan_id
INNER JOIN authors a
	ON a.author_id = a.author_id
	-- I am really stuck on this one. I know I'm missing somethingbut can't figure it out. I've played with the info such as adding b.book_id instead of b.books but stuck. I know i'm almost there LOL
*/

/*
--6. Self JOIN: Find pairs of patrons who live in the same city. Show both patrons' names and their city.
SELECT e1.first_name as Patron1,
	e2.first_name as Patron2,
	e1.city
FROM patrons e1
INNER JOIN patrons e2
ON e1.city = e2.city
AND e1.patron_id < e2.patron_id;
   -- silly small detail I can't recall how to not duplicate the records--
   */
   
/*
--7.Multi-table JOIN with filtering: Find all fiction books (genre_id = 1) that have been borrowed, along with the patron name and the branch where they were borrowed from
*/




/*
--8.COUNT aggregation: Count the number of books in each genre category.
SELECT genres.genre_name,
	count(books.book_id) as book_count
FROM genres
JOIN books
	on books.genre_id = genres.genre_id
GROUP by genres.genre_name;
*/


/*
--9.Multiple aggregations: Calculate the average, minimum, and maximum loan duration (days between checkout and return) for each library branch. Include only returned books.
SELECT 
	branches.branch_name,
	avg(Julianday(loans.return_date)- julianday(loans.checkout_date)) as avg_days,
	min(loans.return_date - loans.checkout_date) as min_days,
	max(loans.return_date - loans.checkout_date)
FROM loans
JOIN branches
	on loans.branch_id = branches.branch_id
WHERE loans.return_date IS NOT NULL
GROUP by branches.branch_name;
*/

/*
--10.Conditional aggregation: Find patrons with overdue books (due_date < CURRENT_DATE and return_date = ' '), along with the count of overdue books they have.
SELECT patrons.first_name as "Patron Name",
	count (*) as "overduer books"
FROM patrons
JOIN loans
	on patrons.patron_id = loans.patron_id
WHERE due_date < CURRENT_DATE
	AND(return_date is NULL or return_date = '')
GROUP by patrons.first_name
ORDER by due_date DESC
*/

/*
--11.Time-based analysis: Analyze monthly borrowing trends. Show the year, month, number of loans, and number of unique patrons for each month.
SELECT 
    YEAR(loans.loan_id) AS Year,
    MONTH(loans.loan_id) AS Month,
    COUNT(*) AS "NumLoans",
    COUNT(*)(DISTINCT patron_id) AS "UniquePatrons"
FROM loans
JOIN patrons
	on loans.patron_id = patrons.patron_id
GROUP BY YEAR(loans.loan_id), MONTH(loans.loan_id)
ORDER BY Year, Month;
--I am stuck on this one
*/

