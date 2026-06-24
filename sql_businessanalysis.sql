#Q1. Total Training Sessions Conducted

SELECT COUNT(*) AS Total_Training_Sessions
FROM learning_development_extract_v2;
#Business Insight: Total number of training sessions delivered.

#Q2. Total Employees Trained
SELECT
COUNT(DISTINCT employee_id) AS Employees_Trained
FROM learning_development_extract_v2;
#Business Insight: Number of unique employees who participated in training.

#Q3. Total Training Hours Delivered
SELECT
ROUND(SUM(training_hours),2) AS Total_Training_Hours
FROM learning_development_extract_v2;
#Business Insight: Total investment in employee learning time.
#Q4. Total Training Cost
SELECT
ROUND(SUM(training_cost),2) AS Total_Training_Cost
FROM learning_development_extract_v2;
#Business Insight: Total L&D expenditure.
#Q5. Executive KPI Dashboard
SELECT

COUNT(*) AS Training_Sessions,

COUNT(DISTINCT employee_id) AS Employees_Trained,

ROUND(SUM(training_hours),2) AS Training_Hours,

ROUND(SUM(training_cost),2) AS Training_Cost,

ROUND(AVG(assessment_score),2) AS Avg_Assessment_Score,

ROUND(AVG(avg_performance_score),2) AS Avg_Performance,

ROUND(AVG(avg_output_score),2) AS Avg_Productivity

FROM learning_development_extract_v2;
#Business Insight: Executive snapshot of the Learning & Development program.
#Q6. Average Assessment Score by Training Type
SELECT

training_type,

ROUND(AVG(assessment_score),2) AS Avg_Assessment

FROM learning_development_extract_v2

GROUP BY training_type

ORDER BY Avg_Assessment DESC;

#Q7. Average Training Hours by Training Type
SELECT

training_type,

ROUND(AVG(training_hours),2) AS Avg_Training_Hours

FROM learning_development_extract_v2

GROUP BY training_type

ORDER BY Avg_Training_Hours DESC;
#Q8. Training Completion Status
SELECT

completion_status,

COUNT(*) AS Total,

ROUND(
COUNT(*)*100/
SUM(COUNT(*)) OVER(),2
) AS Percentage

FROM learning_development_extract_v2

GROUP BY completion_status;
#Q9. Average Assessment Score by Completion Status
SELECT

completion_status,

ROUND(AVG(assessment_score),2) AS Avg_Assessment

FROM learning_development_extract_v2

GROUP BY completion_status

ORDER BY Avg_Assessment DESC;
#Q10. Training Cost per Training Type
SELECT

training_type,

ROUND(SUM(training_cost),2) AS Total_Cost,

ROUND(AVG(training_cost),2) AS Avg_Cost

FROM learning_development_extract_v2

GROUP BY training_type

ORDER BY Total_Cost DESC;

#Q11. Department-wise Training Summary
#Which departments receive the most training investment?
SELECT
    department_name,
    COUNT(*) AS training_sessions,
    COUNT(DISTINCT employee_id) AS employees_trained,
    ROUND(SUM(training_hours),2) AS total_training_hours,
    ROUND(SUM(training_cost),2) AS total_training_cost,
    ROUND(AVG(assessment_score),2) AS avg_assessment_score
FROM learning_development_extract_v2
GROUP BY department_name
ORDER BY total_training_cost DESC;
#Q12. Department Ranking by Average Assessment Score
#Which departments perform best after training?
SELECT
    department_name,
    ROUND(AVG(assessment_score),2) AS avg_assessment_score,

    RANK() OVER(
        ORDER BY AVG(assessment_score) DESC
    ) AS department_rank

FROM learning_development_extract_v2

GROUP BY department_name;
#Q13. Department Completion Rate
#Which departments have the highest training completion rate?
SELECT

department_name,

COUNT(*) AS total_training,

SUM(
CASE
WHEN completion_status='Completed'
THEN 1
ELSE 0
END
) completed_training,

ROUND(

SUM(
CASE
WHEN completion_status='Completed'
THEN 1
ELSE 0
END
)

*100.0

/

COUNT(*)

,2)

AS completion_rate

FROM learning_development_extract_v2

GROUP BY department_name

