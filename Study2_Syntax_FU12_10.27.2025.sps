* Encoding: UTF-8.

*********************************************************************************************
**************************ELIGIBILITY FILTER (SELECT ONLY ELIGIBLE PARTICIPANTS)************
*********************************************************************************************
***Filter for eligible participants
***Note: BD group only, Eligible EMB data & FU12 Data (Qualtrics or Interview Data)
    
USE ALL.
COMPUTE filter_$=(Eligible_EMB = 1 & (FU12_Eligible_Interview = 1 OR FU12_Eligible_Qualtrics = 1) & Group = 1).
VARIABLE LABELS filter_$ 'Eligible_EMB = 1 & (FU12_Eligible_Interview = 1 OR FU12_Eligible_Qualtrics = 1) & Group = 1 (FILTER)'.
VALUE LABELS filter_$ 0 'Not Selected' 1 'Selected'.
FORMATS filter_$ (f1.0).
FILTER BY filter_$.
EXECUTE.


*********************************************************************************************
**************************PRELIMINARY ANALYES: OUTLIERS (MAIN STUDY VARIABLES)**********
*********************************************************************************************
FU12_ASRM_tot
FU12_BDISF_tot
FU12_MDQ_pos_YN
FU12_mdq_mania_number_past12mos
FU12_IDDL_dephx_YN
FU12_iddl_depression_number_past12mos
FU12_LFQ_FamilyLeisure_TOTALSCORE
FU12_LFQ_FriendsLeisure_TOTALSCORE
FU12_LFQ_HomeDuties_TOTALSCORE
FU12_LFQ_Work_TOTALSCORE

DESCRIPTIVES VARIABLES=FU12_ASRM_tot FU12_BDISF_tot FU12_MDQ_pos_YN FU12_mdq_mania_number_past12mos 
    FU12_IDDL_dephx_YN FU12_iddl_depression_number_past12mos FU12_LFQ_FamilyLeisure_TOTALSCORE 
    FU12_LFQ_FriendsLeisure_TOTALSCORE FU12_LFQ_HomeDuties_TOTALSCORE FU12_LFQ_Work_TOTALSCORE
  /SAVE
  /STATISTICS=MEAN STDDEV RANGE MIN MAX SEMEAN KURTOSIS SKEWNESS.

*********************************************************************************************
**************************PRELIMINARY ANALYSES: SKEWNESS & KURTOSIS*********************
*********************************************************************************************

***Skew +/- 2
***Kurtosis +/- 7

DESCRIPTIVES VARIABLES=FU12_ASRM_tot FU12_BDISF_tot FU12_MDQ_pos_YN FU12_mdq_mania_number_past12mos 
    FU12_IDDL_dephx_YN FU12_iddl_depression_number_past12mos FU12_LFQ_FamilyLeisure_TOTALSCORE 
    FU12_LFQ_FriendsLeisure_TOTALSCORE FU12_LFQ_HomeDuties_TOTALSCORE FU12_LFQ_Work_TOTALSCORE
  /SAVE
  /STATISTICS=MEAN STDDEV RANGE MIN MAX SEMEAN KURTOSIS SKEWNESS.


*********************************************************************************************
**************************INTERNAL RELIABILITY**********************************************
*********************************************************************************************

**Internal Reliability ASRM 12-month Follow-Up (FU12)

 RELIABILITY
  /VARIABLES= FU12_ASRM1 FU12_ASRM2 FU12_ASRM3 FU12_ASRM4 FU12_ASRM5
  /SCALE('ASRM_FU12_alpha') ALL
  /MODEL=ALPHA.


***Internal reliability BDI-SF 1-month Follow-up (FU12)

RELIABILITY
  /VARIABLES=FU12_BDISF1  FU12_BDISF2 FU12_BDISF3 FU12_BDISF4 FU12_BDISF5 FU12_BDISF6 
    FU12_BDISF7 FU12_BDISF8 FU12_BDISF9 FU12_BDISF10 FU12_BDISF11 FU12_BDISF12  
    FU12_BDISF13
  /SCALE('BDISF_FU12_alpha') ALL
  /MODEL=ALPHA.  


