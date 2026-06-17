/* ------------------------------------------------------------------ *
 * VDW Census Demographics ACS -- derived variable calculations        *
 *                                                                     *
 * This bundle exercises the proportion-building logic from the repo's *
 * main ETL (sas/CensusDemogACS.sas, the                               *
 * data outlocal.acs_demog_calculated SET step) using the actual       *
 * derived-variable definitions from                                   *
 * input/vdw_variable_calculations.sas.                                *
 *                                                                     *
 * Upstream, those B/C-table estimate counts arrive from the Census    *
 * Bureau API. Here a small inline DATALINES block stands in for one   *
 * fetched tract row so the calculation logic can run unmodified. The  *
 * %let definitions in autoexec.sas are copied verbatim from the repo. *
 * ------------------------------------------------------------------ */

/* one mock ACS tract record carrying the raw estimate counts that the
   derived-variable formulas reference */
data acs_demog_raw;
    input
        B15002_001E B15002_003E B15002_004E B15002_005E B15002_006E
        B15002_018E B15002_020E B15002_021E B15002_022E B15002_023E
        B15002_035E
        B19113_001E
        B19101_001E B19101_002E
        B17001_001E B17001_002E
        B12001_001E B12001_004E B12001_013E
        B05001_001E B05001_002E
        B07001_001E B07001_017E
        B08201_001E B08201_002E
        B01001_001E B01001_020E B01001_021E B01001_022E B01001_023E
        B01001_024E B01001_025E B01001_044E B01001_045E B01001_046E
        B01001_047E B01001_048E B01001_049E
    ;
    datalines;
3100 120 95 60 40 210 80 70 55 35 180 84000 1450 60 1500 180 2400 900 850 5000 4100 4800 360 1900 240 5200 90 80 70 60 50 40 95 85 75 65 55 45
;
run;

/* derived-variable calculations -- the %let bodies are dropped in
   exactly as the upstream ETL drops them into its SET step */
data acs_demog_calculated;
    set acs_demog_raw;
    &EDUCATION1.;
    &EDUCATION8.;
    &MEDFAMINCOME.;
    &FAMINCOME1.;
    &FAMPOVERTY.;
    &MARRIED.;
    &BORNINUS.;
    &MOVEDINLAST12MON.;
    &HH_NOCAR.;
    &RESIDENTS_65.;
    keep EDUCATION1 EDUCATION8 MEDFAMINCOME FAMINCOME1 FAMPOVERTY
         MARRIED BORNINUS MOVEDINLAST12MON HH_NOCAR RESIDENTS_65;
run;

proc print data=acs_demog_calculated noobs;
run;
