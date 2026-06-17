/* ------------------------------------------------------------------ *
 * VDW Census Demographics ACS -- %get_states driver                   *
 *                                                                     *
 * This bundle exercises the %get_states macro from                    *
 * input/custom_macros.sas exactly as the main ETL does: it loads the  *
 * state FIPS list into the global macro variable &state_list, then    *
 * (as %acs_pipeline does) iterates over the list with %scan /         *
 * %sysfunc(countw(...)). It also turns the list into a data set so    *
 * the per-state iteration can be inspected as output.                 *
 * ------------------------------------------------------------------ */

%get_states;

/* %acs_pipeline reports the list and iterates with countw + %scan;
   reproduce that iteration pattern as a NOTE-style log trace */
%put NOTE: STATE_LIST = &state_list.;
%macro show_states;
    %local i n next_state;
    %let n = %sysfunc(countw(&state_list));
    %put NOTE: number of states to fetch = &n.;
    %do i = 1 %to &n.;
        %let next_state = %scan(&state_list, &i.);
    %end;
    %put NOTE: first state = %scan(&state_list,1)  last state = %scan(&state_list,&n.);
%mend show_states;
%show_states;

/* materialize the state list as a data set: one row per state to fetch */
data states_to_fetch;
    length state_fips $2;
    do i = 1 to countw("&state_list");
        state_fips = scan("&state_list", i);
        output;
    end;
    drop i;
run;

proc print data=states_to_fetch (obs=10) noobs;
    title "First 10 of the state FIPS codes the ACS pipeline iterates over";
run;

proc sql;
    select count(*) as n_states label="States in the fetch list"
    from states_to_fetch;
quit;
