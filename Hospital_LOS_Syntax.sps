* Encoding: UTF-8.

DATASET ACTIVATE DataSet2.
CROSSTABS
  /TABLES=dialysisrenalendstage gender pneum BY facid_num
  /FORMAT=AVALUE TABLES
  /STATISTICS=CHISQ PHI 
  /CELLS=COUNT COLUMN 
  /COUNT ROUND CELL.

CORRELATIONS
  /VARIABLES=lengthofstay hematocrit neutrophils glucose bloodureanitro creatinine pulse bmi 
    respiration secondarydiagnosisnonicd9
  /PRINT=TWOTAIL NOSIG FULL
  /MISSING=PAIRWISE.
NONPAR CORR
  /VARIABLES=lengthofstay hematocrit neutrophils glucose bloodureanitro creatinine pulse bmi 
    respiration secondarydiagnosisnonicd9
  /PRINT=SPEARMAN TWOTAIL NOSIG FULL
  /MISSING=PAIRWISE.

REGRESSION
  /MISSING LISTWISE
  /STATISTICS COEFF OUTS CI(95) R ANOVA COLLIN TOL
  /CRITERIA=PIN(.05) POUT(.10) TOLERANCE(.0001)
  /NOORIGIN 
  /DEPENDENT lengthofstay
  /METHOD=ENTER rcount dialysisrenalendstage asthma irondef pneum substancedependence 
    psychologicaldisordermajor respiration pulse creatinine glucose sodium neutrophils hematocrit 
    depress gender_num facid_num.
