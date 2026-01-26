with raw_users as (
    select * from {{ source('retail_api', 'api_users') }}
)

select
    id as user_id,
    email,
    username,
    -- Aplanando JSON de nombre
    name:firstname::string as first_name,
    name:lastname::string as last_name,
    -- Aplanando JSON de dirección
    address:city::string as city,
    address:street::string as street,
    address:number::int as street_number,
    address:zipcode::string as zipcode,
    phone
from raw_users