/* ------------------------------------------------------------------ *
 * VDW Census Demographics ACS -- run_time summary                     *
 *                                                                     *
 * This bundle exercises the run_time DATA step from the WRAPPING UP    *
 * section of sas/CensusDemogACS.sas verbatim. The ETL records how long *
 * a site's run took by differencing two datetime() captures           *
 * (&et - &st) and splitting the elapsed seconds into hours/minutes/    *
 * seconds, alongside the workplan metadata that travels with the QA    *
 * return package.                                                      *
 *                                                                     *
 * &st and &et are fixed in autoexec to a known 1h23m45s interval so    *
 * the arithmetic is deterministic.                                    *
 * ------------------------------------------------------------------ */

data run_time;
    length SITE $4;
    SITE="&_SiteAbbr.";
    real_time=&et-&st;
    hours=int(real_time/3600);
    minutes=int((real_time-(hours*3600))/60);
    seconds=real_time-(hours*3600)-(minutes*60);
    program_start_time="&start_time.";
    program_end_time="&end_time.";
    content_area="&content_area.";
    era=&era.;
    work_plan_version="&wp_v.";
    vdw_version="&version.";
run;

data _null_;
    set run_time;
    put "*********************************";
    put "Program start time=&start_time";
    put "Program end time  =&end_time";
    put "real time=" real_time " seconds";
    put hours= minutes= seconds=;
    put "*********************************";
run;

proc print data=run_time noobs;
run;
