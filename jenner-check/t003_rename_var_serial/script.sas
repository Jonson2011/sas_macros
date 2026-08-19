/* Caller for %rename_var_serial(lib,ds,VarSerial_stem,varlist), from
   process_macros/TUCong V2_3_1 - SAS Macros - Process Datasets.sas.

   The macro walks a colon-terminated name list character by character
   (%do i=1 %to %sysfunc(length(&varlist))) and, at each ":", emits a
   RENAME statement mapping &VarSerial_stem.&j. -> the name it just
   scanned. The file's own commented-out usage example (right below the
   macro) drives serial columns col1..col5 to
   N_2007:MIN_2007:MAX_2007:MEAN_2007:STD_2007: -- we reuse that exact
   pattern here against a small inline mock summary-stats dataset. */

%macro rename_var_serial(lib,ds,VarSerial_stem,varlist);
data &lib..&ds.; set &lib..&ds.;
%let L=%sysfunc(length(&varlist.)) ;
%let a=1;
%let j=1;
%do i=1 %to &L.;
%let C=%sysfunc(substrn(&varlist.,&i.,1));
	%if "&C." eq ":" %then %do;
		%let b=%eval(&i.-&a.);
		%let NameOfJ=%sysfunc(substrn(&varlist.,&a.,&b.));
		rename &VarSerial_stem.&j. = &NameOfJ. ;
		%let a=%eval(&i.+1);
		%let j=%eval(&j.+1);
	%end;
%end;
;
run;
%mend rename_var_serial;

data work.stats2007;
  length col1 8 col2 8 col3 8 col4 8 col5 8;
  input col1 col2 col3 col4 col5;
  datalines;
12 3.1 9.8 6.2 1.4
20 1.0 15.5 7.8 2.9
;
run;

%rename_var_serial(work, stats2007, col, N_2007:MIN_2007:MAX_2007:MEAN_2007:STD_2007:)

proc print data=work.stats2007 noobs; run;
