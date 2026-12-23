 create TABLE AI_ADOPTION_STAGINGS
 (
 [Record_ID] nvarchar(50),
 [Year] int,
 [Country] nvarchar (255),
 [Industry]  nvarchar (255),
 [Company_Size]  nvarchar (255),
 [Job_Role]  nvarchar (255),
 [Age_Group]  nvarchar (255),
 [AI_Agent_Usage]  nvarchar (255),
 [AI_Agent_Type]  nvarchar (255),
 [Task_Automated] int,
 [Hours_Saved_Per_Week] float,
 [Productivity_Change_Percent] float,
 [AI_Skilled_Level]  nvarchar (255),
 [Training_Hours] int,
 [MonthlY_AI_Cost] money, 
 [Job_Satisfaction] int,
 [Workload_Level]  nvarchar (255),
 [Trust_in_AI] int,
 [Human_AI_Collaboration]  nvarchar (255),
 [Error_Rate] float,
 [Job_Risk_Level]  nvarchar (255),
 [Overall_AI_Impact]  nvarchar (255)
 )

 


 SELECT*
 FROM AI_ADOPTION_STAGINGS

 exec sp_rename 'dbo.AI_ADOPTION_STAGINGS.[Record_ID]', 'RECORD ID','COLUMN';
 exec sp_rename 'dbo.AI_ADOPTION_STAGINGS.[Year]', 'YEAR','COLUMN';
 exec sp_rename 'dbo.AI_ADOPTION_STAGINGS.[Country]','COUNTRY', 'COLUMN';
 exec sp_rename 'dbo.AI_ADOPTION_STAGINGS.[Industry]', 'INDUSTRY', 'COLUMN';
 exec sp_rename 'dbo.AI_ADOPTION_STAGINGS.[Company_Size]', 'COMPANY SIZE','COLUMN';
 exec sp_rename 'dbo.AI_ADOPTION_STAGINGS.[Job_Role]', 'JOB ROLE','COLUMN';
 exec sp_rename 'dbo.AI_ADOPTION_STAGINGS.[Age_Group]', 'AGE GROUP','COLUMN';
 exec sp_rename 'dbo.AI_ADOPTION_STAGINGS.[AI_Agent_Usage]', 'AI AGENT USAGE','COLUMN';
 exec sp_rename 'dbo.AI_ADOPTION_STAGINGS.[AI_Agent_Type]', 'AI AGENT TYPE','COLUMN';
 exec sp_rename 'dbo.AI_ADOPTION_STAGINGS.[Task_Automated]', 'TASK AUTOMATED','COLUMN';
 exec sp_rename 'dbo.AI_ADOPTION_STAGINGS.[Hours_Saved_Per_Week]', 'HOURS SAVED PER WEEK','COLUMN';
 exec sp_rename 'dbo.AI_ADOPTION_STAGINGS.[Productivity_Change_Percent]', 'PRODUCTIVITY CHANGE PERCENT','COLUMN';
 exec sp_rename 'dbo.AI_ADOPTION_STAGINGS.[AI_Skilled_Level]', 'AI SKILLED LEVEL','COLUMN';
 exec sp_rename 'dbo.AI_ADOPTION_STAGINGS.[Training_hours]', 'TRAINING HOURS','COLUMN';
 exec sp_rename 'dbo.AI_ADOPTION_STAGINGS.[MonthlY_AI_Cost]', 'MONTHLY AI COST','COLUMN';
 exec sp_rename 'dbo.AI_ADOPTION_STAGINGS.[Job_Satisfaction]', 'JOB SATISFACTION','COLUMN';
 exec sp_rename 'dbo.AI_ADOPTION_STAGINGS.[Workload_Level]', 'WORKLOAD LEVEL','COLUMN';
 exec sp_rename 'dbo.AI_ADOPTION_STAGINGS.[Trust_in_AI]', 'TRUST IN AI','COLUMN';
 exec sp_rename 'dbo.AI_ADOPTION_STAGINGS.[Human_AI_Collaboration]', 'HUMAN AI COLLABORATION','COLUMN';
 exec sp_rename 'dbo.AI_ADOPTION_STAGINGS.[Error_Rate]', 'ERROR RATE','COLUMN';
 exec sp_rename 'dbo.AI_ADOPTION_STAGINGS.[Job_Risk_level]', 'JOB RISK LEVEL','COLUMN';
 exec sp_rename 'dbo.AI_ADOPTION_STAGINGS.[Overall_AI_Impact]', 'OVERALL IMPACT','COLUMN';
  
 SELECT*
 FROM AI_ADOPTION_STAGINGS
 
 
