options obs=100;

/* ------------------------------------------------------------------ *
 * %get_states, copied verbatim from input/custom_macros.sas.          *
 * The ETL pipeline calls this at the top of %acs_pipeline to load the *
 * list of state FIPS codes into the global macro variable             *
 * &state_list, which the pipeline then iterates over (one Census API  *
 * fetch per state). The comment block documents the FIPS-to-state     *
 * mapping; the macro itself just assigns the 51-element code list.    *
 * ------------------------------------------------------------------ */

%macro get_states();
    %global state_list statename_list;
    %let state_list = 01 02 04 05 06 08 09 10 11 12 13 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 44 45 46 47 48 49 50 51 53 54 55 56;
%mend get_states;
