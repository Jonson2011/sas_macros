/* Caller for %overview(lib,ds), from explore_macros/TUCong V2_3_1 SAS Macros - Explore Dataset.sas
   %overview is a one-line PROC CONTENTS wrapper used throughout this library
   (identical to %ov) to print a dataset's variable/attribute listing. We
   define it verbatim below and exercise it against a small mock roster
   dataset built inline, since the macro takes a libname.dataset pair and
   the repo ships no callers or sample data of its own. */

%macro overview(lib,ds);
proc contents data=&lib..&ds.;
run;
%mend overview;

data work.roster;
  length emp_id 8 last_name $20 first_name $20 dept $10 hire_date 8 salary 8;
  format hire_date date9.;
  input emp_id last_name $ first_name $ dept $ hire_date :date9. salary;
  datalines;
1001 Nguyen Anh SALES 01JAN2019 52000
1002 Tremblay Marie OPS 15MAR2020 61000
1003 Dupont Jean IT 22JUL2018 73500
1004 Larsen Erik SALES 03NOV2021 48500
1005 Costa Ines FIN 09FEB2017 82000
1006 Muller Hans OPS 30SEP2022 55000
1007 Ivanova Olga IT 12DEC2020 69900
1008 Rossi Marco FIN 05MAY2019 77250
;
run;

%overview(work, roster);
