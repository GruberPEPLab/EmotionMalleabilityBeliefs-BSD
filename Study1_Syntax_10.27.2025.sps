* Encoding: UTF-8.

**EXCLUSION
-Fluent English: Fluent_English_T1 = 1
-Catch_Items: Catch_Items_Missed_T1 <= 1 (Participants who missed no more than 1 attention check will be included)
-Age_Yrs_T1 <= 25 (exclude anyone under 18)
-EMB_Scale_T1 = 1 Must have (1 = Yes, 0 = No)
-Not including the india site due to power (sample size too small)

COMPUTE filter_$=(Catch_Items_Missed_T1 <= 1 & EMB_Scale_T1 = 1 & Age_Yrs_T1 <= 25 & Age_Yrs_T1 >= 
    18 & Fluent_English_T1 = 1 & Site ne "999").
VARIABLE LABELS filter_$ 'Catch_Items_Missed_T1 <= 1 & EMB_Scale_T1 = 1 & Age_Yrs_T1 <= 25 & '+
    'Age_Yrs_T1 >= 18 & Fluent_English_T1 = 1 (FILTER)'.
VALUE LABELS filter_$ 0 'Not Selected' 1 'Selected'.
FORMATS filter_$ (f1.0).
FILTER BY filter_$.
EXECUTE.

*NOTE: WE USED a 1-7 scale instead of original 1-5 scale from 1 (strongly disagree) to 7 (strongly agree)
**Reverse-score ECB_1 and ECB_3 from 1-7 to 7-1
    
RECODE ECB_1 ECB_3 (1=7) (2=6) (3=5) (4=4) (5=3) (6=2) (7=1) INTO ECB_1r ECB_3r.
EXECUTE.

***COMPUTE_OVERALL_SCORE

COMPUTE ECB_Incremental_mean_T1=MEAN(ECB_1r,ECB_2,ECB_3r,ECB_4).
EXECUTE.

***************************************************************************************************************
PRELIMINARY ANALYSES
****************************************************************************************************************

****SKEWNESS & KURTOSIS
    
DESCRIPTIVES VARIABLES=ECB_Incremental_mean_T1 DSM5_4_5_Mania_MAX_T1 DSM5_1_2_Dep_MAX_T1 HPS20_tot_T1/SAVE
  /STATISTICS=MEAN STDDEV RANGE MIN MAX KURTOSIS SKEWNESS.

****BIVARIATE CORRELATIONS AMONG MAIN STUDY VARIABLES

CORRELATIONS
  /VARIABLES=ECB_Incremental_mean_T1 DSM5_1_2_Dep_MAX_T1 DSM5_4_5_Mania_MAX_T1 HPS20_tot_T1
  /PRINT=TWOTAIL NOSIG FULL
  /STATISTICS DESCRIPTIVES
  /MISSING=LISTWISE.

***************************************************************************************************************
DESCRIPTIVES
****************************************************************************************************************

****SAMPLE SIZE (OVERALL): N = 1,263
  
FREQUENCIES VARIABLES=ECB_Incremental_mean_T1
  /ORDER=ANALYSIS.

FREQUENCIES VARIABLES=HPS20_tot_T1 
/STATISTICS=MEAN MEDIAN MODE RANGE MIN MAX STDDEV VARIANCE.

FREQUENCIES VARIABLES=DSM5_4_5_Mania_MAX_T1 
/STATISTICS=MEAN MEDIAN MODE RANGE MIN MAX STDDEV VARIANCE.

FREQUENCIES VARIABLES=DSM5_1_2_Dep_MAX_T1
/STATISTICS=MEAN MEDIAN MODE RANGE MIN MAX STDDEV VARIANCE.

*****PARTICIPANT CHARACTERISTICS (TABLE 1): DEMOGRAPHICS
    
DESCRIPTIVES VARIABLES=Age_Yrs_T1 SES_Ladder_T1
  /STATISTICS=MEAN STDDEV MIN MAX.

FREQUENCIES VARIABLES=Gender_T1 Ethnicity_1_NativeAmerican_T1 Ethnicity_2_AsianAmerican_T1 
    Ethnicity_3_AfricanAmerican_T1 Ethnicity_4_Caucasian_T1 Ethnicity_5_HispanicLatinx_T1 
    Ethnicity_6_Other_T1 First_Gen_T1 Relationship_Status_T1 Parental_Income_T1 International_Student_T1    
  /ORDER=ANALYSIS.

***************************************************************************************************************
INTERNAL CONSISTENCY 
****************************************************************************************************************
  *HPS-48
  
   RELIABILITY
  /VARIABLES=HPS5_Fast_Ideas HPS7_Assertive HPS8_Restless HPS9_Amusing HPS10_Intense_Emotions 
    HPS11_Cant_Concentrate HPS15_Excited_No_Reason HPS18_Optimistic HPS22_Do_Everything HPS32_Hyper 
    HPS37_Mood_Fluctuates HPS38_Racing_Thoughts HPS39_Controlling_Others 
    HPS41_Brief_Work_Periods_Intense_Aspiration HPS42_Inspiring HPS45_Happy_Irritable 
    HPS46_Rules_Dont_Apply HPS17r_Average_Mood HPS27r_Normal HPS48r_Achievements_Forgotten
  /SCALE('HPS20_alpha') ALL
  /MODEL=ALPHA.


