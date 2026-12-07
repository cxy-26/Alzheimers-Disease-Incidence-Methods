/* cap input rows for the captured run */
options obs=100;

/* stand-ins for the permanent libraries named in header.sas */
%let outlib=work;
%let benedata=work;

/* small mock inputs with the columns the script reads */
data bene_demog2018;
	length bene_id $6 dropflag $1 race_bg sex $1;
	do i=1 to 40;
		bene_id=put(i,z6.);
		dropflag=ifc(mod(i,17)=0,"Y","N");
		race_bg=put(mod(i,7),1.);
		sex=put(mod(i,2)+1,1.);
		birth_date=mdy(3,1,1925+mod(i*3,20));
		death_date=.;
		output;
	end;
	format birth_date death_date date9.;
	drop i;
run;

%macro mockstatus;
%do yr=2015 %to 2018;
data bene_status_year&yr;
	length bene_id $6 enrFFS_allyr ptD_allyr $1;
	do i=1 to 40;
		bene_id=put(i,z6.);
		age_beg=&yr-(1925+mod(i*3,20))-1+(i>0);
		enrFFS_allyr=ifc(mod(i,11)=0 and &yr=2016,"N","Y");
		enrAB_mo_yr=ifn(mod(i,13)=0 and &yr=2015,11,12);
		ptD_allyr=ifc(mod(i,7)=0 and &yr=2017,"N","Y");
		output;
	end;
	drop i;
run;
%end;
%mend;
%mockstatus;
