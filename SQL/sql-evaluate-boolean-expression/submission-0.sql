-- Write your query below
select e.left_operand,e.operator,e.right_operand,
case 
WHEN e.operator = '>' AND lv.value > rv.value THEN 'true'
        WHEN e.operator = '<' AND lv.value < rv.value THEN 'true'
        WHEN e.operator = '=' AND lv.value = rv.value THEN 'true'
        ELSE 'false'
end as value 
from expressions e
join variables lv on e.left_operand = lv.name
join variables rv on e.right_operand = rv.name