ORDER BY completion_rate DESC;
#Q14. Department-wise Cost per Employee
#Which departments spend the most on training per employee?
SELECT

department_name,

ROUND(

SUM(training_cost)

/ COUNT(DISTINCT employee_id)

,2)

AS cost_per_employee

FROM learning_development_extract_v2

GROUP BY department_name

ORDER BY cost_per_employee DESC;
#Q15. Department Performance After Training
#Which departments show the strongest post-training performance?
SELECT

department_name,

ROUND(AVG(avg_performance_score),2) AS performance_score,

ROUND(AVG(avg_goal_achievement),2) AS goal_achievement,

ROUND(AVG(avg_competency_score),2) AS competency_score,

ROUND(AVG(avg_manager_rating),2) AS manager_rating

FROM learning_development_extract_v2

GROUP BY department_name

ORDER BY performance_score DESC;
#Q16. Training Investment by Job Role
#Which job roles receive the highest investment in training?
SELECT

role_name,

COUNT(*) AS training_sessions,

ROUND(SUM(training_hours),2) AS total_training_hours,

ROUND(SUM(training_cost),2) AS total_training_cost,

ROUND(AVG(assessment_score),2) AS avg_assessment_score

FROM learning_development_extract_v2

GROUP BY role_name

ORDER BY total_training_cost DESC;
#Business Insight
#Identify roles receiving the highest L&D investment.
#Determine whether high-cost roles are also achieving better assessment scores.
#Support budget allocation decisions.#
#Q17. Top 10 Roles by Average Assessment Score
#Which roles perform best after training?
SELECT

role_name,

ROUND(AVG(assessment_score),2) AS avg_assessment_score,

DENSE_RANK() OVER(

ORDER BY AVG(assessment_score) DESC

) AS role_rank

FROM learning_development_extract_v2

GROUP BY role_name;
#Identify roles that respond best to training.
#Benchmark training effectiveness across job functions.

#Q18. Training Completion Rate by Role
#Which job roles receive the highest investment in training?
SELECT

role_name,

COUNT(*) AS training_sessions,

ROUND(SUM(training_hours),2) AS total_training_hours,

ROUND(SUM(training_cost),2) AS total_training_cost,

ROUND(AVG(assessment_score),2) AS avg_assessment_score

FROM learning_development_extract_v2

GROUP BY role_name

ORDER BY total_training_cost DESC;
#Identify roles receiving the highest L&D investment.
#Determine whether high-cost roles are also achieving better assessment scores.
#Support budget allocation decisions.
#Q17. Top 10 Roles by Average Assessment Score
#Which roles perform best after training?
SELECT

role_name,

ROUND(AVG(assessment_score),2) AS avg_assessment_score,

DENSE_RANK() OVER(

ORDER BY AVG(assessment_score) DESC

) AS role_rank

FROM learning_development_extract_v2

GROUP BY role_name;
#Identify roles that respond best to training.
#Benchmark training effectiveness across job functions.
#Q18. Training Completion Rate by Role
#Which job roles have the highest training completion rate?
SELECT

role_name,

COUNT(*) AS total_training,

SUM(

CASE

WHEN completion_status='Completed'

THEN 1

ELSE 0

END

) completed_training,

ROUND(

SUM(

CASE

WHEN completion_status='Completed'

THEN 1

ELSE 0

END

)

*100.0

/

COUNT(*)

,2)

AS completion_rate

FROM learning_development_extract_v2

GROUP BY role_name

ORDER BY completion_rate DESC;
#Identify roles struggling to complete mandatory learning.
#Target interventions for roles with low completion rates.
#Q19. Average Performance by Role
#Which job roles demonstrate the greatest performance after training?
SELECT

role_name,

ROUND(AVG(avg_performance_score),2) AS performance_score,

ROUND(AVG(avg_goal_achievement),2) AS goal_achievement,

ROUND(AVG(avg_competency_score),2) AS competency_score,

ROUND(AVG(avg_manager_rating),2) AS manager_rating

FROM learning_development_extract_v2

GROUP BY role_name

ORDER BY performance_score DESC;
#Identify high-performing roles after training.
#Evaluate whether training translates into measurable performance improvements.
#Q20. Executive Role Dashboard
#Provide an executive summary of learning effectiveness by role.
SELECT

