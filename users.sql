/*Let's analyze the users of this store.
1.Calculate the number of users by country.*/

SELECT country
  ,COUNT(*) AS number_of_users
FROM `bigquery-public-data.thelook_ecommerce.users`
GROUP BY 1
ORDER BY 2 DESC;

/*2.Display user`s full name in a single column, age and gender non abbreviated*/

SELECT CONCAT(first_name,' ',last_name) AS full_name
  ,age
  ,CASE 
    WHEN gender='M' THEN 'MALE'
    WHEN gender='F' THEN 'FEMALE' END AS gender
FROM  `bigquery-public-data.thelook_ecommerce.users` 
ORDER BY 1;

/*3.Show the total amount of male users and the total amount of female users in this table.
Display the two results in the same row*/

SELECT
  (SELECT COUNT(gender)
  FROM `bigquery-public-data.thelook_ecommerce.users`
  WHERE gender='M') AS male_count
  ,(SELECT COUNT(gender)
  FROM `bigquery-public-data.thelook_ecommerce.users`
  WHERE gender='F') AS female_count
FROM `bigquery-public-data.thelook_ecommerce.users`
LIMIT 1;

/*4.Show all of the users grouped into age groups.
Show the total amount of users in each age group.
Order the list by the age group ascending.*/


SELECT COUNT(id) AS count_users
  ,CASE
    WHEN age<10 THEN '0-9 years'
    WHEN age<20 THEN '10-19 years'
    WHEN age<30 THEN '20-29 years'
    WHEN age<40 THEN '30-39 years'
    WHEN age<50 THEN '40-49 years'
    WHEN age<60 THEN '50-59 years'
    WHEN age<70 THEN '60-69 years'
    ELSE '70+' END AS age_group
FROM `bigquery-public-data.thelook_ecommerce.users`
GROUP BY 2
ORDER BY 2;

/*5.Calculate the number of using  traffic sourse by country. 
Show the percent of users that have 'M' as their gender and the percent of users that have 'F' as their gender. 
Round the answer to the nearest hundreth number and in percent form.*/

SELECT DISTINCT traffic_source
  ,country
  ,COUNT(*) AS count_source_usage
  ,ROUND((SUM(CASE WHEN gender='M' THEN 1 END)*100.0)/COUNT(*),2)||'%' AS genM
  ,ROUND((SUM(CASE WHEN gender='F' THEN 1 END)*100.0)/COUNT(*),2)||'%' AS genF
FROM `bigquery-public-data.thelook_ecommerce.users`
GROUP BY 1,2;
