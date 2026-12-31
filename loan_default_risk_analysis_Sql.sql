USE `loan default risk analysis`;

-- Q1A. What is the over all default rate? -- 

Select 
 Count(*) as total_loans,
 Sum(defaulted) as total_defaults,
 round(Sum(defaulted)/count(*)*100,2) as default_percent
from loan_applications;

-- Q1B. how does it break down by credit score range (e.g., 520–599, 600–649, 650–699, 700–749, 750+)? --

Select 
  Case 
    when bp.credit_score between 520 and 599 then '520-599'
    when bp.credit_score between 600 and 649 then '600–649'
    when bp.credit_score between 650 and 699 then '650–699'
    when bp.credit_score between 700 and 749 then '700–749'
    when bp.credit_score >= 750 then '750+'
    else 'Below 520'
    end as credit_score_bucket,
 Count(*) as total_loans,
 Sum(defaulted) as total_defaults,
 round(Sum(defaulted)/count(*)*100,2) as default_percent
 From loan_applications la
 join borrower_profiles bp on la.borrower_id = bp.borrower_id
 group by credit_score_bucket
 order by credit_score_bucket;
 
-- Which credit score bucket has the highest default rate? --
Select 
  Case 
    when bp.credit_score between 520 and 599 then '520-599'
    when bp.credit_score between 600 and 649 then '600–649'
    when bp.credit_score between 650 and 699 then '650–699'
    when bp.credit_score between 700 and 749 then '700–749'
    when bp.credit_score >= 750 then '750+'
    else 'Below 520'
    end as credit_score_bucket,
 Count(*) as total_loans,
 Sum(defaulted) as total_defaults,
 round(Sum(defaulted)/count(*)*100,2) as default_percent
 From loan_applications la
 join borrower_profiles bp on la.borrower_id = bp.borrower_id
 group by credit_score_bucket
 order by default_percent Desc
 limit 1;
 
 -- Q2A. Is there a relationship between a borrower’s debt-to-income (DTI) ratio and the likelihood of defaulting? 
 
 Select 
       Case 
         when dti_ratio < 20 then '0-19'
         when dti_ratio between 20 and 29 then '20-29'
         when dti_ratio between 30 and 39 then '30-39'
         when dti_ratio between 40 and 49 then '40-49'
         Else '50+'
         end as dti_ratio_bucket,
 Count(*) as total_loans,
 Sum(defaulted) as total_defaults,
 round(Sum(defaulted)/count(*)*100,2) as default_percent
 From loan_applications
 group by dti_ratio_bucket
 order by dti_ratio_bucket;
 
 -- Q3A. Which loan purposes have the highest default rates? --
 
 Select 
   loan_purpose,
   Count(*) as total_loans,
   Sum(defaulted) as total_defaults,
   round(Sum(defaulted)/count(*)*100,2) as default_percent
 From loan_applications
 group by loan_purpose
 Order by default_percent desc;
 
  Select 
   loan_purpose,
   Count(*) as total_loans,
   Sum(defaulted) as total_defaults,
   round(Sum(defaulted)/count(*)*100,2) as default_percent
 From loan_applications
 group by loan_purpose
 Order by default_percent desc
 limit 1;
 
 -- Q3B. Does the average loan amount differ significantly between defaulted and non-defaulted loans? --
 
 Select 
  Defaulted, 
  Count(*) as total_Loans,
  round(avg(loan_amount), 0) as avg_loan_amount,
  min(loan_amount) as min_loan,
  max(loan_amount) as max_loan
 From loan_applications
 group by defaulted;
 
 -- Q4A How do employment status affect default risk? --
 
 Select 
    bp.employment_status,
 Count(*) as total_loans,
   Sum(la.defaulted) as total_defaults,
   round(Sum(la.defaulted)/count(*)*100,2) as default_percent
  from loan_applications la
  join borrower_profiles bp on la.borrower_id = bp.borrower_id
  group by employment_status
  Order by default_percent desc;
 
 -- Q4B How do years employed affect default risk? --
 
 Select 
   case 
     when bp.years_employed < 2 then '<2 years'
     when bp.years_employed between 2 and 5 then '2-5 years'
	 when bp.years_employed between 6 and 10 then '6-10 years'
     else '10+ years'
     end as employment_tenure,
   Count(*) as total_loans,
   Sum(la.defaulted) as total_defaults,
   round(Sum(la.defaulted)/count(*)*100,2) as default_percent
  from loan_applications la
  join borrower_profiles bp on la.borrower_id = bp.borrower_id
  group by employment_tenure
  Order by 
	    Case employment_tenure
        when '<2 years' then 1
        when '2-5 years' then 2
        when '6-10 years' then 3
        When '10+ years' then 4
        else 5
        end asc;
        
-- Q4B How do years employed affect default risk? --

Select 
    Case 
      when bp.years_employed < 2 then '<2 years'
      else '2+ years'
      end as employment_group,
   Count(*) as total_loans,	
   Sum(la.defaulted) as total_defaults,
   round(Sum(la.defaulted)/count(*)*100,2) as default_percent
  from loan_applications la
  join borrower_profiles bp on la.borrower_id = bp.borrower_id
  group by employment_group
  Order by employment_group;
      