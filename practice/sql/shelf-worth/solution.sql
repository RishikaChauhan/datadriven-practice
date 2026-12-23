with a as (select t.*, p.* from transactions t 
left join products p on t.product_id = p.product_id
)
select category, sum(price*quantity) as total_revenue from a group by category having category is not null
