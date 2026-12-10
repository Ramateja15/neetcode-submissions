-- Write your query below
select distinct on (student_id) student_id,min(exam_id) as exam_id,score from exam_results where score in (select max(score) from exam_results 
group by student_id)  group by student_id,score order by student_id