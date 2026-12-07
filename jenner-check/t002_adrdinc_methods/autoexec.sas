/* cap input rows for the captured run */
options obs=100;

/* stand-ins for the permanent libraries named in header.sas */
%let outlib=work;
%let datalib=work;

/* small mock inputs with the columns the script reads */
data dementia_dt_2017_2018;
	length bene_id $6 dxtypes $4;
	input bene_id $ year demdx_dt :date9. dxtypes $;
	samp=1;
	format demdx_dt date9.;
	datalines;
A00001 2017 15FEB2017 A
A00001 2017 20JUN2017 A
A00002 2017 10MAR2017 A
A00002 2018 05APR2018 p
A00003 2017 01JUL2017 p
A00003 2018 14JAN2018 A
A00004 2018 02FEB2018 A
A00004 2018 02MAR2018 A
A00005 2017 12DEC2017 A
A00006 2017 03MAY2017 p
A00006 2017 28AUG2017 p
;
run;

data ADdrugs_dts_0617;
	length bene_id $6;
	input bene_id $ year srvc_dt :date9. addrug;
	format srvc_dt date9.;
	datalines;
A00002 2017 20MAR2017 1
A00004 2018 20FEB2018 1
A00005 2018 10MAR2018 1
A00007 2017 11NOV2017 1
;
run;

data bene_demog2018;
	length bene_id $6;
	input bene_id $ death_date :date9.;
	format death_date date9.;
	datalines;
A00001 .
A00002 .
A00003 .
A00004 .
A00005 30SEP2018
A00006 .
A00007 .
;
run;
