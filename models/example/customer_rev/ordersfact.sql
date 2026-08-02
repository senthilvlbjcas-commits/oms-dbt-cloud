SELECT
    S.ID,
    S.NAME,
    S.AGE,
    S.MARKS,
    E.DEPT,
    E.SALARY
FROM
	{{ ref('Student_stg') }} S
JOIN
	{{ ref('Employee_stg') }} E ON S.ID = E.ID

GROUP BY 1,2,3,4,5,6
