/* Quiz 6 - Question D (adapted to run standalone)
   "Total number of encounters (inpatient or emergency) per patient
    in 2003, and the frequency distribution of that count."
   Source: Derzi_Simone_EPI 5143 quiz6.sas, lines 147-176.
   Only the libname/path references were redirected to WORK; the
   author's DATA-step / PROC FREQ logic is unchanged. */

*Inpatient or emergency encounters that started in 2003;
data eithertype;
set nencounter;
where year(datepart(encstartdtm))=2003;
if (encvisittypecd='EMERG' or encvisittypecd='INPT') then output;
run;

proc sort data=eithertype;
by encpatwid encvisittypecd;
run;

*Count the total number of encounters (of either type) per patient;
data final;
set eithertype (keep=encpatwid);
by encpatwid;
if first.encpatwid then count=1;
else count+1;
if last.encpatwid then output;
run;

*Frequency table of the per-patient encounter count;
ods listing;
options formchar="|----|+|---+=|-/\<>*";
proc freq data=final;
tables count;
run;
