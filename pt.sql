/*
	- Khám nghiệm tử thi
	NOT IN thực chất là so sánh kiểu này:
		id NOT IN (1, 2, NULL)
	Tương đương:
		id != 1 AND id != 2 AND id != NULL
	Mà trong SQL:
		id != NULL  ->  UNKNOWN (không phải TRUE)
	→ cả biểu thức trở thành:
		TRUE AND TRUE AND UNKNOWN  =>  UNKNOWN
	-Trong mệnh đề WHERE:
		Chỉ nhận TRUE
		FALSE hoặc UNKNOWN đều bị loại
	==> Kết quả: lọc hết tất cả => trả về 0 dòng
    
    -Giải pháp: phải loại NULL ngay trong subquery để tập so sánh không còn NULL nữa

	where course_id is not null

*/

select *
from Courses
where id not in (
	select course_id
	from Enrollments
	where course_id is not null
);

-- C2: dùng NOT EXISTS
select *
from Courses c
where not exists (
	select 1
	from Enrollments e
	where e.course_id = c.id
);