/* ------------------------------------------------------------------ *
 * VDW Census Demographics ACS -- variable-group catalog               *
 *                                                                     *
 * This bundle exercises the demographic variable-group catalog and    *
 * the macro-variable list builders from input/custom_macros.sas        *
 * verbatim. The ETL reads a pipe-delimited catalog of ACS B/C tables  *
 * into _variable_list (via INFILE DATALINES DLM="|" DSD), then         *
 * collapses the table codes and descriptions into two comma-separated *
 * macro variables (&variable_group_list and &group_description_list)   *
 * that %acs_pipeline iterates over to fetch one table group at a time. *
 * ------------------------------------------------------------------ */

* Demographic variables to define what we pull as we pull it;
data _variable_list;
    length variable_group $10 group_description $120;
    infile datalines dlm="|" dsd;
    input variable_group group_description;
    datalines;
B01001|"SEX BY EDUCATIONAL ATTAINMENT FOR THE POPULATION 25 YEARS AND OVER"
B05001|"NATIVITY AND CITIZENSHIP STATUS IN THE UNITED STATES"
B07001|"GEOGRAPHICAL MOBILITY IN THE PAST YEAR BY AGE FOR CURRENT RESIDENCE IN THE UNITED STATES"
B08201|"HOUSEHOLD SIZE BY VEHICLES AVAILABLE"
B12001|"SEX BY MARITAL STATUS FOR THE POPULATION 15 YEARS AND OVER"
B15002|"SEX BY EDUCATIONAL ATTAINMENT FOR THE POPULATION 25 YEARS AND OVER"
B16007|"AGE BY LANGUAGE SPOKEN AT HOME FOR THE POPULATION 5 YEARS AND OVER"
B17001|"POVERTY STATUS IN THE PAST 12 MONTHS BY SEX BY AGE"
B19013|"MEDIAN HOUSEHOLD INCOME IN THE PAST 12 MONTHS (IN 2018 INFLATION-ADJUSTED DOLLARS)"
C27006|"MEDICARE COVERAGE BY SEX BY AGE"
C27007|"MEDICAID/MEANS-TESTED PUBLIC COVERAGE BY SEX BY AGE"
    ;
run;

* macro variables to iterate over variable groups;
proc sql noprint;
    select variable_group
    into :variable_group_list separated by ","
    from _variable_list
    ;
    select group_description
    into :group_description_list separated by ","
    from _variable_list
    ;
quit;

%put NOTE: variable_group_list = &variable_group_list.;

data _null_;
    n = countw("&variable_group_list", ",");
    put "NOTE: number of table groups to fetch = " n;
run;

title "ACS table-group catalog the pipeline iterates over";
proc print data=_variable_list noobs;
run;
