TITLE'other statistics: https://stats.oarc.ucla.edu/sas/dae/robust-regression/';
proc reg data = sivt.struct;
  model SIVT_total = AgeAtDC_2 Gender ;
  output out = t student=res cookd = cookd h = lev;
run;
quit;

data t; set t;
  resid_sq = res*res;
run;

proc sgplot data = t;
  scatter y = lev x = resid_sq / datalabel = PIDN;
run;
quit;

proc print data = t;
  where cookd > 4/177;
  var PIDN SIVT_total AgeAtDC_2 Gender cookd;
run;
*If any, there may be one outlier but not necessary to delete;

