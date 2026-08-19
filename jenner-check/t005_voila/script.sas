/* Caller for %voila(lb,ds,oudecsv,cat1,fm1,ana1,stat1), from
   analyze_macros/TUCong V2_3_1 SAS Macros - Analyze Datasets.sas.

   %voila is the base member of the library's large "voila*" family of
   PROC TABULATE wrappers (voila111, voila112, voila1n1, ... all follow
   the same shape with more class/analysis variables). It streams a
   one-way table (one CLASS var by one analysis stat) to a CSV via
   ODS CSVALL. We define it verbatim and call it against a small inline
   mock clinic-visit dataset, with oudecsv pointing at a relative
   filename stem (the macro's own contract -- the caller supplies the
   base name, not a folder path) so the CSV lands next to the script. */

%macro voila(lb,ds,oudecsv,cat1,fm1,ana1,stat1);
ods csvall file="&oudecsv..csv";
proc tabulate data=&lb..&ds.;
class &cat1.;
var &ana1.;
table (&cat1. all),&stat1.*&ana1.;
format &cat1. &fm1..;
run;
ods csvall close;
%mend voila;

proc format;
  value $deptfmt
    'CARD'='Cardiology'
    'ORTH'='Orthopedics'
    'GEN'='General Medicine';
run;

data work.visits;
  length dept $4 wait_minutes 8;
  input dept $ wait_minutes;
  datalines;
CARD 22
CARD 35
ORTH 15
ORTH 40
GEN 10
GEN 18
GEN 25
;
run;

%voila(work, visits, visits_by_dept, dept, $deptfmt, wait_minutes, mean);
