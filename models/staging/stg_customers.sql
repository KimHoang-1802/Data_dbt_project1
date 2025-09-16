-- Làm sạch và chuẩn hóa dữ liệu khách hàng
{{ config(materialized='view') }}

select
  customer_id,
  lower(trim(customer_name)) as customer_name_clean,
  lower(trim(email)) as email_clean,
  registration_date,
  {{ categorize_by_threshold('customer_id', 300, 200) }} as customer_tier
from {{ ref('customers') }}
where email is not null
  and registration_date is not null