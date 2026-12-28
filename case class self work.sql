use demo;
select*from student_marks;
select student_name,sql_marks,if(sql_marks>=50,"pass","fail") as status from student_marks;
select student_name,attendance_percentage,if(attendance_percentage>=75,"Eligible","Not Eligible") as Eligibility from student_marks;
select student_name,sql_marks,
case
	when sql_marks<50 then"Needs"
    when sql_marks<=74 then"Good"
    When sql_marks<=89 then"Very Good"
    Else "Excellent"
    end
as Performance_ctgry from student_marks;
select student_name,python_marks,
case
	when python_marks<50 then"F"
    when python_marks<=69 then"D"
    when python_marks<=79 then"C"
    when python_marks<=89 then"B"
    else "A"
    end
 as Grade from student_marks;
 select student_name,sql_marks,python_marks,
 case
	when sql_marks>75 and python_marks>75 then"Data Analytics Ready "
	when sql_marks<=75 and python_marks<=75 then"Needs Training"
    when sql_marks>75 or python_marks>75 then"Average"
    end
    as performance from student_marks;
    
    select student_name,sql_marks,python_marks,excel_marks,powerbi_marks,
    case
		when sql_marks>=python_marks
        and sql_marks>=excel_marks
        and sql_marks>=powerbi_marks
        then "Sql"
        when python_marks>=sql_marks
        and python_marks>=excel_marks
        and python_marks>=powerbi_marks
        then "Python"
        when excel_marks>=python_marks
        and excel_marks>=sql_marks
        and excel_marks>=powerbi_marks
        then "Excel"
        else "powerbi"
        end 
        as CTG from student_marks;