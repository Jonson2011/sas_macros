/* Caller for %lierwithoutsort(lib,dbs_target,dbs1,dbs1_domfeu,dbs2,dbs2_domfeu,key),
   from merge_macros/TUCong V2_3_1 SAS Macros - Merge Datasets.sas.

   This is the pre-sorted variant of the library's French-named "lier" (link)
   family: it MERGEs two datasets BY a key and uses the dbsN_domfeu ("dominant
   sheet") flags to pick inner/outer/left/right-join semantics via IN= tests,
   without re-sorting its inputs. We define it verbatim and call it with
   dbs1_domfeu=1 / dbs2_domfeu=0, i.e. "keep everything in dbs1, matched or
   not" (a left join), against two small mock datasets that are pre-sorted
   by the join key as the macro expects. */

%macro lierwithoutsort(lib,dbs_target,dbs1,dbs1_domfeu,dbs2,dbs2_domfeu,key);
data &lib..&dbs_target.;
merge
&lib..&dbs1. (in=xlierwithoutsort)
&lib..&dbs2. (in=ylierwithoutsort);
by &key.;
%if &dbs1_domfeu.=1 and &dbs2_domfeu.=0 %then %do; if xlierwithoutsort; %end;
%if &dbs1_domfeu.=0 and &dbs2_domfeu.=1 %then %do; if ylierwithoutsort; %end;
%if &dbs1_domfeu.=1 and &dbs2_domfeu.=1 %then %do; if xlierwithoutsort and ylierwithoutsort; %end;
%if &dbs1_domfeu.=0 and &dbs2_domfeu.=0 %then %do; if xlierwithoutsort or ylierwithoutsort; %end;

run;
%mend lierwithoutsort;

data work.orders;
  length order_id 8 cust_id 8 amount 8;
  input order_id cust_id amount;
  datalines;
1 100 250
2 100 75
3 200 400
4 300 60
;
run;

data work.customers;
  length cust_id 8 cust_name $20;
  input cust_id cust_name $;
  datalines;
100 Acme
200 Globex
;
run;

proc sort data=work.orders; by cust_id; run;
proc sort data=work.customers; by cust_id; run;

%lierwithoutsort(work, orders_joined, orders, 1, customers, 0, cust_id);

proc print data=work.orders_joined noobs; run;
