INSERT INTO departments (department_id, department_name, faculty_id, head_of_department, website, is_graduating, phone)
VALUES (9999, 'Тестовая кафедра', 9999, 'тестовый заведующий', 'http://test.local', FALSE, '000-000');

SELECT
    f.faculty_id,
    f.faculty_name,
    f.foundation_date,
    f.activity,
    d.department_id,
    d.department_name,
    d.website,
    d.is_graduating,
    d.phone
FROM faculties f
LEFT JOIN departments d ON d.faculty_id = f.faculty_id
ORDER BY f.faculty_id;

SELECT
    f.faculty_id,
    f.faculty_name,
    d.department_id,
    d.department_name,
    d.faculty_id AS dep_faculty_id,
    d.website,
    d.is_graduating,
    d.phone
FROM faculties f
RIGHT JOIN departments d ON d.faculty_id = f.faculty_id
ORDER BY d.department_id;

SELECT
    f.faculty_id,
    f.faculty_name,
    d.department_id,
    d.department_name,
    d.faculty_id AS dep_faculty_id
FROM faculties f
FULL OUTER JOIN departments d ON d.faculty_id = f.faculty_id
ORDER BY f.faculty_id NULLS LAST, d.department_id NULLS LAST;

SELECT
    d.department_id,
    d.department_name,
    d.faculty_id
FROM departments d
LEFT JOIN faculties f ON d.faculty_id = f.faculty_id
WHERE f.faculty_id IS NULL;

DELETE FROM departments
WHERE department_id = 9999;

SELECT
    d.department_id,
    d.department_name,
    d.faculty_id
FROM departments d
LEFT JOIN faculties f ON d.faculty_id = f.faculty_id
WHERE f.faculty_id IS NULL;