update AI_ADOPTION_STAGINGS
set [COUNTRY] = REPLACE([COUNTRY], 'U.K.', 'United Kingdom');
update AI_ADOPTION_STAGINGS
set [COUNTRY] = REPLACE([COUNTRY], 'UK', 'United Kingdom');
update AI_ADOPTION_STAGINGS
set [COUNTRY] = REPLACE([COUNTRY], 'United States of America', 'United States');

update AI_ADOPTION_STAGINGS
SET [INDUSTRY] =REPLACE([INDUSTRY], 'Finance & Banking','Banking & Finance');
update AI_ADOPTION_STAGINGS
SET [INDUSTRY] =REPLACE([INDUSTRY],'Retail', 'Retail & E-commerce');
update AI_ADOPTION_STAGINGS
SET [INDUSTRY] =REPLACE([INDUSTRY],'Retail & E-commerce and E-commerce' ,'Retail & E-commerce');
update AI_ADOPTION_STAGINGS
SET [INDUSTRY] =REPLACE([INDUSTRY],'Retail & E-commerce & E-commerce' ,'Retail & E-commerce');


update AI_ADOPTION_STAGINGS
SET [INDUSTRY] =REPLACE([INDUSTRY], 'IT / Technology', 'Technology');
update AI_ADOPTION_STAGINGS
SET [INDUSTRY] =REPLACE([INDUSTRY], 'telecommunicationmunications', 'Telecommunication');
update AI_ADOPTION_STAGINGS
SET [INDUSTRY] =REPLACE([INDUSTRY],  'Consulting & Consulting & Professional Services', 'Consulting & Professional Services');


	 SELECT [INDUSTRY], COUNT([INDUSTRY])
 FROM AI_ADOPTION_STAGINGS
 GROUP BY [INDUSTRY]


 SELECT*
 FROM AI_ADOPTION_STAGINGS

 SELECT  [AGE GROUP], COUNT([AGE GROUP])
 FROM AI_ADOPTION_STAGINGS
 GROUP BY [AGE GROUP];

 DELETE FROM AI_ADOPTION_STAGINGS
WHERE[AGE GROUP]IS NULL

 update AI_ADOPTION_STAGINGS
SET [AGE GROUP] = REPLACE([AGE GROUP], '35 to 44', '35-44');
update AI_ADOPTION_STAGINGS
SET [AGE GROUP] = REPLACE([AGE GROUP], '45 to 54', '45-54');
update AI_ADOPTION_STAGINGS
SET [AGE GROUP] = REPLACE([AGE GROUP], '45–54', '45-54');
update AI_ADOPTION_STAGINGS
SET [AGE GROUP] = REPLACE([AGE GROUP], '25–34', '25-34');



 SELECT DISTINCT [COMPANY SIZE], COUNT([COMPANY SIZE])
 FROM AI_ADOPTION_STAGINGS
 GROUP BY [COMPANY SIZE]

 update AI_ADOPTION_STAGINGS
SET[COMPANY SIZE] = REPLACE([COMPANY SIZE], 'Medium (51-250) (51-250)', 'Medium (51-250)');
 update AI_ADOPTION_STAGINGS
SET[COMPANY SIZE] = REPLACE([COMPANY SIZE], 'Small(1-50))', 'Small(1-50)');
 update AI_ADOPTION_STAGINGS
