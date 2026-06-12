Data Anreg;
input Konsumsi_pakan bobot_badan;
datalines;
87.1 4.6
93.1 5.1
89.8 4.8
91.4 4.2
89.3 5.1
86.2 4.5
98.2 5.1
89.6 5.1
90.2 6.3
87.8 4.6
;
run;

/* Analisis korelasi antara konsumsi pakan dan bobot badan */
proc corr data=anreg;
var Konsumsi_pakan bobot_badan;
run;

/* Scatter plot untuk visualisasi hubungan */
proc sgplot data=anreg;
scatter y=Konsumsi_pakan x=bobot_badan;
run;

/* Analisis regresi linear sederhana dengan uji White */
proc reg data=anreg;
model Konsumsi_pakan=bobot_badan/SPEC;
output out=resids R=Res;
run;
quit;

/* Uji normalitas residu */
Proc univariate data=resids NORMAL PLOT;
Var Res;
run;
