# Query Outputs And Validation Notes

The assignment requires output summaries based on the actual imported dataset. Fill this file after running `queries.sql` on the provided CSV data.

## Output Table

| Query | Result summary / sample output | Validation note |
|---|---|---|
| 1 | Pending dataset execution | Active students should all have `status = active` and a matching batch name. |
| 2 | Pending dataset execution | Returned rows should have blank emails or emails not matching a basic `@` and `.` pattern. |
| 3 | Pending dataset execution | Every returned problem should have difficulty `Easy` or `Medium`. |
| 4 | Pending dataset execution | Rows should be sorted by `submitted_at` in descending order and limited to 20. |
| 5 | Pending dataset execution | No returned row should have `status = successful`. |
| 6 | Pending dataset execution | Joined student and problem names should match the IDs in `submissions`. |
| 7 | Pending dataset execution | Students without enrollments should still appear because the query uses `LEFT JOIN`. |
| 8 | Pending dataset execution | Courses with no students should show count `0`. |
| 9 | Pending dataset execution | Each row should represent one submission-test-case result. |
| 10 | Pending dataset execution | Returned students have enrollments but no matching submissions for problems in that course. |
| 11 | Pending dataset execution | Counts across statuses should add up to total rows in `submissions`. |
| 12 | Pending dataset execution | Average score should be between 0 and 100. |
| 13 | Pending dataset execution | Every returned student should have more than 5 submissions. |
| 14 | Pending dataset execution | Success rate should be below 40% for all returned problems. |
| 15 | Pending dataset execution | Problems should be ordered by attempt count from high to low. |
| 16 | Pending dataset execution | Student averages should be greater than the overall average score. |
| 17 | Pending dataset execution | Returned problems should have no matching rows in `submissions`. |
| 18 | Pending dataset execution | Returned students have enrollments and no submissions. |
| 19 | Pending dataset execution | Returned students should have at least one Python and one Java submission. |
| 20 | Pending dataset execution | Result should be lower than the maximum score for the selected problem. |

