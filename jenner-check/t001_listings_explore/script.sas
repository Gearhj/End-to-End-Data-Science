/* Sample rows taken from listings_clean.csv; the book's PROC IMPORT step reads the full file. */
LIBNAME MYDATA BASE "%sysfunc(pathname(work))";

DATA MYDATA.Listings;
  INFILE DATALINES DSD TRUNCOVER;
  INPUT host_id neighbourhood_group_cleansed :$20. room_type :$20. price accommodates bathrooms;
  DATALINES;
2758,Manhattan,Private room,59,3,1
2787,Brooklyn,Private room,149,4,1
2845,Manhattan,Entire home/apt,225,2,1
4177,Brooklyn,Private room,70,2,1
4632,Manhattan,Private room,150,2,1
4869,Brooklyn,Entire home/apt,89,3,1
7192,Manhattan,Entire home/apt,80,1,1
7322,Manhattan,Entire home/apt,185,2,1
7356,Brooklyn,Private room,60,2,
8967,Manhattan,Private room,79,2,1
7490,Manhattan,Private room,79,1,1
7510,Manhattan,Entire home/apt,126,4,1
7549,Manhattan,Entire home/apt,150,3,1
7702,Manhattan,Entire home/apt,135,2,1
7989,Manhattan,Private room,110,2,1
8526,Manhattan,Entire home/apt,180,3,1
9744,Brooklyn,Private room,89,2,1
11528,Manhattan,Private room,85,1,1
11975,Manhattan,Entire home/apt,175,1,1
15991,Brooklyn,Entire home/apt,140,3,1
16800,Manhattan,Private room,75,1,1
17297,Brooklyn,Private room,150,1,1
17571,Brooklyn,Entire home/apt,215,4,1
18946,Manhattan,Private room,140,3,1
20950,Brooklyn,Entire home/apt,99,3,1
17985,Manhattan,Private room,79,2,1
21207,Brooklyn,Entire home/apt,299,4,1
10496,Manhattan,Entire home/apt,120,2,1
22486,Brooklyn,Private room,130,4,3
22486,Brooklyn,Private room,80,2,3
22486,Brooklyn,Private room,120,3,3
2758,Manhattan,Private room,89,3,1
24222,Manhattan,Entire home/apt,272,7,2
25183,Brooklyn,Entire home/apt,120,5,1
25326,Brooklyn,Private room,60,2,1
26394,Manhattan,Private room,80,2,1
30193,Manhattan,Entire home/apt,150,2,1
31374,Manhattan,Private room,44,2,1
21904,Manhattan,Entire home/apt,180,3,1
32294,Manhattan,Private room,50,2,1
;
RUN;

/*Exploring data files*/

PROC CONTENTS DATA=MYDATA.Listings; RUN;

PROC FREQ DATA=MYDATA.LISTINGS;
	TABLES neighbourhood_group_cleansed;
RUN;

PROC FREQ DATA=MYDATA.LISTINGS ORDER=FREQ;
	TABLES neighbourhood_group_cleansed;
RUN;

PROC FREQ DATA=MYDATA.LISTINGS ORDER=FREQ;
	TABLES neighbourhood_group_cleansed * room_type /
	NOCOL NOROW NOPERCENT OUT=room_freq;
RUN;

PROC UNIVARIATE DATA=MYDATA.LISTINGS;
  VAR Price;
  HISTOGRAM;
RUN;

PROC MEANS DATA=MYDATA.LISTINGS;
  VAR price accommodates bathrooms;
RUN;

PROC MEANS DATA=MYDATA.LISTINGS N NMISS MIN MAX MEAN MEDIAN STDDEV;
  CLASS room_type;
  VAR price accommodates bathrooms;
  OUTPUT OUT=list_stats;
RUN;

PROC SUMMARY DATA=MYDATA.LISTINGS;
  VAR price accommodates bathrooms;
  OUTPUT OUT=list_sum;
RUN;

PROC SORT DATA=MYDATA.LISTINGS OUT=list_sort;
  BY host_id;
RUN;

DATA WORK.TEST;
  SET MYDATA.LISTINGS;
  WHERE accommodates le 4;
RUN;

DATA WORK.TEST;
  SET MYDATA.LISTINGS;
  IF accommodates le 4;
RUN;
