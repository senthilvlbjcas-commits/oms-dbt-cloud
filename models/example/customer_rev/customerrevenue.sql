{{ config(materialized='view') }}

SELECT
    OFA.ID,
    OFA.NAME,
    OFA.AGE,
    OFA.MARKS,
    OFA.DEPT,
    OFA.SALARY,
    CS.STATE
FROM
	{{ ref('ordersfact') }} OFA
JOIN
	{{ ref('Customer_stg') }} CS ON OFA.ID = CS.ID

GROUP BY 1,2,3,4,5,6,7