role_name,

COUNT(*) AS training_sessions,

ROUND(SUM(training_cost),2) AS total_training_cost,

ROUND(SUM(training_hours),2) AS total_training_hours,

ROUND(AVG(assessment_score),2) AS avg_assessment_score,

ROUND(AVG(avg_performance_score),2) AS avg_performance_score,

ROUND(AVG(avg_output_score),2) AS avg_productivity,

ROUND(AVG(avg_kpi_achievement),2) AS avg_kpi_achievement

FROM learning_development_extract_v2

GROUP BY role_name

ORDER BY total_training_cost DESC;
#Which roles receive the highest investment?
#Which roles perform best after training?
#Which roles have the highest productivity gains?
#Is training investment aligned with business outcomes?
#Should future training budgets be reallocated?

#Q21. Manager-wise Training Summary
#Which managers oversee the most employee training?
SELECT

manager_name,

COUNT(*) AS training_sessions,

COUNT(DISTINCT employee_id) AS employees_trained,

ROUND(SUM(training_hours),2) AS total_training_hours,

ROUND(SUM(training_cost),2) AS total_training_cost,

ROUND(AVG(assessment_score),2) AS avg_assessment_score

FROM learning_development_extract_v2

GROUP BY manager_name

ORDER BY total_training_hours DESC;
#dentify managers who invest the most in employee development.
#Compare training investment across teams.
#Support manager accountability for learning initiatives.
#Q22. Rank Managers by Employee Performance
#Which managers lead the highest-performing teams after training?
SELECT

manager_name,

ROUND(AVG(avg_performance_score),2) AS performance_score,

DENSE_RANK() OVER(

ORDER BY AVG(avg_performance_score) DESC

) AS performance_rank

FROM learning_development_extract_v2

GROUP BY manager_name;
#Recognize managers whose teams consistently perform well.
#Share best management practices across the organization.
#Q23. Top 5 Managers by Training Cost
#Which managers are responsible for the highest training expenditure?
WITH ManagerCost AS

(

SELECT

manager_name,

ROUND(SUM(training_cost),2) AS total_training_cost

FROM learning_development_extract_v2

GROUP BY manager_name

)

SELECT *

FROM ManagerCost

ORDER BY total_training_cost DESC

LIMIT 5;
#Monitor where the L&D budget is concentrated.
#Evaluate whether higher spending delivers better outcomes.

#Q24. Manager Training Completion Rate
#Which managers achieve the highest training completion rates?
SELECT

manager_name,

COUNT(*) AS total_training,

SUM(

CASE

WHEN completion_status='Completed'

THEN 1

ELSE 0

END

) completed_training,

ROUND(

SUM(

CASE

WHEN completion_status='Completed'

THEN 1

ELSE 0

END

)

*100

/

COUNT(*)

,2)

AS completion_rate

FROM learning_development_extract_v2

GROUP BY manager_name

ORDER BY completion_rate DESC;
#Identify managers who successfully encourage employees to complete training.
#Highlight managers needing support to improve participation.
#Q25. Executive Manager Dashboard
#Provide a complete manager effectiveness summary.
SELECT

manager_name,

COUNT(DISTINCT employee_id) AS employees,

COUNT(*) AS training_sessions,

ROUND(SUM(training_cost),2) AS total_training_cost,

ROUND(AVG(training_hours),2) AS avg_training_hours,

ROUND(AVG(assessment_score),2) AS avg_assessment_score,

ROUND(AVG(avg_performance_score),2) AS avg_performance,

ROUND(AVG(avg_output_score),2) AS avg_productivity,

ROUND(AVG(avg_kpi_achievement),2) AS avg_kpi_achievement

FROM learning_development_extract_v2

GROUP BY manager_name

ORDER BY avg_performance DESC;
#Which managers develop employees most effectively?
#Do managers with higher training investments achieve better team performance?
#Which managers should mentor others?
#Where should HR focus coaching efforts?
# Business Question
# Which courses are most frequently taken by employees?

SELECT
    courses_taken,
    COUNT(*) AS employee_count
FROM learning_development_extract_v2
WHERE courses_taken IS NOT NULL
GROUP BY courses_taken
ORDER BY employee_count DESC;
# Business Insight
# • Identifies the most popular learning programs.
# • Helps HR understand employee learning preferences.
# • Supports future course planning and budgeting.

