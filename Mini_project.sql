create database sql_project;
use sql_project;

select * from books;
select * from borrow;
select * from members;

# QUESTIONS

# 1. Display all the books in library
select * from books;

# 2. Display title and orders of all books
select title, author
from books;

# 3. Finbd the books with price greater than 600
select title, price 
from books
where price > 600;

# 4. Display the members details who live in Delhi
select * from members
where city = "Delhi";

#5. Display the books which is sorted by price - highest price should be displayed first
select title, price
from books 
order by price
desc;

# 6. Display the member name and city sorted by name in alphabetical order
select name, city 
from members
order by name
asc;

# 7. Count the total number of books
select count(*) as total_books
from books;

# 8. Find the average price of books
select avg(price) as AVG_PRICE
from books;

# 9. Find the most expensive book
select max(price) as MOST_EXPENSIVE 
from books;

# 10. Count the number of members in each city
select city, count(*) as Total_members
from members
group by city;

# 11. Find the categories having more than 1 book
select category, count(*) as Total_categories
from books
group by category
having count(*) > 1;

# 12. Show which member borrowed which book
select members.name, books.title
from borrow
join members on borrow.member_id = members.member_id
join books on borrow.book_id = books.book_id;

# 13. Display borrow date along with member name and book title
select members.name, books.title, borrow.borrow_date
from borrow
join members on borrow.member_id = members.member_id
join books on borrow.book_id = books.book_id;

# 14. Find how many books each member borrowed
select member_id, count(book_id) as BOOKS_BORROWED
from borrow
group by member_id;

# 15. Display members who borrowed exactly 1 book
select member_id, count(book_id) as TOTAL_BOOKS
from borrow
group by member_id
having count(book_id) = 1;

# 16. Find the books with highest price
select title, price
from books
where price = (
      select max(price)
	  from books
);

# 17. Find the members who borrowed books
select name 
from members
where member_id in(
      select member_id 
      from borrow
);


# 18. Find the books that have been borrowed
select title
from books
where book_id in (
      select book_id 
      from borrow
);

# 19. Find the total number of books borrowed
select count(*) as TOTAL_BORROWED_BOOKS
from borrow;

# 20. Display title, price and price including 18% GST
select title, price, (price + price*0.18) 
as Price_with_GST
from books;

# 21. Display the title, price and price of books after discount of 20%
select title, price, (price-price*0.20)
as Discounted_Price
from books;