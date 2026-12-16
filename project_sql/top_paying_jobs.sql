SELECT
    job_id,
    job_title,
    job_location,
    job_schedule_type,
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
;