# SQL Concepts
# GROUP BY
# COUNT()
# ORDER BY
# Business Question
# Which skill areas receive the highest training participation?

SELECT

skill_areas,

COUNT(*) AS total_employees

FROM learning_development_extract_v2

WHERE skill_areas IS NOT NULL

GROUP BY skill_areas

ORDER BY total_employees DESC;
# Business Insight
# • Shows which business skills are receiving maximum investment.
# • Helps identify organizational capability-building priorities.
# • Useful for future learning roadmap planning.

# SQL Concepts
# GROUP BY
# ORDER BY
# Business Question
# Which training mode delivers the highest assessment scores?

SELECT

training_modes,

ROUND(AVG(assessment_score),2) AS avg_assessment_score,

ROUND(AVG(avg_performance_score),2) AS avg_performance,

ROUND(AVG(avg_output_score),2) AS avg_productivity

FROM learning_development_extract_v2

WHERE training_modes IS NOT NULL

GROUP BY training_modes

ORDER BY avg_assessment_score DESC;
# Business Insight
# • Compares Online, Classroom, Hybrid, and other delivery modes.
# • Helps identify the most effective learning format.
# • Supports optimization of future training delivery.

# SQL Concepts
# GROUP BY
# Aggregate Functions
# Business Question
# How do assessment scores vary across different course difficulty levels?

SELECT

difficulty_levels,

COUNT(*) AS total_training,

ROUND(AVG(assessment_score),2) AS avg_assessment_score,

ROUND(AVG(training_hours),2) AS avg_training_hours

FROM learning_development_extract_v2

WHERE difficulty_levels IS NOT NULL

GROUP BY difficulty_levels

ORDER BY avg_assessment_score DESC;
# Business Insight
# • Determines whether advanced courses produce better learning outcomes.
# • Helps evaluate course design and complexity.
# • Supports curriculum improvement.

# SQL Concepts
# GROUP BY
# AVG()
# COUNT()
# Business Question
# Provide an executive summary of learning program effectiveness.

SELECT

COUNT(*) AS training_sessions,

COUNT(DISTINCT employee_id) AS employees_trained,

ROUND(AVG(unique_courses),2) AS avg_courses_per_employee,

ROUND(AVG(avg_course_duration),2) AS avg_course_duration,

ROUND(AVG(assessment_score),2) AS avg_assessment_score,

ROUND(AVG(avg_completion_score),2) AS avg_course_completion_score,

ROUND(AVG(avg_performance_score),2) AS avg_performance_score,

ROUND(AVG(avg_output_score),2) AS avg_productivity_score

FROM learning_development_extract_v2;
# Business Insight
# • Provides an executive overview of learning program effectiveness.
# • Evaluates employee participation, learning quality, and business impact.
# • Supports strategic L&D planning and investment decisions.

# SQL Concepts
# Aggregate Functions
# Executive KPI Query
DESCRIBE learning_development_extract_v2;
# ==========================================================
# Q31. Certification Rate by Department
# ==========================================================

# Business Question
# Which departments have the highest employee certification rate?

SELECT

department_name,

COUNT(DISTINCT employee_id) AS total_employees,

SUM(active_certifications) AS active_certifications,

ROUND(AVG(avg_certification_score),2) AS avg_certification_score

FROM learning_development_extract_v2

GROUP BY department_name

ORDER BY active_certifications DESC;
# Business Insight
# • Identifies departments with the strongest certification culture.
# • Helps HR prioritize departments needing certification programs.
# • Useful for compliance and workforce capability planning.

# SQL Concepts
# GROUP BY
# SUM()
# AVG()
# ORDER BY
# ==========================================================
# Q32. Top Roles by Certified Skills
# ==========================================================

# Business Question
# Which job roles possess the highest number of certified skills?

SELECT

role_name,

SUM(certified_skills) AS certified_skills,

SUM(total_skills) AS total_skills,

ROUND(

SUM(certified_skills)*100/

NULLIF(SUM(total_skills),0)

,2)

AS certification_rate

FROM learning_development_extract_v2

GROUP BY role_name

