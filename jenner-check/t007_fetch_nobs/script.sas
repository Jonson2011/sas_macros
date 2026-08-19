/* Caller for %fetch_nobs(lib,db), from
   control_macros/TUCong V2_3_1 SAS Macros - Control Workflows.sas.

   %fetch_nobs composes three macros from three different category files
   in this library to leave the observation count of a dataset in a
   macro variable: %ov3 (explore_macros -- PROC CONTENTS, keep NOBS,
   lowcase the names) which itself calls %td (process_macros -- a plain
   DATA ... SET ... copy step), then %dd (process_macros -- another
   DATA ... SET ... copy) to grab just the first row, then CALL SYMPUT.
   All three helper macros are reproduced verbatim below alongside
   %fetch_nobs itself, and exercised against a small inline mock
   dataset, since the repo ships no caller or sample data of its own. */

%macro td(lb,ds);
data &lb..&ds.;
set &lb..&ds.;
%mend td;

%macro dd(lb,ds1,ds2);
data &lb..&ds2.;
set &lb..&ds1.;
%mend dd;

%macro ov3(lib,ds);
proc contents data=&lib..&ds. out=&ds._ov noprint; run;
%td(work,&ds._ov);
keep
NAME
TYPE
LENGTH
VARNUM
LABEL
FORMAT
FORMATL
FORMATD
INFORMAT
NOBS
; run;
%td(work,&ds._ov);name=lowcase(name);run;
%mend ov3;

%macro fetch_nobs(lib,db);
%ov3(&lib.,&db.);
%dd(work,&db._ov(obs=1),xxx);keep NOBS; run;
data work.xxx; set work.xxx;
call symput('nobs',NOBS) ;
%put &nobs.;
run;
%mend fetch_nobs;
/**you get macro nobs containing the number of observations of dataset db**/

data work.readings;
  length sensor $8 value 8;
  input sensor $ value;
  datalines;
S1 12.5
S1 13.1
S2 9.8
S2 10.2
S3 11.0
;
run;

%fetch_nobs(work, readings);

%put NOTE: readings has &nobs. observations.;
