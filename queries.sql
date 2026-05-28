-- CodeJudge Part 2: SQL Query Implementation & Verification
-- DBMS: SQLite

PRAGMA foreign_keys = ON;

-- =====================================================
-- Query 1
-- Purpose: List all active students with student ID, name, email, batch, and admission date.
-- =====================================================
SELECT
    s.student_id,
    s.full_name,
    s.email,
    b.batch_name,
    s.admission_date
FROM students s
JOIN batches b ON s.batch_id = b.batch_id
WHERE LOWER(s.status) = 'active'
ORDER BY s.student_id;

-- =====================================================
-- Query 2
-- Purpose: Find students whose email is missing or appears invalid.
-- =====================================================
SELECT
    student_id,
    full_name,
    email
FROM students
WHERE email IS NULL
   OR TRIM(email) = ''
   OR email NOT LIKE '%@%.%';

-- =====================================================
-- Query 3
-- Purpose: List all problems with difficulty level Easy or Medium.
-- =====================================================
SELECT
    problem_id,
    title,
    difficulty_level,
    max_score
FROM problems
WHERE difficulty_level IN ('Easy', 'Medium')
ORDER BY difficulty_level, title;

-- =====================================================
-- Query 4
-- Purpose: Display the latest 20 submissions based on submission timestamp.
-- =====================================================
SELECT
    submission_id,
    student_id,
    problem_id,
    language,
    status,
    score,
    submitted_at
FROM submissions
ORDER BY submitted_at DESC
LIMIT 20;

-- =====================================================
-- Query 5
-- Purpose: Find submissions where the status is not successful.
-- =====================================================
SELECT
    submission_id,
    student_id,
    problem_id,
    status,
    score,
    submitted_at
FROM submissions
WHERE LOWER(status) <> 'successful'
ORDER BY submitted_at DESC;

-- =====================================================
-- Query 6
-- Purpose: Display each submission with student name, problem title, language, status, score, and submitted time.
-- =====================================================
SELECT
    sub.submission_id,
    st.full_name AS student_name,
    p.title AS problem_title,
    sub.language,
    sub.status,
    sub.score,
    sub.submitted_at
FROM submissions sub
JOIN students st ON sub.student_id = st.student_id
JOIN problems p ON sub.problem_id = p.problem_id
ORDER BY sub.submitted_at DESC;

-- =====================================================
-- Query 7
-- Purpose: Display all students and their enrollments, including students not enrolled in any course.
-- =====================================================
SELECT
    s.student_id,
    s.full_name,
    c.course_code,
    c.course_name,
    e.enrollment_status,
    e.enrollment_date
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
LEFT JOIN courses c ON e.course_id = c.course_id
ORDER BY s.student_id, c.course_code;

-- =====================================================
-- Query 8
-- Purpose: Display all courses with the number of enrolled students.
-- =====================================================
SELECT
    c.course_id,
    c.course_code,
    c.course_name,
    COUNT(DISTINCT e.student_id) AS enrolled_student_count
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_code, c.course_name
ORDER BY enrolled_student_count DESC, c.course_code;

-- =====================================================
-- Query 9
-- Purpose: Display test-case results for each submission, including problem title and student name.
-- =====================================================
SELECT
    tr.result_id,
    tr.submission_id,
    st.full_name AS student_name,
    p.title AS problem_title,
    tc.test_case_id,
    tr.result_status,
    tr.score_awarded,
    tr.runtime_ms
FROM test_results tr
JOIN submissions sub ON tr.submission_id = sub.submission_id
JOIN students st ON sub.student_id = st.student_id
JOIN problems p ON sub.problem_id = p.problem_id
JOIN test_cases tc ON tr.test_case_id = tc.test_case_id
ORDER BY tr.submission_id, tc.test_case_id;

-- =====================================================
-- Query 10
-- Purpose: Find students enrolled in a course but with no submissions for any problem in that course.
-- =====================================================
SELECT
    s.student_id,
    s.full_name,
    c.course_id,
    c.course_code,
    c.course_name
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id
WHERE NOT EXISTS (
    SELECT 1
    FROM problems p
    JOIN submissions sub
        ON sub.problem_id = p.problem_id
       AND sub.student_id = e.student_id
    WHERE p.course_id = e.course_id
)
ORDER BY c.course_code, s.student_id;