ORDER BY certification_rate DESC;
# Business Insight
# • Highlights highly skilled job roles.
# • Measures workforce capability across roles.
# • Supports targeted upskilling initiatives.

# SQL Concepts
# NULLIF()
# Percentage Calculation
# GROUP BY

# ==========================================================
# Q33. Skill Area Popularity
# ==========================================================

# Business Question
# Which skill areas receive the highest learning investment?

SELECT

skill_areas,

COUNT(*) AS employees,

ROUND(AVG(training_hours),2) AS avg_training_hours,

ROUND(AVG(training_cost),2) AS avg_training_cost

FROM learning_development_extract_v2

WHERE skill_areas IS NOT NULL

GROUP BY skill_areas

ORDER BY employees DESC;
# Business Insight
# • Identifies the most in-demand organizational skills.
# • Supports strategic workforce planning.
# • Helps prioritize future learning investments.

# SQL Concepts
# GROUP BY
# Aggregate Functions
# ==========================================================
# Q34. Certification Impact on Performance
# ==========================================================

# Business Question
# Do certified employees demonstrate better performance?

SELECT

certification_received,

ROUND(AVG(avg_performance_score),2) AS avg_performance,

ROUND(AVG(avg_goal_achievement),2) AS avg_goal_achievement,

ROUND(AVG(avg_competency_score),2) AS avg_competency_score,

ROUND(AVG(avg_output_score),2) AS avg_productivity

FROM learning_development_extract_v2

GROUP BY certification_received;
# Business Insight
# • Evaluates the effectiveness of certification programs.
# • Measures business impact of employee certifications.
# • Supports investment decisions for certification initiatives.

# SQL Concepts
# GROUP BY
# AVG()
# ==========================================================
# Q35. Executive Certification & Skills Dashboard
# ==========================================================

# Business Question
# Provide an executive summary of certification and skills development.

SELECT

SUM(total_certifications) AS total_certifications,

SUM(active_certifications) AS active_certifications,

ROUND(AVG(avg_certification_score),2) AS avg_certification_score,

SUM(total_skills) AS total_skills,

SUM(certified_skills) AS certified_skills,

ROUND(

SUM(certified_skills)*100/

NULLIF(SUM(total_skills),0)

,2)

AS skill_certification_rate

FROM learning_development_extract_v2;
# Business Insight
# • Provides an executive overview of workforce skill development.
# • Measures organizational certification maturity.
# • Helps leadership evaluate learning outcomes and capability growth.

# SQL Concepts
# SUM()
# AVG()
# NULLIF()
# Executive KPI Query
-- ==========================================================
-- Q36. Top 10 Employees by Performance After Training
-- ==========================================================

# Business Question
# Which employees achieved the highest performance scores after completing training?

WITH EmployeePerformance AS
(
    SELECT
        employee_id,
        first_name,
        last_name,
        department_name,
        role_name,
        ROUND(AVG(avg_performance_score),2) AS performance_score
    FROM learning_development_extract_v2
    GROUP BY
        employee_id,
        first_name,
        last_name,
        department_name,
        role_name
)

SELECT *,
DENSE_RANK() OVER(ORDER BY performance_score DESC) AS Performance_Rank

FROM EmployeePerformance

LIMIT 10;
# Business Insight
# • Identifies top-performing employees after training.
# • Supports succession planning and talent recognition.
# • Helps identify employees who can mentor others.

# SQL Concepts
# CTE
# DENSE_RANK()
# Window Function
-- ==========================================================
-- Q37. Training Hours vs Performance Category
-- ==========================================================

# Business Question
# Does spending more time in training lead to better employee performance?

SELECT

CASE

WHEN training_hours < 10 THEN 'Less than 10 Hours'

WHEN training_hours BETWEEN 10 AND 20 THEN '10-20 Hours'

WHEN training_hours BETWEEN 21 AND 40 THEN '21-40 Hours'

ELSE 'More than 40 Hours'

END AS Training_Hours_Group,

COUNT(*) AS Employees,

ROUND(AVG(avg_performance_score),2) AS Avg_Performance,

ROUND(AVG(assessment_score),2) AS Avg_Assessment

FROM learning_development_extract_v2

GROUP BY Training_Hours_Group

ORDER BY Avg_Performance DESC;
# Business Insight
# • Helps determine the optimal duration of training.
# • Supports evidence-based learning program design.
# • Identifies diminishing returns from excessive training hours.

