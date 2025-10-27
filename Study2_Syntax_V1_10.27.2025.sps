* Encoding: UTF-8.
* Encoding: .

***************************************************************************************************************
FILTER FOR EXCLUDING PEOPLE FROM ANALYSES FOR ELIGIBLE PARTICIPANTS
RUN FIRST BEFORE ANY ANALYSES ARE DONE BELOW
****************************************************************************************************************

**EXCLUSION: 
    -CTL and BD groups only
    -Data marked eligible

USE ALL.
COMPUTE filter_$=(Group <= 1 & Eligible_EMB = 1).
VARIABLE LABELS filter_$ 'Group <= 1 & Eligible_EMB = 1 (FILTER)'.
VALUE LABELS filter_$ 0 'Not Selected' 1 'Selected'.
FORMATS filter_$ (f1.0).
FILTER BY filter_$.
EXECUTE.

***************************************************************************************************************
SCALE SCORING
****************************************************************************************************************

**Emotion Belief Scale (EMB) and Intelligence Belief Scale (IMB)
    Scale of 1-5
    EMB: ITEMS 1-4
    IMB: ITEMS 5-8
    
**EMB: HIGHER SCORES = MORE MALLEABLE BELIEFS (CAN CHANGE EMOTIONS)
**IMB HIGHER SCORES = MORE MALLEABLE BELIEFS (CAN CHANGE INTELLIGENCE)
    
****
EMB
1. No matter how hard they try, people can't really change the emotions that they have. (REVERSE)
2. Everyone can learn to control their emotions.
3. If they want to, people can change the emotions that they have.
4. The truth is, people have very little control over their emotions. (REVERSE)

****Reverse scoring EMB Scale Items

RECODE
  EmoBelief1 EmoBelief4
  (1=5)  (2=4)  (3=3)  (4=2)  (5=1)  INTO  EmoBelief1r EmoBelief4r.
EXECUTE .

**Reverse scoring IMB Items 

RECODE
  EmoBelief5 EmoBelief6 EmoBelief7 EmoBelief8
  (1=5)  (2=4)  (3=3)  (4=2)  (5=1)  INTO  EmoBelief5r EmoBelief6r EmoBelief7r EmoBelief8r.
EXECUTE .

**EMB scale scoring
   
COMPUTE EmoBelief_Implicit.Emotion = MEAN(EmoBelief1r,EmoBelief2,EmoBelief3,EmoBelief4r) .
EXECUTE .

**IMB scale scoring

COMPUTE EmoBelief_Implicit.Intelligence_reversed = MEAN(EmoBelief5r,EmoBelief6r,EmoBelief7r,EmoBelief8r) .
EXECUTE .


***************************************************************************************************************
INTERNAL RELIABILITY 
****************************************************************************************************************

**EMB scale internal reliability

RELIABILITY
  /VARIABLES=EmoBelief2r EmoBelief3r EmoBelief1 EmoBelief4
  /SCALE('EMB_Reliability') ALL
  /MODEL=ALPHA.
    
***IMB internal reliabilty 
    
 RELIABILITY
  /VARIABLES=EmoBelief5r EmoBelief6r EmoBelief7r EmoBelief8r
  /SCALE('IMB_Reliability') ALL
  /MODEL=ALPHA.
 
 ***Internal reliability ASRM Baseline (V1)
 
 RELIABILITY
  /VARIABLES=asrm1_V1 asrm2_V1 asrm3_V1 asrm4_V1 asrm5_V1
  /SCALE('ASRM_V1_alpha') ALL
  /MODEL=ALPHA.

**Internal Reliability ASRM 12-month Follow-Up (FU12)

 RELIABILITY
  /VARIABLES= FU12_ASRM1 FU12_ASRM2 FU12_ASRM3 FU12_ASRM4 FU12_ASRM5
  /SCALE('ASRM_FU12_alpha') ALL
  /MODEL=ALPHA.

**Internal Reliability BDI-SF Baseline (V1) 

RELIABILITY
  /VARIABLES=bdisf1_V1 bdisf2_V1 bdisf3_V1 bdisf4_V1 bdisf5_V1 bdisf6_V1 
    bdisf7_V1 bdisf8_V1 bdisf9_V1 bdisf10_V1 bdisf11_V1 bdisf12_V1 
    bdisf13_V1
  /SCALE('BDISF_V1_alpha') ALL
  /MODEL=ALPHA.  

***Internal reliability BDI-SF 1-month Follow-up (FU12)

RELIABILITY
  /VARIABLES=FU12_BDISF1  FU12_BDISF2 FU12_BDISF3 FU12_BDISF4 FU12_BDISF5 FU12_BDISF6 
    FU12_BDISF7 FU12_BDISF8 FU12_BDISF9 FU12_BDISF10 FU12_BDISF11 FU12_BDISF12  
    FU12_BDISF13
  /SCALE('BDISF_FU12_alpha') ALL
  /MODEL=ALPHA.  

************************************************
****BIVARIATE CORRELATIONS AMONG MAIN STUDY VARIABLES
    (1) Across all pp 
************************************************

CORRELATIONS
  /VARIABLES=EmoBelief_Implicit.Emotion EmoBelief_Implicit.Intelligence ASRM_TOTAL_V1 BDISF_TOTAL_V1
  /PRINT=TWOTAIL NOSIG FULL
  /STATISTICS DESCRIPTIVES
  /MISSING=LISTWISE.


