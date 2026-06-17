options obs=100;

/* ------------------------------------------------------------------ *
 * Derived demographic variable definitions, taken verbatim from the  *
 * repository's input/vdw_variable_calculations.sas. Each %let stores  *
 * an assignment that the main ETL DATA step drops into a SET step to  *
 * turn raw ACS B/C-table estimate counts into population proportions. *
 * divide() is used (per the upstream comment) to allow divide-by-zero *
 * to resolve to missing rather than erroring.                         *
 * ------------------------------------------------------------------ */

%let EDUCATION1 = EDUCATION1 = divide(sum(B15002_003E,B15002_004E,B15002_005E,B15002_006E,B15002_020E,B15002_021E,B15002_022E,B15002_023E),B15002_001E);
%let EDUCATION8 = EDUCATION8 = divide(sum(B15002_018E,B15002_035E),B15002_001E);
%let MEDFAMINCOME = MEDFAMINCOME = B19113_001E;
%let FAMINCOME1 = FAMINCOME1 = divide(B19101_002E,B19101_001E);
%let FAMPOVERTY = FAMPOVERTY = divide(B17001_002E,B17001_001E);
%let MARRIED = MARRIED = divide(sum(B12001_004E,B12001_013E),B12001_001E);
%let BORNINUS = BORNINUS = divide(B05001_002E,B05001_001E);
%let MOVEDINLAST12MON = MOVEDINLAST12MON = 1-divide(B07001_017E,B07001_001E);
%let HH_NOCAR = HH_NOCAR = divide(B08201_002E,B08201_001E);
%let RESIDENTS_65 = RESIDENTS_65 = divide(sum(B01001_020E,B01001_021E,B01001_022E,B01001_023E,B01001_024E,B01001_025E,B01001_044E,B01001_045E,B01001_046E,B01001_047E,B01001_048E,B01001_049E),B01001_001E);
