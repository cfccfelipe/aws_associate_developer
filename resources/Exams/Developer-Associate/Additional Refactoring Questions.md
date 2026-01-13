# AWS Developer Associate Additional Refactoring Questions

## Domain: Refactoring

### Question 23
How many read request units of the DynamoDB table are required for an item up to 8 KB using one strongly consistent read request?

A. 1
B. 2
C. 4
D. 8

**Correct Answer: B**

**Explanation:**
One read request unit represents one strongly consistent read request, or two eventually consistent read requests for an item up to 4 KB in size. As in the question, the item is up to 8KB, the DynamoDB table needs two read request units.

---

### Question 25
You've define a DynamoDB table with a read capacity of 5 and a write capacity of 5. Which of the following statements are TRUE?

A. Strong consistent reads of a maximum of 20 KB per second
B. Eventual consistent reads of a maximum of 20 KB per second
C. Strong consistent reads of a maximum of 40 KB per second
D. Eventual consistent reads of a maximum of 40 KB per second
E. Maximum writes of 5KB per second

**Correct Answers: A, D and E**

**Explanation:**
This is given in the AWS Documentation. For example, suppose that you create a table with 5 read capacity units and 5 write capacity units. With these settings, your application could:

• Perform strongly consistent reads of up to 20 KB per second (4 KB × 5 read capacity units).
• Perform eventually consistent reads of up to 40 KB per second (twice as much read throughput).
• Write up to 5 KB per second (1 KB × 5 write capacity units).

---

### Question 29
You are using Amazon DynamoDB for storing all product details for an online Furniture store. Which of the following expression can be used to return the Colour & Size Attribute of the table during query operations?

A. Update Expressions
B. Condition Expressions
C. Projection Expressions
D. Expression Attribute Names

**Correct Answer: C**

**Explanation:**
Projection Expression is used to identify a specific attribute from a table instead of all items within a table during scan or query operation. Projection Expression can be created with Colour & Size instead of querying the full table in the above case.

Option A is incorrect as Update Expression is used to specify how an update item will modify an item's attribute. In the above case, there is no need to modify the attributes of a table.
Option B is incorrect as Condition Expressions are used to specify a condition that should be met to modify an item's attribute.
Option D is incorrect as Expression Attribute Names are used as an alternate name in an expression instead of an actual attribute name.
