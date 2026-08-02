{{ config(materialized='table') }}

select 
    ID,
    NAME,
    DEPT,
    SALARY
from
    {{ source('landing', 'employees') }}