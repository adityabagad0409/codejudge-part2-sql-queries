# SQL Reasoning

## LEFT JOIN vs INNER JOIN

Query 7 uses `LEFT JOIN` because the requirement is to display all students, including students who are not enrolled in any course. An `INNER JOIN` would hide students without enrollment rows, which would make the result incomplete.

## HAVING vs WHERE

Query 13 uses `HAVING COUNT(sub.submission_id) > 5` because the filter depends on an aggregate count. `WHERE` filters individual rows before grouping, while `HAVING` filters grouped results after aggregation.

## Subquery Use

Query 16 uses a subquery to calculate the overall average submission score:

```sql
SELECT AVG(score)
FROM submissions
```

The outer query compares each student's average score against that single overall value.

## Duplicate Record Risk

Course enrollment counts can be misleading if `enrollments` contains duplicate `(student_id, course_id)` rows. Query 8 uses `COUNT(DISTINCT e.student_id)` to reduce overcounting, but duplicate enrollment rows should still be audited in Part 3.

## Edge Case Considered

Query 14 ignores problems with zero attempts because dividing by zero would be invalid and because a success rate is only meaningful after at least one submission exists.

