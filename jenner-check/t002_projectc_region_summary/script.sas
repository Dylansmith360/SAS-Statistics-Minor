data EconfreeipRegion;
length Region $ 35;
input Region $ Penetration Wealth Population Freedomrank;
infile datalines delimiter=',';
datalines;
Asia-Pacific,0.4517429,42020.7,3875,5
Europe,0.7528293,25061.9,810,2
Middle-East/North-Africa,0.6158462,6069.6,309,3
North-America,0.7403333,21151.1	,474,1
South-and-Central-America/Carribean,0.4912308,483,7146.1,4
Sub-Saharan-Africa,0.1669767,3303.0,885,6
;
run;

/*Scatterplots of variables per region*/

proc sgplot data=econfreeipregion;
	vbar region /response=population 
	fillattrs=(color=red)
	          transparency=.5
	          barwidth=.6;
run;


proc sgplot data=econfreeipregion;
	vbar freedomRank /response= wealth
	fillattrs=(color=green)
	          transparency=.5
	          barwidth=.6;
run;

proc sgplot data=econfreeipregion;
	vbar Region /response= wealth
	fillattrs=(color=green)
	          transparency=.5
	          barwidth=.6;
run;

proc sgplot data=econfreeipregion;
	vbar region /response=Penetration
	fillattrs=(color=purple)
	          transparency=.5
	          barwidth=.6;
run;

proc sgplot data= econfreeipregion;
	vbar region / response= FreedomRank;
run;

proc sort data=econfreeipregion;
by freedomrank;
run;


proc sgplot data=econfreeipregion;
scatter x=FreedomRank  y=Penetration /markerattrs=(symbol=square);
reg x=FreedomRank  y=Penetration;
run;


proc sgplot data=econfreeipregion;
scatter x=wealth  y=Penetration /markerattrs=(symbol=square);
reg x=wealth y=Penetration;
run;


proc sgplot data=econfreeipregion;
scatter x=freedomrank  y=wealth /markerattrs=(symbol=square);
reg x=freedomrank y=wealth;
run;

