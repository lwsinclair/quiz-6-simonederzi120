/* Quiz 6 - Question C (adapted to run standalone)
   "Number of patients who had at least 1 inpatient OR emergency
    encounter that started in 2003."
   Source: Derzi_Simone_EPI 5143 quiz6.sas, lines 103-143.
   Only the libname/path references were redirected to WORK; the
   author's DATA-step and PROC SORT logic is unchanged. */

*Inpatient or emergency encounters that started in 2003;
data eithertype;
set nencounter;
where year(datepart(encstartdtm))=2003;
if (encvisittypecd='EMERG' or encvisittypecd='INPT') then output;
run;

proc sort data=eithertype;
by encpatwid;
run;

*Delete duplicated patient IDs - one row per patient with a visit;
proc sort data=eithertype nodupkey;
by encpatwid;
run;

proc print data=eithertype;
run;

*Flattening process confirms the same result;
proc sort data=eithertype out=anytype;
by encpatwid;
run;

data flateithertype;
set anytype;
by encpatwid;
if first.encpatwid then count=1;
if last.encpatwid then output;
retain count;
run;

proc print data=flateithertype;
run;
