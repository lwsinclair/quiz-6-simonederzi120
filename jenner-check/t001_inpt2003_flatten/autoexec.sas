options obs=100;

/* The original quiz read an external clinical encounter table:
     libname quiz6 "C:/SAS/EPI 5143";
     set quiz6.nencounter;
   That table is not in the repo, so this autoexec builds a small mock
   "nencounter" with the same columns the quiz uses
   (encpatwid, encwid, encstartdtm datetime, encvisittypecd) so the
   author's DATA-step / PROC SORT logic runs unchanged. */
data nencounter;
  infile datalines dlm=',';
  length encvisittypecd $8;
  input encpatwid encwid encstartdtm :datetime20. encvisittypecd $;
  format encstartdtm datetime20.;
datalines;
1001,50001,01JAN2003:08:30:00,INPT
1001,50002,15MAR2003:09:00:00,EMERG
1001,50003,18MAR2003:09:00:00,INPT
1002,50004,20JUN2003:14:00:00,INPT
1003,50005,02FEB2002:10:00:00,INPT
1003,50006,11JUL2003:11:00:00,EMERG
1004,50007,05DEC2003:16:00:00,OUTPT
1005,50008,09SEP2003:12:00:00,EMERG
1005,50009,09SEP2003:13:00:00,EMERG
1006,50010,21APR2003:07:45:00,INPT
1006,50011,22APR2003:08:15:00,INPT
1006,50012,30NOV2003:19:00:00,EMERG
1007,50013,14AUG2002:10:00:00,EMERG
1008,50014,03MAY2003:06:00:00,INPT
1009,50015,17OCT2003:23:30:00,EMERG
1010,50016,28FEB2003:11:11:00,OUTPT
1010,50017,01JUL2003:12:00:00,INPT
1011,50018,25DEC2003:00:30:00,EMERG
1012,50019,10JAN2004:09:00:00,INPT
1013,50020,19SEP2003:15:45:00,INPT
1013,50021,20SEP2003:16:00:00,EMERG
1014,50022,07JUN2003:13:20:00,EMERG
1015,50023,11NOV2003:08:00:00,OUTPT
1002,50024,21JUN2003:10:00:00,EMERG
;
run;