# SQL Concepts
# CASE
# GROUP BY
# Aggregate Functions
-- ==========================================================
-- Q38. Departments Performing Above Company Average
-- ==========================================================

# Business Question
# Which departments perform above the organization's average performance score?

WITH CompanyAverage AS
(
SELECT AVG(avg_performance_score) AS Company_Average
FROM learning_development_extract_v2
)

SELECT

department_name,

ROUND(AVG(avg_performance_score),2) AS Department_Performance

FROM learning_development_extract_v2

GROUP BY department_name

HAVING AVG(avg_performance_score) >
(
SELECT Company_Average
FROM CompanyAverage
)

ORDER BY Department_Performance DESC;
# Business Insight
# • Identifies departments exceeding company performance benchmarks.
# • Highlights best-performing business units.
# • Helps replicate successful learning practices.

# SQL Concepts
# CTE
# HAVING
# Subquery
-- ==========================================================
-- Q39. Assessment Score Quartiles
-- ==========================================================

# Business Question
# How are employees distributed across assessment score quartiles?

SELECT

employee_id,

assessment_score,

NTILE(4) OVER
(
ORDER BY assessment_score DESC
) AS Assessment_Quartile

FROM learning_development_extract_v2;
# Business Insight
# • Segments employees into high and low learning performers.
# • Supports targeted coaching and advanced learning programs.
# • Useful for talent segmentation.

# SQL Concepts
# NTILE()
# Window Function
-- ==========================================================
-- Q40. Executive Performance Dashboard
-- ==========================================================

# Business Question
# Provide an executive summary of employee performance after training.

SELECT

ROUND(AVG(avg_performance_score),2) AS Avg_Performance,

ROUND(AVG(avg_goal_achievement),2) AS Avg_Goal_Achievement,

ROUND(AVG(avg_competency_score),2) AS Avg_Competency,

ROUND(AVG(avg_manager_rating),2) AS Avg_Manager_Rating,

ROUND(AVG(assessment_score),2) AS Avg_Assessment,

ROUND(AVG(training_hours),2) AS Avg_Training_Hours,

ROUND(AVG(training_cost),2) AS Avg_Training_Cost

FROM learning_development_extract_v2;
# Business Insight
# • Provides leadership with a consolidated view of training effectiveness.
# • Helps evaluate whether training is improving employee performance.
# • Supports strategic investment in learning initiatives.

# SQL Concepts
# Aggregate Functions
# Executive KPI Dashboard
-- ==========================================================
-- Q41. Top 10 Employees by Productivity After Training
-- ==========================================================

# Business Question
# Which employees achieved the highest productivity after completing training?

WITH ProductivityRanking AS
(
    SELECT

        employee_id,
        first_name,
        last_name,
        department_name,
        role_name,

        ROUND(avg_output_score,2) AS output_score,
        ROUND(avg_efficiency_score,2) AS efficiency_score,
        ROUND(avg_kpi_achievement,2) AS kpi_achievement,

        ROW_NUMBER() OVER
        (
            ORDER BY avg_output_score DESC,
                     avg_kpi_achievement DESC
        ) AS productivity_rank

    FROM learning_development_extract_v2
)

SELECT *

FROM ProductivityRanking

WHERE productivity_rank <= 10;
# Business Insight
# • Identifies employees delivering the highest productivity after training.
# • Helps recognize high performers for rewards and succession planning.
# • Enables managers to identify best practices that can be shared across teams.

# SQL Concepts
# CTE
# ROW_NUMBER()
# Window Function
-- ==========================================================
-- Q42. Training Cost vs Productivity by Department
-- ==========================================================

# Business Question
# Which departments achieve the highest productivity for their training investment?

SELECT

department_name,

ROUND(SUM(training_cost),2) AS total_training_cost,

ROUND(AVG(avg_output_score),2) AS avg_output_score,

ROUND(AVG(avg_efficiency_score),2) AS avg_efficiency_score,

ROUND(AVG(avg_kpi_achievement),2) AS avg_kpi_achievement,

ROUND(SUM(total_tasks_completed),0) AS total_tasks_completed

FROM learning_development_extract_v2

GROUP BY department_name

