/* Quiz 6 - Question A (adapted to run standalone)
   "Number of patients who had at least 1 inpatient encounter that
    started in 2003."
   Source: Derzi_Simone_EPI 5143 quiz6.sas, lines 28-71.
   Only the libname/path references were redirected to WORK; the
   author's DATA-step and PROC SORT logic is unchanged. */

*Dataset with inpatient encounters that started in 2003;
data inpt2003;
set nencounter;
where year(datepart(encstartdtm))=2003;
if encvisittypecd='INPT' then output;
run;

*Sort by encpatwid;
proc sort data=inpt2003 out=inpt2003s;
by encpatwid;
run;

proc print data=inpt2003s;
run;

*Checking encpatWID duplicates - keep one row per patient;
proc sort data=inpt2003s nodupkey;
by encpatwid;
run;

*Flattening process: one row per patient who had >=1 inpatient encounter;
data flatinpt2003;
set inpt2003s;
by encpatwid;
if first.encpatwid then count=1;
if last.encpatwid then output;
retain count;
run;

proc print data=flatinpt2003;
run;
