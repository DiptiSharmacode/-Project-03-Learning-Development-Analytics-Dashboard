USE hr_analytics_dw;


SHOW TABLES;
DESCRIBE clean_fact_training;
DESCRIBE clean_fact_performance;
DESCRIBE clean_fact_productivity;

DESCRIBE clean_dim_employee;
DESCRIBE clean_dim_department;
DESCRIBE clean_dim_role;
DESCRIBE clean_dim_manager;
DESCRIBE clean_dim_skill;
DESCRIBE clean_dim_date;

DESCRIBE clean_training_catalog;
DESCRIBE clean_course_enrollments;
DESCRIBE clean_certification_records;
DESCRIBE clean_skill_mapping;
USE hr_analytics_dw;

CREATE TABLE learning_development_base AS

SELECT
t.*,
e.employee_code,
e.first_name,
e.last_name,
e.gender,
e.hire_date,
e.employment_type,
e.employment_status,
d.department_name,
r.role_name,
r.job_family,
m.manager_name,
m.manager_level

FROM clean_fact_training t

LEFT JOIN clean_dim_employee e
ON t.employee_id = e.employee_id

LEFT JOIN clean_dim_department d
ON e.department_id = d.department_id

LEFT JOIN clean_dim_role r
ON e.role_id = r.role_id

LEFT JOIN clean_dim_manager m
ON e.manager_id = m.manager_id;

CREATE TABLE agg_course_enrollments AS

SELECT
    employee_id,
    COUNT(enrollment_id) AS total_courses_enrolled,
    SUM(CASE WHEN completion_status = 'Completed' THEN 1 ELSE 0 END) AS courses_completed,
    AVG(completion_score) AS avg_completion_score,
    SUM(hours_spent) AS total_hours_spent

FROM clean_course_enrollments

GROUP BY employee_id;
CREATE TABLE agg_certifications AS

SELECT
    employee_id,
    COUNT(certification_id) AS total_certifications,
    AVG(score) AS avg_certification_score,
    SUM(CASE WHEN status = 'Active' THEN 1 ELSE 0 END) AS active_certifications

FROM clean_certification_records

GROUP BY employee_id;

CREATE TABLE agg_skills AS

SELECT
    employee_id,
    COUNT(skill_name) AS total_skills,
    SUM(certified_flag) AS certified_skills

FROM clean_skill_mapping

GROUP BY employee_id;
CREATE TABLE agg_performance AS

SELECT
    employee_id,
    AVG(performance_score) AS avg_performance_score,
    AVG(goal_achievement_pct) AS avg_goal_achievement,
    AVG(competency_score) AS avg_competency_score,
    AVG(manager_rating) AS avg_manager_rating

FROM clean_fact_performance

GROUP BY employee_id;
CREATE TABLE agg_productivity AS

SELECT
    employee_id,
    AVG(output_score) AS avg_output_score,
    AVG(quality_score) AS avg_quality_score,
    AVG(efficiency_score) AS avg_efficiency_score,
    AVG(kpi_achievement_pct) AS avg_kpi_achievement,
    SUM(tasks_completed) AS total_tasks_completed

FROM clean_fact_productivity

GROUP BY employee_id;
USE hr_analytics_dw;

DROP TABLE IF EXISTS learning_development_extract;

CREATE TABLE learning_development_extract AS

SELECT

-- ==========================
-- Base Dataset
-- ==========================

b.*,

-- ==========================
-- Course Enrollment Metrics
-- ==========================

COALESCE(ce.total_courses_enrolled,0) AS total_courses_enrolled,
COALESCE(ce.courses_completed,0) AS courses_completed,
ROUND(COALESCE(ce.avg_completion_score,0),2) AS avg_completion_score,
COALESCE(ce.total_hours_spent,0) AS total_hours_spent,

-- ==========================
-- Certification Metrics
-- ==========================

COALESCE(c.total_certifications,0) AS total_certifications,
ROUND(COALESCE(c.avg_certification_score,0),2) AS avg_certification_score,
COALESCE(c.active_certifications,0) AS active_certifications,

-- ==========================
-- Skill Metrics
-- ==========================

COALESCE(s.total_skills,0) AS total_skills,
COALESCE(s.certified_skills,0) AS certified_skills,

-- ==========================
-- Performance Metrics
-- ==========================

ROUND(COALESCE(p.avg_performance_score,0),2) AS avg_performance_score,
ROUND(COALESCE(p.avg_goal_achievement,0),2) AS avg_goal_achievement,
ROUND(COALESCE(p.avg_competency_score,0),2) AS avg_competency_score,
ROUND(COALESCE(p.avg_manager_rating,0),2) AS avg_manager_rating,

-- ==========================
-- Productivity Metrics
-- ==========================

ROUND(COALESCE(pr.avg_output_score,0),2) AS avg_output_score,
ROUND(COALESCE(pr.avg_quality_score,0),2) AS avg_quality_score,
ROUND(COALESCE(pr.avg_efficiency_score,0),2) AS avg_efficiency_score,
ROUND(COALESCE(pr.avg_kpi_achievement,0),2) AS avg_kpi_achievement,
COALESCE(pr.total_tasks_completed,0) AS total_tasks_completed

FROM learning_development_base b

LEFT JOIN agg_course_enrollments ce
ON b.employee_id = ce.employee_id

LEFT JOIN agg_certifications c
ON b.employee_id = c.employee_id

LEFT JOIN agg_skills s
ON b.employee_id = s.employee_id

LEFT JOIN agg_performance p
ON b.employee_id = p.employee_id

LEFT JOIN agg_productivity pr
ON b.employee_id = pr.employee_id;
-- Number of records
SELECT COUNT(*) FROM learning_development_extract;

-- Preview the data
SELECT * 
FROM learning_development_extract
LIMIT 10;

-- Check for duplicate employees
SELECT employee_id, COUNT(*)
FROM learning_development_extract
GROUP BY employee_id
HAVING COUNT(*) > 1;
SELECT COUNT(*) FROM clean_fact_training;

