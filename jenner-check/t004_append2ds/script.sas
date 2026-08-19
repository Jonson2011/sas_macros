/* Caller for %Append2DS(lb,ds1,ds2,ds_target), from
   process_macros/TUCong V2_3_1 - SAS Macros - Process Datasets.sas.

   %Append2DS stacks two datasets from the same library with a plain
   DATA step SET ds1 ds2. We define it verbatim and call it against two
   small inline mock monthly-sales datasets that share the same columns,
   since the repo ships no caller or sample data of its own. */

%macro Append2DS(lb,ds1,ds2,ds_target);
data &lb..&ds_target.;
set &lb..&ds1.
	&lb..&ds2.;
	run;
%mend Append2DS;

data work.sales_jan;
  length region $10 amount 8;
  input region $ amount;
  datalines;
North 1200
South 900
;
run;

data work.sales_feb;
  length region $10 amount 8;
  input region $ amount;
  datalines;
North 1100
East 700
;
run;

%Append2DS(work, sales_jan, sales_feb, sales_h1);

proc print data=work.sales_h1 noobs; run;
