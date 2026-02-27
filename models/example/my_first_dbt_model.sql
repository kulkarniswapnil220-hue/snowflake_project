select
  c.customer_id,
  {{upper_column('c.customer_name') }} as customer_name_upper,
  s.status_desc
from {{source('raw_data', 'customers') }} c
left join {{ ref('status_mapping') }} s
  on c.status_code = s.status_code
WHERE country = '{{ var("country") }}'