SET[COMPANY SIZE] = REPLACE([COMPANY SIZE], 'Small(1-50) (1-50)', 'Small(1-50)');
update AI_ADOPTION_STAGINGS
SET[COMPANY SIZE] = REPLACE([COMPANY SIZE], 'Large (251-1000) (251-1000)', 'Large(251-1000)');
update AI_ADOPTION_STAGINGS
SET[COMPANY SIZE] = REPLACE([COMPANY SIZE], 'Large(251-1000) (251-1000)', 'Large(251-1000)');
update AI_ADOPTION_STAGINGS
SET[COMPANY SIZE] = REPLACE([COMPANY SIZE], 'Large(251-1000) Enterprise(1000+)', 'Large(251-1000)');


 SELECT  [JOB ROLE], COUNT([JOB ROLE])
 FROM AI_ADOPTION_STAGINGS
 GROUP BY [JOB ROLE]
 update AI_ADOPTION_STAGINGS
SET[JOB ROLE] = REPLACE([JOB ROLE],'Finance Analyst', 'Financial Analyst');
 update AI_ADOPTION_STAGINGS
SET[JOB ROLE] = REPLACE([JOB ROLE],'Human Resources Specialist', 'HR Specialist');
 update AI_ADOPTION_STAGINGS
SET[JOB ROLE] = REPLACE([JOB ROLE],'Sales', 'Sales Representative');
 update AI_ADOPTION_STAGINGS
SET[JOB ROLE] = REPLACE([JOB ROLE],'Sales Representative Representative', 'Sales Representative');
 update AI_ADOPTION_STAGINGS
SET[JOB ROLE] = REPLACE([JOB ROLE],'Software Developer', 'Software Engineer');
 update AI_ADOPTION_STAGINGS
SET[JOB ROLE] = REPLACE([JOB ROLE],'SWE', 'Software Engineer');


 SELECT  [AI AGENT TYPE], COUNT([AI AGENT TYPE])
 FROM AI_ADOPTION_STAGINGS
 GROUP BY [AI AGENT TYPE]

  update AI_ADOPTION_STAGINGS
SET[AI AGENT TYPE] = REPLACE([AI AGENT TYPE],'WORKFLOW AUTOMATION AGENT', 'Workflow Automation Agent');

 SELECT  [AI SKILLED LEVEL], COUNT([AI SKILLED LEVEL])
 FROM AI_ADOPTION_STAGINGS
 GROUP BY [AI SKILLED LEVEL]

  update AI_ADOPTION_STAGINGS
SET[AI SKILLED LEVEL]= REPLACE([AI SKILLED LEVEL],'Adv.', 'Advanced');
update AI_ADOPTION_STAGINGS
SET[AI SKILLED LEVEL]= REPLACE([AI SKILLED LEVEL],'Novice', 'Beginner');
update AI_ADOPTION_STAGINGS
SET[AI SKILLED LEVEL]= REPLACE([AI SKILLED LEVEL],'Mid', 'Intermediate');

DELETE FROM AI_ADOPTION_STAGINGS
WHERE [AI SKILLED LEVEL] IS NULL




 SELECT  [HUMAN AI COLLABORATION], COUNT([HUMAN AI COLLABORATION])
 FROM AI_ADOPTION_STAGINGS
 GROUP BY [HUMAN AI COLLABORATION];

 update AI_ADOPTION_STAGINGS
SET[HUMAN AI COLLABORATION]= REPLACE([HUMAN AI COLLABORATION], 'HIGH', 'High');
 update AI_ADOPTION_STAGINGS
SET[HUMAN AI COLLABORATION]= REPLACE([HUMAN AI COLLABORATION], 'Medium', 'Moderate');



 SELECT  [OVERALL IMPACT], COUNT([OVERALL IMPACT])
 FROM AI_ADOPTION_STAGINGS
 GROUP BY [OVERALL IMPACT];