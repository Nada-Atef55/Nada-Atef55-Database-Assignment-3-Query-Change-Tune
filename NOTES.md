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


## Task 4
the buisiness needs to copy the same sections of the most recent term and assign them to Summer 2027 term
i figured out that the TermId of the most recent term they had is 12
so i selected all sections of it and inserted them into Summer 2027 term which has TermId = 13
i used INSERT .... SELECT


## Task 5
- 5.22 it is not correct, he had to sort descending then take top 10


## Task 6
- Scan operator -> Nested Loops for join -> Sort operator for orer by -> Select
  i expected Nested Loops for join but sql server chose adaptive join [nested loops/hash match]

- for StudentPRofiles table -> logical reads 2343, physical reads 0
  for Invoices table -> logical reads 11007, physical reads 0
  CPU time = 1673 ms,  elapsed time = 332 ms

- actual plan operators :
  - index scan : read table rows based on index
  - computer scalar : performs mathmatical operations like the subtraction here
  - adaptive join : performs the inner join operation 
  - sort : performs ORDER BY
  - top : gets the TOP (15) rows
  - select : show the result rows

- operators properties :
  - index scan for Invoices :
    - Actual Number Of Rows For All Executions -> 401623 [number of rows that sql server actually read]
    - Estimated Number Of Rows For All Executions -> 205177 [number of rows that sql server expected to read]
    - Estimated Operator Cost : 79% [how much this operator takes from the plan]

  - index scan for for StudentProfiles :
    - Actual Number Of Rows For All Executions -> 306324
    - Estimated Number Of Rows For All Executions -> 419597 
    - Estimated Operator Cost : 17%

  - adaptive join :
    - Actual Number Of Rows For All Executions -> 401623
    - Estimated Number Of Rows For All Executions -> 205177 
    - Estimated Operator Cost : 0%
  
  - sort :
    - Actual Number Of Rows For All Executions -> 15
    - Estimated Number Of Rows For All Executions -> 15 
    - Estimated Operator Cost : 2%

  - top :
    - Actual Number Of Rows For All Executions -> 15
    - Estimated Number Of Rows For All Executions -> 15 
    - Estimated Operator Cost : 0%
  
## Task 7
  for all answers, i am trying to make the column alone in a side in WHERE to make the index seek instead scan so the filter jumps directly to the required rows
  - 7.8 => using LIKE with '%' at the beginning causes index scan instead of seek


## Task 8
  - the granted memory by sql server for the query was less than actual needed so it sorts portions of data in memory then spill it to tempdp, finally it merges the spilled data together to get the final result
  - spill level 1 -> indicates that the complexity of spilling to tempdp was not high 
  - it is slow because it needs to use the hard disk
  - i fixed spill using index on the order by column so sql server doesn't need to sort, it only reads from the index 


## Task 9
  - DISTINCT with no index
    - sql server used 'Hash Match' operator to perform DISTINCT, this operator needs memory and works on 
      unsorted data.
      'Hash Match' creates hash table , for each value it gets the hash function result for it 
      then put it into a bucket, if the bucket already has the same value this indicates a duplicate so ignore it and so on until it finishes all rows then reads the buckets to get the result

    - sql server can use 'Stream Aggregate', this is cheaper but needs sorted data.
      'Stream Aggregate' stores only one value (the first in order) then compares each following value with it, if matches so it is a duplicate and if not , put the current as one of the results
      then take the other to continue comparing with it and so on

  - DISTINCT with unique column
    - i got no operator for distinct in the plan,
      only index scan -> select
      that is because the column is already unique (PK) so sql server just reads it
  

