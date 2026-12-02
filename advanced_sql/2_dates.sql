/*
- Find companies (incl. company name) that have posted jobs with health insurance.
- Postings made in second quarter of 2023 (April, May, June).
- Use date extraction to filter by quarter.
*/

SELECT
    companies.name,
    job_postings.job_health_insurance,
    EXTRACT(QUARTER FROM job_postings.job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'America/New_York') AS job_posted_quarter,
    EXTRACT(YEAR FROM job_postings.job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'America/New_York') AS job_posted_year
FROM
    job_postings_fact AS job_postings
LEFT JOIN
    company_dim AS companies
    ON job_postings.company_id = companies.company_id
WHERE
    job_postings.job_health_insurance = TRUE
    AND EXTRACT(YEAR FROM job_postings.job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'America/New_York') = 2023
    AND EXTRACT(QUARTER FROM job_postings.job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'America/New_York') = 2
GROUP BY
    job_posted_quarter,
    job_posted_year,
    companies.name,
    job_postings.job_health_insurance