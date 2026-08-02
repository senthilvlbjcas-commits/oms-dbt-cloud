{{ config(materialized='table') }}

select 
    ID,
    NAME,
    AGE,
    state
from
    {{ source('landing', 'customer') }}