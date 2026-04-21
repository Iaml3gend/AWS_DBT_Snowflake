{%macro response_rate_tag(column_name)%}
case when {{column_name}} >=95 then 'Excellent'
when {{column_name}} >=75 then 'Good'
when {{column_name}} >=50 then 'Average'
else 'Poor'
end
 {%endmacro%}