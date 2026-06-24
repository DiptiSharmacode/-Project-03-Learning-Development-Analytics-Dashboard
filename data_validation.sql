SELECT COUNT(*) AS Total_Records
FROM learning_development_extract;
SELECT

SUM(employee_id IS NULL) AS employee_id_null,

SUM(training_date IS NULL) AS training_date_null,

SUM(training_hours IS NULL) AS training_hours_null,

SUM(training_cost IS NULL) AS training_cost_null,

SUM(assessment_score IS NULL) AS assessment_score_null,

SUM(department_name IS NULL) AS department_null,

SUM(role_name IS NULL) AS role_null,

SUM(manager_name IS NULL) AS manager_null

FROM learning_development_extract;
SELECT
training_fact_id,
COUNT(*)
FROM learning_development_extract
GROUP BY training_fact_id
HAVING COUNT(*)>1;
SELECT *
FROM learning_development_extract
WHERE training_hours<0
OR training_cost<0
OR assessment_score<0;

SELECT
completion_status,
COUNT(*)
FROM learning_development_extract
GROUP BY completion_status;

SELECT
certification_received,
COUNT(*)
FROM learning_development_extract
GROUP BY certification_received;

SELECT
training_type,
COUNT(*) Total_Training
FROM learning_development_extract
GROUP BY training_type
ORDER BY Total_Training DESC;

SELECT
department_name,
COUNT(*) Employees
FROM learning_development_extract
GROUP BY department_name
ORDER BY Employees DESC;

DESCRIBE learning_development_extract;

DROP TABLE IF EXISTS agg_training_catalog;

CREATE TABLE agg_training_catalog AS

SELECT
    ce.employee_id,
    COUNT(DISTINCT tc.course_id) AS unique_courses,

    GROUP_CONCAT(DISTINCT tc.course_name ORDER BY tc.course_name SEPARATOR ', ') AS courses_taken,

    GROUP_CONCAT(DISTINCT tc.skill_area ORDER BY tc.skill_area SEPARATOR ', ') AS skill_areas,

    GROUP_CONCAT(DISTINCT tc.mode ORDER BY tc.mode SEPARATOR ', ') AS training_modes,

    GROUP_CONCAT(DISTINCT tc.difficulty_level ORDER BY tc.difficulty_level SEPARATOR ', ') AS difficulty_levels,

    AVG(tc.duration_hours) AS avg_course_duration

FROM clean_course_enrollments ce

LEFT JOIN clean_training_catalog tc
       ON ce.course_id = tc.course_id

GROUP BY ce.employee_id;
DROP TABLE IF EXISTS learning_development_extract_v2;

CREATE TABLE learning_development_extract_v2 AS

SELECT

ld.*,

COALESCE(tc.unique_courses,0) AS unique_courses,

tc.courses_taken,

tc.skill_areas,

tc.training_modes,

tc.difficulty_levels,

ROUND(COALESCE(tc.avg_course_duration,0),2) AS avg_course_duration

FROM learning_development_extract ld

LEFT JOIN agg_training_catalog tc
ON ld.employee_id = tc.employee_id;