**************************************************************************************************************
MAIN ANALYSES - FULL SAMPLE
****************************************************************************************************************

********Research Question 1:  
Is there an association between emotion malleability belief scores and trait bipolar disorder risk? 

****HPS and EMB (no symptoms) LISTWISE

REGRESSION
  /DESCRIPTIVES MEAN STDDEV CORR SIG N
  /MISSING LISTWISE
  /STATISTICS COEFF OUTS R ANOVA COLLIN TOL CHANGE CI
  /CRITERIA=PIN(.05) POUT(.10) TOLERANCE(.0001)
  /NOORIGIN 
  /DEPENDENT ECB_Incremental_mean_T1
  /METHOD=ENTER Age_Yrs_T1 Gender_T1
  /METHOD=ENTER HPS20_tot_T1
  /SAVE PRED ZPRED COOK.


****HPS and EMB (symptoms controlled for) 

REGRESSION
  /DESCRIPTIVES MEAN STDDEV CORR SIG N
  /MISSING LISTWISE
  /STATISTICS COEFF OUTS R ANOVA COLLIN TOL CHANGE CI 
  /CRITERIA=PIN(.05) POUT(.10) TOLERANCE(.0001)
  /NOORIGIN 
  /DEPENDENT ECB_Incremental_mean_T1
  /METHOD=ENTER Age_Yrs_T1 Gender_T1
  /METHOD=ENTER DSM5_1_2_Dep_MAX_T1 DSM5_4_5_Mania_MAX_T1
  /METHOD=ENTER HPS20_tot_T1
  /SAVE PRED ZPRED COOK.

********Research Question 2:
Is there an association between emotion malleability belief scores and bipolar disorder-relevant mood symptom severity? 

REGRESSION
  /DESCRIPTIVES MEAN STDDEV CORR SIG N
  /MISSING LISTWISE
  /STATISTICS COEFF OUTS R ANOVA COLLIN TOL CHANGE CI
  /CRITERIA=PIN(.05) POUT(.10) TOLERANCE(.0001)
  /NOORIGIN 
  /DEPENDENT ECB_Incremental_mean_T1
  /METHOD=ENTER Age_Yrs_T1 Gender_T1
  /METHOD=ENTER DSM5_1_2_Dep_MAX_T1 DSM5_4_5_Mania_MAX_T1
  /SAVE PRED ZPRED COOK.


******Exploratory Aim #3
    
COMPUTE filter_2=(Catch_Items_Missed_T1 <= 1 & EMB_Scale_T1 = 1 & Age_Yrs_T1 <= 25 & Age_Yrs_T1 >= 
    18 & Fluent_English_T1 = 1 & Site ne "999" & White_vs_Asian >= 0).
VARIABLE LABELS filter_$ 'Catch_Items_Missed_T1 <= 1 & EMB_Scale_T1 = 1 & Age_Yrs_T1 <= 25 & '+
    'Age_Yrs_T1 >= 18 & Fluent_English_T1 = 1 (FILTER)'.
VALUE LABELS filter_$ 0 'Not Selected' 1 'Selected'.
FORMATS filter_$ (f1.0).
FILTER BY filter_2.
EXECUTE.

DESCRIPTIVES VARIABLES = HPS20_tot_T1 DSM5_1_2_Dep_MAX_T1 DSM5_4_5_Mania_MAX_T1 
   
FREQUENCIES VARIABLES = White_vs_Asian
    
    ** Center BD-risk (HPS-20) to reduce multicollinearity.
**Note mean value of HPS20_tot_T1 is 8.0404 

COMPUTE HPS20_tot_T1_Centered = HPS20_tot_T1 - 8.0404.
EXECUTE.

**Create Interaction Term: BD-risk (Centered) × Ethnicity.
COMPUTE HPS20_x_Ethnicity = HPS20_tot_T1_Centered * White_vs_Asian.
EXECUTE.

** Center DSM-5 Depression symptoms to reduce multicollinearity.
**Note the mean of depression symptoms in the sample was 1.17888

COMPUTE DSM_Dep_Centered = DSM5_1_2_Dep_MAX_T1 -1.17888.
EXECUTE.

** Center DSM-5 Mania symptoms to reduce multicollinearity.
**Note the mean of mania symptoms in the sample was 1.22408

COMPUTE DSM_Mania_Centered = DSM5_4_5_Mania_MAX_T1 -1.22408.
EXECUTE.

