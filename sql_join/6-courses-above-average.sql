SELECT courses.title AS course_title
FROM courses
INNER JOIN enrollments ON courses.id = enrollments.course_id
GROUP BY courses.id, courses.title
HAVING COUNT(enrollments.student_id) > (
    SELECT AVG(enrollment_count)
    FROM (
        SELECT COUNT(*) AS enrollment_count
        FROM enrollments
        INNER JOIN courses ON courses.id = enrollments.course_id
        GROUP BY enrollments.course_id
    )
)
ORDER BY course_title ASC;