ORDER BY avg_output_score DESC;
# Business Insight
# • Compares departmental training investment with productivity outcomes.
# • Helps identify departments generating the highest return from training.
# • Supports future budget allocation decisions.

# SQL Concepts
# GROUP BY
# Aggregate Functions
-- ==========================================================
-- Q43. Productivity by Training Mode
-- ==========================================================

# Business Question
# Which training delivery mode results in the highest employee productivity?

SELECT

training_modes,

ROUND(AVG(avg_output_score),2) AS avg_output_score,

ROUND(AVG(avg_efficiency_score),2) AS avg_efficiency_score,

ROUND(AVG(avg_kpi_achievement),2) AS avg_kpi_achievement

FROM learning_development_extract_v2

WHERE training_modes IS NOT NULL

GROUP BY training_modes

ORDER BY avg_output_score DESC;
# Business Insight
# • Evaluates the effectiveness of online, classroom, and hybrid learning.
# • Supports decisions on preferred delivery methods.
# • Helps optimize future training strategies.

# SQL Concepts
# GROUP BY
# AVG()
-- ==========================================================
-- Q44. Estimated Training ROI by Department
-- ==========================================================

# Business Question
# Which departments generate the highest estimated return on training investment?

SELECT

department_name,

ROUND(SUM(training_cost),2) AS training_cost,

ROUND(AVG(avg_output_score),2) AS productivity_score,

ROUND(

AVG(avg_output_score)

/ NULLIF(AVG(training_cost),0)

,4)

AS estimated_roi

FROM learning_development_extract_v2

GROUP BY department_name

ORDER BY estimated_roi DESC;
# Business Insight
# • Provides a simple indicator of productivity generated per unit of training cost.
# • Highlights departments where training investment appears most effective.
# • Supports evidence-based budgeting for future L&D programs.
#
# Note:
# • This is an estimated analytical ROI metric, not a financial ROI calculation.

# SQL Concepts
# NULLIF()
# GROUP BY
# Derived Metrics
-- ==========================================================
-- Q45. Executive Productivity & ROI Dashboard
-- ==========================================================

# Business Question
# Provide an executive summary of productivity and training ROI.

SELECT

ROUND(SUM(training_cost),2) AS total_training_cost,

ROUND(AVG(training_hours),2) AS avg_training_hours,

ROUND(AVG(avg_output_score),2) AS avg_output_score,

ROUND(AVG(avg_efficiency_score),2) AS avg_efficiency_score,

ROUND(AVG(avg_kpi_achievement),2) AS avg_kpi_achievement,

ROUND(AVG(total_tasks_completed),2) AS avg_tasks_completed,

ROUND(AVG(assessment_score),2) AS avg_assessment_score

FROM learning_development_extract_v2;
# Business Insight
# • Summarizes organizational productivity after training.
# • Helps executives evaluate whether learning investments are delivering measurable business outcomes.
# • Serves as a high-level KPI dashboard for L&D leadership.

# SQL Concepts
# Aggregate Functions
# Executive KPI Dashboard
-- ==========================================================
-- Q46. Top 10 Employees with the Highest Learning Effectiveness
-- ==========================================================

# Business Question
# Which employees demonstrate the strongest overall learning effectiveness based on assessment, performance, and productivity?

WITH LearningEffectiveness AS
(
    SELECT

        employee_id,
        first_name,
        last_name,
        department_name,
        role_name,

        assessment_score,
        avg_performance_score,
        avg_output_score,

        ROUND(
            (assessment_score +
             avg_performance_score +
             avg_output_score) / 3
        ,2) AS learning_effectiveness_score

    FROM learning_development_extract_v2
)

SELECT

*,

DENSE_RANK() OVER(
ORDER BY learning_effectiveness_score DESC
) AS effectiveness_rank

FROM LearningEffectiveness

LIMIT 10;
# Business Insight
# • Identifies employees who benefit the most from training.
# • Supports succession planning and leadership development.
# • Helps identify future mentors and internal trainers.

# SQL Concepts
# CTE
# DENSE_RANK()
# Derived Metrics

-- ==========================================================
-- Q47. Departments Requiring Additional Training Investment
-- ==========================================================

# Business Question
# Which departments should receive additional learning support?

SELECT

department_name,

