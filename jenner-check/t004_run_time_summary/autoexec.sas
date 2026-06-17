options obs=100;

/* ------------------------------------------------------------------ *
 * Setup macro variables that the main ETL (sas/CensusDemogACS.sas)    *
 * establishes in its SETUP and WRAPPING-UP sections, so the run_time  *
 * summary DATA step can run in isolation.                             *
 *                                                                     *
 * Upstream &st and &et come from call symput("st", datetime()) at the *
 * start and call symput("et", datetime()) at the end of the run; the  *
 * other values are workplan metadata set in the edit section. We fix  *
 * &st and &et to two known datetimes so the elapsed-time arithmetic   *
 * is deterministic.                                                   *
 * ------------------------------------------------------------------ */

%let content_area = CENSUS;
%let era          = 202405;
%let wp_v         = 2;
%let version      = 5;
%let _SiteAbbr    = DEMO;

/* fixed start/end datetimes (SAS datetime values, seconds since
   1960-01-01): a run that took 1 hour 23 minutes 45 seconds */
%let st         = 2069900000;
%let et         = 2069905025;
%let start_time = 01JAN2026:09:00:00;
%let end_time   = 01JAN2026:10:23:45.000;
