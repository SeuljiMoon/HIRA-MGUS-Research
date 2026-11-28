options obs=100; /* cap input rows for the captured run */

/* stand-in for the study's claims-derived datasets (5 MGUS-only, 3 SMM-only, 2 MGUS->SMM patients) */
libname aa ".";

data aa.mgus_outcci_death;
  input jid mgus_index_date :yymmdd10. c90_medi_date :yymmdd10. first_c90_date :yymmdd10.
        total_mm_outcome mm_outcome death_yn death_date :yymmdd10.;
  format mgus_index_date c90_medi_date first_c90_date death_date yymmdd10.;
  datalines;
1 2010-03-05 . . 0 0 0 .
2 2011-06-10 2014-02-01 2014-02-01 1 1 0 .
3 2012-01-20 . . 0 0 1 2016-08-30
4 2013-09-09 . . 0 0 0 .
5 2014-04-14 2017-05-05 2017-05-05 1 1 1 2018-01-15
9 2010-07-01 . . 0 0 0 .
10 2011-11-11 2015-03-03 2015-03-03 1 1 0 .
;
run;

data aa.smm_outcci_death;
  input jid smm_index_date :yymmdd10. c90_medi_date :yymmdd10. first_c90_date :yymmdd10.
        total_mm_outcome mm_outcome death_yn death_date :yymmdd10.;
  format smm_index_date c90_medi_date first_c90_date death_date yymmdd10.;
  datalines;
6 2010-05-05 . . 0 0 0 .
7 2012-08-08 2015-01-01 2015-01-01 1 1 0 .
8 2013-03-03 . . 0 0 1 2017-12-12
9 2012-02-02 . . 0 0 0 .
10 2013-01-01 2015-03-03 2015-03-03 1 1 0 .
;
run;