**********************************************************************************************
**********************MAIN STUDY ANALYSES**************************************************
**********************************************************************************************

***Are emotion malleability beliefs prospectively associated with increases in depression and mania symptom severity, depression and mood episodes, and functioning in the BD group at a 12-month follow-up?
***Consistent with previous analytic plans from this research team (e.g., https://osf.io/pvrhy), within the BD group we will conduct a hierarchical regression analysis with our emotion malleability belief (EMB) measure as the predictor variable separately for our mood symptom, mood episode, and functioning outcome variables. When significant prospective associations arise between EMB and these outcome measures, we will re-run regressions including implicit beliefs about emotion in Block 1 to examine associations beyond more general malleability beliefs. Across all regressions, multicollinearity statistics (e.g., tolerance and VIF) will be examined for acceptability, outlier cases will be assessed using Cooks’ distance, and missing data will be deleted listwise.
***We will conduct two separate regressions for each of our mood symptom measures at the 12-month follow-up (i.e., ASRM_12mo, BDI-SF_12mo) with Block 1 of the regression including standard confound variables (e.g., age, sex), Block 2 will include the respective symptom measure at baseline (ASRM_baseline or BDI-SF_baseline) to examine increases in symptom severity from baseline to the 12-month followup, and Block 3 will include the emotion malleability belief (EMB) measure.

***AIM 3 Mood Symptoms FU12
2 regressions (Outcome variables: ASRM, one for BDISF)
Block 1: age sex
Block 2: baseline symptom measures (ASRM and BDISF only)
Block 3: Baseline EMB


***ASRM FU12

REGRESSION
  /DESCRIPTIVES MEAN STDDEV CORR SIG N
  /MISSING LISTWISE
  /STATISTICS COEFF OUTS R ANOVA COLLIN TOL CHANGE CI
  /CRITERIA=PIN(.05) POUT(.10)
  /NOORIGIN 
  /DEPENDENT FU12_ASRM_tot
  /METHOD=ENTER Age Gender
  /METHOD=ENTER ASRM_TOTAL_V1
  /METHOD=ENTER EmoBelief_Implicit.Emotion
  /SAVE COOK.

***BDISF FU12

REGRESSION
  /DESCRIPTIVES MEAN STDDEV CORR SIG N
  /MISSING LISTWISE
  /STATISTICS COEFF OUTS R ANOVA COLLIN TOL CHANGE CI
  /CRITERIA=PIN(.05) POUT(.10)
  /NOORIGIN 
  /DEPENDENT FU12_BDISF_tot
  /METHOD= ENTER Age Gender
  /METHOD=ENTER BDISF_TOTAL_V1
  /METHOD=ENTER EmoBelief_Implicit.Emotion
  /SAVE COOK.


***AIM 3 Mood Episode Occurrence and Frequency 
 Next, we will conduct four separate regressions for each of our mood episode occurrence (Y/N) and frequency measures at the 12-month follow-up (i.e., MDQ_12mo, IDD-L_12mo, maniafreq_12mo [MDQM], depressionfreq_12mo [IDDL]) with Block 1 including standard demographic confound variables (e.g., age, sex) and Block 2 including the emotion malleability belief (EMB) measure.
8 regressions (Outcome variables: MDQ_occurence, IDDL_occurrence, MDQ_freq, IDDL_freq, LFQ_family, LFQ_friends, LFQ_home, LFQ_work/school
Block 1: age sex
Block 2: Baseline EMB

***Note: BD group only, Eligible EMB data & FU12 Data (Qualtrics or Interview Data)

COMPUTE filter_$=(Eligible_EMB = 1 & (FU12_Eligible_Interview = 1 OR FU12_Eligible_Qualtrics = 1) & Group = 1).
VARIABLE LABELS filter_$ 'Eligible_EMB = 1 & (FU12_Eligible_Interview = 1 OR FU12_Eligible_Qualtrics = 1) & Group = 1 (FILTER)'.
VALUE LABELS filter_$ 0 'Not Selected' 1 'Selected'.

DESCRIPTIVES VARIABLES= FU12_DaysSinceV1_Qualtrics

***Mania Occurence during 12 month FU associations with EMBs

LOGISTIC REGRESSION VARIABLES FU12_MDQ_pos_YN
  /METHOD=ENTER Age Gender
  /METHOD=ENTER EmoBelief_Implicit.Emotion
  /CRITERIA=PIN(.05) POUT(.10)
  /SAVE=PRED LEVER lRESID COOK.

***Depression Occurence during 12 month FU associations with EMBs 

LOGISTIC REGRESSION VARIABLES FU12_IDDL_dephx_YN
  /METHOD=ENTER Age Gender
  /METHOD=ENTER EmoBelief_Implicit.Emotion
  /CRITERIA=PIN(.05) POUT(.10)
  /SAVE=PRED LEVER lRESID COOK.

**MDQ Frequency (Past 12 mos)

REGRESSION
  /DESCRIPTIVES MEAN STDDEV CORR SIG N
  /MISSING LISTWISE
  /STATISTICS COEFF OUTS R ANOVA COLLIN TOL CHANGE
  /CRITERIA=PIN(.05) POUT(.10)
  /NOORIGIN 
  /DEPENDENT FU12_mdq_mania_number_past12mos
  /METHOD=ENTER Age Gender
  /METHOD=ENTER EmoBelief_Implicit.Emotion
  /SAVE COOK.

**IDDL Frequency (Past 12 mos)

REGRESSION
  /DESCRIPTIVES MEAN STDDEV CORR SIG N
  /MISSING LISTWISE
  /STATISTICS COEFF OUTS R ANOVA COLLIN TOL CHANGE
  /CRITERIA=PIN(.05) POUT(.10)
  /NOORIGIN 
  /DEPENDENT FU12_iddl_depression_number_past12mos
  /METHOD=ENTER Age Gender
  /METHOD=ENTER EmoBelief_Implicit.Emotion
  /SAVE COOK.

***AIM 3 Life Functioning
    LFQ (family)

REGRESSION
  /DESCRIPTIVES MEAN STDDEV CORR SIG N
  /MISSING LISTWISE
  /STATISTICS COEFF OUTS R ANOVA COLLIN TOL CHANGE
  /CRITERIA=PIN(.05) POUT(.10)
  /NOORIGIN 
  /DEPENDENT FU12_LFQ_FamilyLeisure_TOTALSCORE
  /METHOD=ENTER Age Gender
  /METHOD=ENTER EmoBelief_Implicit.Emotion
  /SAVE COOK.

**LFQ (friends)

REGRESSION
  /DESCRIPTIVES MEAN STDDEV CORR SIG N
  /MISSING LISTWISE
  /STATISTICS COEFF OUTS R ANOVA COLLIN TOL CHANGE
  /CRITERIA=PIN(.05) POUT(.10)
  /NOORIGIN 
  /DEPENDENT FU12_LFQ_FriendsLeisure_TOTALSCORE
  /METHOD=ENTER Age Gender
  /METHOD=ENTER EmoBelief_Implicit.Emotion
  /SAVE COOK.

**LFQ (home)

REGRESSION
  /DESCRIPTIVES MEAN STDDEV CORR SIG N
  /MISSING LISTWISE
  /STATISTICS COEFF OUTS R ANOVA COLLIN TOL CHANGE
  /CRITERIA=PIN(.05) POUT(.10)
  /NOORIGIN 
  /DEPENDENT FU12_LFQ_HomeDuties_TOTALSCORE
  /METHOD=ENTER Age Gender
  /METHOD=ENTER EmoBelief_Implicit.Emotion
  /SAVE COOK.

**LFQ (work/school)

REGRESSION
  /DESCRIPTIVES MEAN STDDEV CORR SIG N
  /MISSING LISTWISE
  /STATISTICS COEFF OUTS R ANOVA COLLIN TOL CHANGE
  /CRITERIA=PIN(.05) POUT(.10)
  /NOORIGIN 
  /DEPENDENT FU12_LFQ_Work_TOTALSCORE
  /METHOD=ENTER Age Gender
  /METHOD=ENTER EmoBelief_Implicit.Emotion
  /SAVE COOK.

