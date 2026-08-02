{{ config(materialized='table') }}

select 
    ID,
    NAME,
    AGE,
    MARKS
from
    {{ source('landing', 'student') }}