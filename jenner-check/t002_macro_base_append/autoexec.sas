options obs=100;

/* ------------------------------------------------------------------ *
 * %base_append, copied verbatim from input/custom_macros.sas.         *
 * The ETL pipeline calls this once per state/year iteration to build  *
 * up the cumulative acs_demog_raw base table: the first call creates  *
 * an empty shell that matches the structure of the incoming data      *
 * (PROC SQL CREATE TABLE ... LIKE), and every call appends the new    *
 * slice (PROC DATASETS APPEND).                                       *
 * ------------------------------------------------------------------ */

%macro base_append( inds                    /*The dataset we will append to the dataset. */
                    ,basetable=basetable    /*Just the name of the base table to house the raw counts. It could be named anything */
                    ,new_basetable=true     /*Set to false if you have a structure and just need to append data. */
                    );
    %if &new_basetable. = true %then %do;
    %put INFO: creating a new base table: &basetable..;
    proc sql;
    create table &basetable. like &inds.;
    quit;
    %end;
    %else %do;
    %put INFO: not creating a new base table.;
    %end;
    %put INFO: Appending to &basetable..;
    proc datasets library=work nolist;
        append base=&basetable. data=&inds.;
    run;
%mend base_append;
