&#x20;**Hotel Reservation Database System** (hotel\_reservation\_db)



A normalized (3NF) relational database built with **MariaDB** and managed via **DBeaver** for the **Database Systems (B103) course**. It manages room categories, physical room inventory, guest profiles, multi-room bookings, and payment tracking with strict relational and domain constraints.



&#x20;**Project Links**



\- GitHub Repository: \[INSERT GITHUB REPOSITORY LINK]

\- Demo Video: \[INSERT VIDEO LINK (YouTube / OneDrive)]



&#x20;**Repository Structure**



\- **01\_schema.sql** — Creates hotel\_reservation\_db and the 6 core InnoDB tables with primary keys, foreign keys, `UNIQUE`, and `CHECK` constraints.

\- **02\_seed\_data.sql** — Inserts sample data for room types, physical rooms, guests, bookings, booking-room assignments, and payments.

\- **03\_queries.sql** — Contains `SELECT` filters, multi-table `JOIN`s, `GROUP BY` aggregations, and `UPDATE`/`DELETE` CRUD demonstrations.

\- **hotel\_reservation\_db.png** — Entity-Relationship Diagram (ERD) exported from DBeaver.



&#x20;**Database Overview**



1\. **room\_types** — Room tiers (`Standard`, `Deluxe`, `Suite`), max occupancy, and base nightly rate.

2\. **rooms** — Physical rooms (`room\_number`, floor, and status: `available`, `occupied`, `cleaning`, `maintenance`).

3\. **guests** — Guest records with unique email and document numbers.

4\. **bookings** — Reservation headers (`check\_in\_date`, `check\_out\_date`, status, and `total\_amount`).

5\. **booking\_rooms** — Associative table resolving the `N:M` relationship between bookings and rooms while preserving `nightly\_rate\_applied`.

6\. **payments** — Payment records linked to bookings (`amount`, `payment\_method`, and `status`).



&#x20;**Entity-Relationship Diagram**



!\[ER Diagram](hotel\_reservation\_db.png)



&#x20;**Setup \& Execution**



1\. Open **DBeaver** and connect to your local **MariaDB** server (`localhost:3306`).

2\. Run `01\_schema.sql` (Alt + X) to create the database and tables.

3\. Run `02\_seed\_data.sql` (Alt + X) to populate the tables with test data.

4\. Open `03\_queries.sql` and run individual queries (Ctrl + Enter) to inspect reports and CRUD operations.



&#x20;**Author**



* **Aiman Mamad Hussen**



