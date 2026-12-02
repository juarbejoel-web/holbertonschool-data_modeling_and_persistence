SELECT courses.title AS course_title
FROM courses
INNER JOIN enrollments ON courses.id = enrollments.course_id
GROUP BY courses.id, courses.title
HAVING COUNT(enrollments.student_id) > (
    SELECT CAST(COUNT(*) AS REAL) / (SELECT COUNT(*) FROM courses)
    FROM enrollments
)
ORDER BY course_title ASC;