-- =====================================================
-- Query 11
-- Purpose: Count submissions by status.
-- =====================================================
SELECT
    status,
    COUNT(*) AS submission_count
FROM submissions
GROUP BY status
ORDER BY submission_count DESC;

-- =====================================================
-- Query 12
-- Purpose: Calculate average score per problem.
-- =====================================================
SELECT
    p.problem_id,
    p.title,
    ROUND(AVG(sub.score), 2) AS average_score,
    COUNT(sub.submission_id) AS submission_count
FROM problems p
LEFT JOIN submissions sub ON p.problem_id = sub.problem_id
GROUP BY p.problem_id, p.title
ORDER BY average_score DESC;

-- =====================================================
-- Query 13
-- Purpose: Find students with more than a chosen number of submissions.
-- Chosen threshold: 5 submissions.
-- =====================================================
SELECT
    s.student_id,
    s.full_name,
    COUNT(sub.submission_id) AS submission_count
FROM students s
JOIN submissions sub ON s.student_id = sub.student_id
GROUP BY s.student_id, s.full_name
HAVING COUNT(sub.submission_id) > 5
ORDER BY submission_count DESC;

-- =====================================================
-- Query 14
-- Purpose: Find problems where the success rate is below 40%.
-- =====================================================
SELECT
    p.problem_id,
    p.title,
    COUNT(sub.submission_id) AS total_attempts,
    ROUND(
        100.0 * SUM(CASE WHEN LOWER(sub.status) = 'successful' THEN 1 ELSE 0 END)
        / COUNT(sub.submission_id),
        2
    ) AS success_rate_percent
FROM problems p
JOIN submissions sub ON p.problem_id = sub.problem_id
GROUP BY p.problem_id, p.title
HAVING COUNT(sub.submission_id) > 0
   AND (
        1.0 * SUM(CASE WHEN LOWER(sub.status) = 'successful' THEN 1 ELSE 0 END)
        / COUNT(sub.submission_id)
   ) < 0.40
ORDER BY success_rate_percent ASC;

-- =====================================================
-- Query 15
-- Purpose: Find the top 10 most attempted problems.
-- =====================================================
SELECT
    p.problem_id,
    p.title,
    COUNT(sub.submission_id) AS attempt_count
FROM problems p
JOIN submissions sub ON p.problem_id = sub.problem_id
GROUP BY p.problem_id, p.title
ORDER BY attempt_count DESC, p.title
LIMIT 10;

-- =====================================================
-- Query 16
-- Purpose: Find students whose average score is greater than the overall average score.
-- =====================================================
SELECT
    s.student_id,
    s.full_name,
    ROUND(AVG(sub.score), 2) AS student_average_score
FROM students s
JOIN submissions sub ON s.student_id = sub.student_id
GROUP BY s.student_id, s.full_name
HAVING AVG(sub.score) > (
    SELECT AVG(score)
    FROM submissions
)
ORDER BY student_average_score DESC;

-- =====================================================
-- Query 17
-- Purpose: Find problems that have never been attempted.
-- =====================================================
SELECT
    p.problem_id,
    p.title,
    p.difficulty_level
FROM problems p
LEFT JOIN submissions sub ON p.problem_id = sub.problem_id
WHERE sub.submission_id IS NULL
ORDER BY p.problem_id;

-- =====================================================
-- Query 18
-- Purpose: Find students who have enrolled but never submitted any solution.
-- =====================================================
SELECT DISTINCT
    s.student_id,
    s.full_name,
    s.email
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
LEFT JOIN submissions sub ON s.student_id = sub.student_id
WHERE sub.submission_id IS NULL
ORDER BY s.student_id;

-- =====================================================
-- Query 19
-- Purpose: Find students who submitted solutions in both Python and Java.
-- =====================================================
SELECT
    s.student_id,
    s.full_name
FROM students s
JOIN submissions sub ON s.student_id = sub.student_id
WHERE sub.language IN ('Python', 'Java')
GROUP BY s.student_id, s.full_name
HAVING COUNT(DISTINCT sub.language) = 2
ORDER BY s.student_id;

-- =====================================================
-- Query 20
-- Purpose: Find the second-highest score for a selected problem.
-- Selected example problem_id: 1.
-- =====================================================
SELECT MAX(score) AS second_highest_score
FROM submissions
WHERE problem_id = 1
  AND score < (
      SELECT MAX(score)
      FROM submissions
      WHERE problem_id = 1
  );