***************************************************************************************************************
DESCRIPTIVES
****************************************************************************************************************

****SAMPLE SIZE (OVERALL)

FREQUENCIES VARIABLES= EmoBelief_Implicit.Emotion
  /ORDER=ANALYSIS.

****SAMPLE SIZE (BY GROUP)
    
SORT CASES  BY Group.
SPLIT FILE SEPARATE BY Group.
FREQUENCIES VARIABLES= EmoBelief_Implicit.Emotion
  /ORDER=ANALYSIS.

*****PARTICIPANT CHARACTERISTICS seperated by group (DEMOGRAPHICS, CLINICAL AND BELIEF measures ARE BELOW)
 
SORT CASES  BY Group.
SPLIT FILE SEPARATE BY Group.

DESCRIPTIVES VARIABLES=Age YrsEdu
  /STATISTICS=MEAN STDDEV MIN MAX.

FREQUENCIES VARIABLES=Gender Ethnicity Income Employment_YN 
  /STATISTICS=SKEWNESS SESKEW KURTOSIS SEKURT
  /ORDER=ANALYSIS.

DESCRIPTIVES VARIABLES=EmoBelief_Implicit.Emotion EmoBelief_Implicit.Intelligence ASRM_TOTAL_V1 BDISF_TOTAL_V1 
  /SAVE
  /STATISTICS=MEAN STDDEV RANGE MIN MAX KURTOSIS SKEWNESS.
    

***************************************************************************************************************
PRELIMINARY ANALYSES
****************************************************************************************************************

************************************************
OUTLIERS
    -SEE ABOVE SAVED AS Z-SCORES PRE-PASTED BELOW_
    -THEN NEED TO EXAMINE EACH VARIABLE INDIVIDUALLY for +/= 3 SDs
    -KEEP A LOG OF ANY WINSORIZING
    

**BDI-SF (n = 4 cases)
= 4 variables winsorized 

***
Total variable # in study 

EMB: 186 
IMB: 186
ASRM: 182  
BDISF: 176

4/ TOTAL (730) = 0.5% Winsorized  
**************************************************


***************************************************************************************************************
MAIN ANALYSES
****************************************************************************************************************

********************************
Study 2: Aim 1  
Are there group differences in EMB between BD and CTL
Are there group differences in IMB between BD and CTL?
********************************

****ANOVA (Symptoms NOT controlled): EMB

UNIANOVA EmoBelief_Implicit.Emotion BY Group
  /METHOD=SSTYPE(3)
  /INTERCEPT=INCLUDE
  /PRINT F ETASQ DESCRIPTIVE OPOWER
  /CRITERIA=ALPHA(.05)
  /DESIGN=Group.

****ANCOVA (Symptoms controlled for): EMB

UNIANOVA EmoBelief_Implicit.Emotion BY Group WITH ASRM_TOTAL_V1 BDISF_TOTAL_V1
  /METHOD=SSTYPE(3)
  /INTERCEPT=INCLUDE
  /PRINT ETASQ DESCRIPTIVE OPOWER
  /CRITERIA=ALPHA(.05)
  /DESIGN=ASRM_TOTAL_V1 BDISF_TOTAL_V1 Group.

****ANOVA (Symptoms NOT controlled for): IMB

UNIANOVA EmoBelief_Implicit.Intelligence BY Group
  /METHOD=SSTYPE(3)
  /INTERCEPT=INCLUDE
  /PRINT F ETASQ DESCRIPTIVE OPOWER
  /CRITERIA=ALPHA(.05)
  /DESIGN=Group.

********************************
Study 2: Aim 2
 Are emotion malleability beliefs concurrently associated with greater depression and mania symptom severity in the BD group at baseline?
********************************

****Select BD group only    

COMPUTE filter_$=(Group = 1 & Eligible_EMB = 1).
VARIABLE LABELS filter_$ 'Group = 1 & Eligible_EMB = 1 (FILTER)'.
VALUE LABELS filter_$ 0 'Not Selected' 1 'Selected'.
FORMATS filter_$ (f1.0).
FILTER BY filter_$.
EXECUTE.


****ASRM: EMB
    
REGRESSION
  /DESCRIPTIVES MEAN STDDEV CORR SIG N
  /MISSING LISTWISE
  /STATISTICS COEFF OUTS CI(95) R ANOVA COLLIN TOL CHANGE CI
  /CRITERIA=PIN(.05) POUT(.10)
  /NOORIGIN 
  /DEPENDENT ASRM_TOTAL_V1
  /METHOD=ENTER Age Gender
  /METHOD=ENTER EmoBelief_Implicit.Emotion
  /SAVE COOK.


***BDI-SF: EMB

REGRESSION
  /DESCRIPTIVES MEAN STDDEV CORR SIG N
  /MISSING LISTWISE
  /STATISTICS COEFF OUTS CI(95) R ANOVA COLLIN TOL CHANGE CI
  /CRITERIA=PIN(.05) POUT(.10)
  /NOORIGIN 
  /DEPENDENT BDISF_TOTAL_V1
  /METHOD=ENTER Age Gender
  /METHOD=ENTER EmoBelief_Implicit.Emotion
  /SAVE COOK.


