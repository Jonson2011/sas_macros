/* Caller for %expcsv(lib,ds,outfolder), from
   export_macros/TUCong V2_3_1 SAS Macros - Export Datasets.sas.

   %expcsv wraps PROC EXPORT to write "&outfolder.\&ds..csv" (a Windows
   backslash join, as this whole library assumes a Windows SAS session).
   We define it verbatim except for that one path join, which we swap to
   a forward-slash relative "&outfolder./&ds..csv" so it runs the same
   PROC EXPORT logic on a non-Windows host -- everything else, including
   the dbms=csv replace options, is untouched. Exercised against a small
   inline mock product-catalog dataset. */

%macro expcsv(lib,ds,outfolder);
proc export data=&lib..&ds.
	outfile="&outfolder./&ds..csv"
	dbms=csv
	replace;
run;
%mend expcsv;

data work.products;
  length sku $8 name $20 price 8;
  input sku $ name $ price;
  datalines;
SKU001 Widget 9.99
SKU002 Gadget 19.5
SKU003 Gizmo 4.25
;
run;

%expcsv(work, products, .);
