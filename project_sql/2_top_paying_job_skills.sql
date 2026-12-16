/*
- Start with the top 10 highest paying remote Data Analyst jobs from first query.
- Add the specific skills required for these roles.
- Why: It provides a detailed look at which high-paying jobs demannd certain skills,
    telling job seekers which skills align with top salaries.
*/

WITH top_paying_jobs AS (
SELECT
    job_id,
    job_title,
    job_posted_date,
    cd.name AS company_name
FROM
    job_postings_fact as jpf
LEFT JOIN
    company_dim AS cd
    ON cd.company_id = jpf.company_id
WHERE
    job_title_short = 'Data Analyst' AND
    job_work_from_home = TRUE AND
    salary_year_avg IS NOT NULL
ORDER BY
    salary_year_avg DESC
LIMIT
    10
),
top_paying_job_skills AS (
SELECT
    top_paying_jobs.*,
    sd.skills
FROM
    top_paying_jobs
INNER JOIN skills_job_dim AS sjd ON sjd.job_id = top_paying_jobs.job_id
INNER JOIN skills_dim AS sd ON sd.skill_id = sjd.skill_id
)

SELECT
    skills,
    COUNT(*) AS job_count
FROM
    top_paying_job_skills
GROUP BY
    skills
ORDER BY
    job_count DESC
;

/*

*/