ROUND(AVG(assessment_score),2) AS assessment_score,

ROUND(AVG(avg_performance_score),2) AS performance_score,

ROUND(AVG(avg_output_score),2) AS productivity_score,

CASE

WHEN AVG(avg_output_score) < 60
AND AVG(avg_performance_score) < 60

THEN 'High Priority'

WHEN AVG(avg_output_score) < 75

THEN 'Medium Priority'

ELSE 'Low Priority'

END AS training_priority

FROM learning_development_extract_v2

GROUP BY department_name

ORDER BY assessment_score;
# Business Insight
# • Prioritizes departments for future training investment.
# • Enables HR to allocate budgets based on business need.
# • Supports evidence-based workforce development planning.

# SQL Concepts
# CASE
# GROUP BY
# Business Classification
-- ==========================================================
-- Q48. Employees with High Training Cost but Low Performance
-- ==========================================================

# Business Question
# Which employees received significant training investment but are not showing expected performance?

SELECT

employee_id,

first_name,

last_name,

department_name,

training_cost,

avg_performance_score,

avg_output_score

FROM learning_development_extract_v2

WHERE training_cost >
(
SELECT AVG(training_cost)

FROM learning_development_extract_v2
)

AND avg_performance_score <
(
SELECT AVG(avg_performance_score)

FROM learning_development_extract_v2
)

ORDER BY training_cost DESC;
# Business Insight
# • Identifies employees requiring additional coaching.
# • Helps evaluate the effectiveness of learning investments.
# • Supports personalized development plans.

# SQL Concepts
# Subqueries
# Filtering
# Comparative Analysis

-- ==========================================================
-- Q49. Overall Learning & Development KPI Dashboard
-- ==========================================================

# Business Question
# What are the organization's overall Learning & Development KPIs?

SELECT

COUNT(*) AS training_sessions,

COUNT(DISTINCT employee_id) AS employees_trained,

ROUND(SUM(training_cost),2) AS total_training_cost,

ROUND(SUM(training_hours),2) AS total_training_hours,

ROUND(AVG(assessment_score),2) AS avg_assessment_score,

ROUND(AVG(avg_completion_score),2) AS avg_course_completion_score,

ROUND(AVG(avg_performance_score),2) AS avg_performance_score,

ROUND(AVG(avg_output_score),2) AS avg_productivity_score,

ROUND(AVG(avg_kpi_achievement),2) AS avg_kpi_achievement,

SUM(active_certifications) AS active_certifications,

SUM(certified_skills) AS certified_skills

FROM learning_development_extract_v2;
# Business Insight
# • Provides a single executive view of organizational learning performance.
# • Summarizes training investment, learning outcomes, certifications, and productivity.
# • Supports strategic workforce planning and leadership reporting.

# SQL Concepts
# Aggregate Functions
# Executive KPI Dashboard
-- ==========================================================
-- Q50. Executive Learning Effectiveness Scorecard
-- ==========================================================

# Business Question
# Which departments deliver the strongest overall learning effectiveness?

WITH DepartmentScorecard AS
(
SELECT

department_name,

ROUND(AVG(assessment_score),2) AS assessment_score,

ROUND(AVG(avg_performance_score),2) AS performance_score,

ROUND(AVG(avg_output_score),2) AS productivity_score,

ROUND(AVG(avg_kpi_achievement),2) AS kpi_score,

ROUND(AVG(training_cost),2) AS avg_training_cost

FROM learning_development_extract_v2

GROUP BY department_name
)

SELECT

department_name,

assessment_score,

performance_score,

productivity_score,

kpi_score,

avg_training_cost,

ROUND(
(
assessment_score +
performance_score +
productivity_score +
kpi_score
)/4
,2) AS learning_effectiveness_score,

RANK() OVER(
ORDER BY
(
assessment_score +
performance_score +
productivity_score +
kpi_score
)/4 DESC
) AS department_rank

FROM DepartmentScorecard;
# Business Insight
# • Creates an executive scorecard to compare departments using a composite learning effectiveness score.
# • Helps leadership identify high-performing departments and those needing additional support.
# • Supports strategic decisions on training budgets, capability development, and workforce planning.

# SQL Concepts
# CTE
# RANK()
# Composite KPI
# Window Function
