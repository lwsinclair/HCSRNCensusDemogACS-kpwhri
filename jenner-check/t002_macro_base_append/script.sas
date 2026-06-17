/* ------------------------------------------------------------------ *
 * VDW Census Demographics ACS -- %base_append driver (append path)    *
 *                                                                     *
 * This bundle exercises the %base_append macro from                   *
 * input/custom_macros.sas on its append path                          *
 * (new_basetable=false), which the macro documents as: "Set to false  *
 * if you have a structure and just need to append data." The ETL      *
 * pipeline uses this to accumulate the cumulative base table one      *
 * state/year slice at a time.                                         *
 *                                                                     *
 * Upstream each slice is a state's tract estimates fetched from the   *
 * Census API; here small inline DATALINES slices stand in so the      *
 * PROC DATASETS APPEND accumulation in %base_append runs unmodified.  *
 * ------------------------------------------------------------------ */

/* an existing structured base table (as it would already exist at a
   site that has run the workplan before) */
data acs_demog_raw;
    length state $2 tract $6;
    input state $ tract $ B01001_001E B19013_001E;
    datalines;
53 000100 5200 84000
53 000200 4800 64000
;
run;

/* a new slice to add: state 41 (OR) */
data slice_41;
    length state $2 tract $6;
    input state $ tract $ B01001_001E B19013_001E;
    datalines;
41 000100 6100 71000
;
run;

/* a second new slice: state 06 (CA) */
data slice_06;
    length state $2 tract $6;
    input state $ tract $ B01001_001E B19013_001E;
    datalines;
06 000100 7300 91000
06 000200 6900 88000
;
run;

/* append each new slice into the existing base table structure */
%base_append(slice_41, basetable=acs_demog_raw, new_basetable=false);
%base_append(slice_06, basetable=acs_demog_raw, new_basetable=false);

title "Accumulated base table after appending two slices";
proc print data=acs_demog_raw noobs;
run;

proc freq data=acs_demog_raw;
    tables state / nocum;
run;