**Create Interaction Term: DSM-5 Depression (Centered) × Ethnicity.
COMPUTE DSM_Dep_Centered_x_Ethnicity = DSM_Dep_Centered * White_vs_Asian.
EXECUTE.



**Looking at moderation between HPS-20 and Ethnicity 

REGRESSION
  /DESCRIPTIVES MEAN STDDEV CORR SIG N
  /MISSING LISTWISE
  /STATISTICS COEFF OUTS R ANOVA COLLIN TOL CHANGE CI 
  /CRITERIA=PIN(.05) POUT(.10) TOLERANCE(.0001)
  /NOORIGIN 
  /DEPENDENT ECB_Incremental_mean_T1  /* Emotion Malleability Beliefs as DV */
  /METHOD=ENTER Age_Yrs_T1 Gender_T1  /* Block 1: Standard Confounds */
  /METHOD=ENTER HPS20_tot_T1_Centered  /* Block 2: BD-Risk */
  /METHOD=ENTER DSM_Dep_Centered DSM_Mania_Centered  /* Block 3: BD-relevant Mood Symptoms */
  /METHOD=ENTER White_vs_Asian /* Block 4: Ethnicity (White vs. Asian) */
  /METHOD=ENTER HPS20_x_Ethnicity  /* Block 5: Interaction Term */
  /SAVE PRED RESID.

***Without BD-risk and mania symptoms in model as covariates 

REGRESSION
   /DESCRIPTIVES MEAN STDDEV CORR SIG N
  /MISSING LISTWISE
  /STATISTICS COEFF OUTS R ANOVA COLLIN TOL CHANGE CI 
  /CRITERIA=PIN(.05) POUT(.10) TOLERANCE(.0001)
  /NOORIGIN 
  /DEPENDENT ECB_Incremental_mean_T1  /* Emotion Malleability Beliefs as DV */
  /METHOD=ENTER Age_Yrs_T1 Gender_T1  /* Block 1: Standard Confounds */
  /METHOD=ENTER DSM_Dep_Centered  /* Block 3: BD-relevant Mood Symptoms */
  /METHOD=ENTER White_vs_Asian  /* Block 4: Ethnicity (White vs. Asian) */
  /METHOD=ENTER DSM_Dep_Centered_x_Ethnicity  /* Block 5: Interaction Term */
  /SAVE PRED RESID.

**************************************************************************************************************
MAIN ANALYSES - HIGH RISK SAMPLE
****************************************************************************************************************

* Create a binary grouping variable: 1 = high risk, 0 = not.
COMPUTE HPS_20_high_risk_group = (ZHPS_T1> 1.82).
EXECUTE.

FILTER BY HPS_20_high_risk_group
    
********Research Question 1:  
Is there an association between emotion malleability belief scores and trait bipolar disorder risk in the high risk group? 

****HPS and EMB (no symptoms)

REGRESSION
  /DESCRIPTIVES MEAN STDDEV CORR SIG N
  /MISSING LISTWISE
  /STATISTICS COEFF OUTS R ANOVA COLLIN TOL CHANGE CI
  /CRITERIA=PIN(.05) POUT(.10) TOLERANCE(.0001)
  /NOORIGIN 
  /DEPENDENT ECB_Incremental_mean_T1
  /METHOD=ENTER Age_Yrs_T1 Gender_T1
  /METHOD=ENTER HPS20_tot_T1
  /SAVE PRED ZPRED COOK.

****HPS and EMB (symptoms controlled for)

REGRESSION
  /DESCRIPTIVES MEAN STDDEV CORR SIG N
  /MISSING LISTWISE
  /STATISTICS COEFF OUTS R ANOVA COLLIN TOL CHANGE CI
  /CRITERIA=PIN(.05) POUT(.10) TOLERANCE(.0001)
  /NOORIGIN 
  /DEPENDENT ECB_Incremental_mean_T1
  /METHOD=ENTER Age_Yrs_T1 Gender_T1
  /METHOD=ENTER DSM5_1_2_Dep_MAX_T1 DSM5_4_5_Mania_MAX_T1
  /METHOD=ENTER HPS20_tot_T1
  /SAVE PRED ZPRED COOK.


********Research Question 2:
Is there an association between emotion malleability belief scores and bipolar disorder-relevant mood symptom severity in the high risk group?

REGRESSION
  /DESCRIPTIVES MEAN STDDEV CORR SIG N
  /MISSING LISTWISE
  /STATISTICS COEFF OUTS R ANOVA COLLIN TOL CHANGE CI
  /CRITERIA=PIN(.05) POUT(.10) TOLERANCE(.0001)
  /NOORIGIN 
  /DEPENDENT ECB_Incremental_mean_T1
  /METHOD=ENTER Age_Yrs_T1 Gender_T1
  /METHOD=ENTER DSM5_1_2_Dep_MAX_T1 DSM5_4_5_Mania_MAX_T1
  /SAVE PRED ZPRED COOK.

FILTER OFF.
USE ALL.
EXECUTE.


    

