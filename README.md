# Library database

A relational database for a small library network. It keeps track of members, the branches the library operates in, the books each branch holds, and every loan made. The schema is kept simple, with primary and foreign keys linking the tables and a check that a book can't be returned before it was borrowed.

There are 4 tables:
- `members`
- `branches`
- `books`
- `loans`

`library.sql` creates the tables, adds some sample data and includes a few example queries.

![diagram](diagram.png)

Written and tested on apex.oracle.com
