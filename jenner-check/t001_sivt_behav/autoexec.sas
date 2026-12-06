options obs=100; /* cap input rows for the captured run */

/* sample stand-in for the study's SIVT_CDR_BNT_imp.xlsx (patient data is not public) */
libname sivt ".";
data sivt.struct;
  length DxPrim $10;
  do i = 1 to 40;
    PIDN = 1000 + i;
    g = mod(i, 4);
    if g = 0 then DxPrim = 'NORMAL';
    else if g = 1 then DxPrim = 'BVFTD';
    else if g = 2 then DxPrim = 'SVPPA';
    else DxPrim = 'NFVPPA';
    Gender = 1 + mod(i * 7, 2);
    AgeAtDC_2 = 55 + mod(i * 13, 21);
    Educ = 12 + mod(i * 5, 9);
    if g = 0 then do; MMSETot = 28 + mod(i, 3); SIVT_Total = 40 + mod(i * 3, 9); BNT_corr_2 = 14 + mod(i, 2); cdr_plus_cc_ftld = mod(i, 2) * 0.5; end;
    else do; MMSETot = 18 + mod(i * 3, 9); SIVT_Total = 20 + mod(i * 7, 15); BNT_corr_2 = 6 + mod(i * 5, 8); cdr_plus_cc_ftld = 1 + mod(i, 4) * 0.5; end;
    cdr_plus_cc_ftld_sob = cdr_plus_cc_ftld * 2 + mod(i, 3) * 0.5;
    CDRTot = mod(i, 3) * 0.5 + (g > 0) * 0.5;
    BoxScore = CDRTot * 3 + mod(i, 4) * 0.5;
    output;
  end;
  drop i g;
run;
