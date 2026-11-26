## Task 1
she wants to know students who are late to pay their incvoices and the priority of each payment with descending order
so i used : DTEDIFF(), CASE, ORDER BY


## Task 2
i inserted new rows in Departments, Courses, AcademicTerms, Announcements and Roles using INSERT INTO 


## Task 3
- the buisiness needs to give a readable number for each invoice which keeps increasing over all  
  tables and not owned by a table
  so i created a SEQUENCE and i added DEFAULT to InvoiceNumber to give a number to
  each new invoice 
- task 3.3 => the generated number from a SEQUENCE cann't be returned even if the transaction is cancelled
