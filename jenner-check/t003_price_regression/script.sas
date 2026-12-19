/* Sample rows taken from listings_clean.csv (the book's TRAIN data set is a split of the full file). */
DATA TRAIN;
  INFILE DATALINES DSD TRUNCOVER;
  INPUT accommodates availability_30 bathrooms guests_included maximum_nights minimum_nights Price;
  DATALINES;
3,3,1,2,21,2,59
4,30,1,1,730,1,149
2,15,1,2,1125,1,225
2,11,1,2,730,5,70
2,30,1,2,7,3,150
3,0,1,1,730,1,89
1,0,1,1,120,10,80
2,3,1,2,16,2,185
2,4,1,1,14,2,79
1,0,1,1,14,2,79
4,5,1,3,360,26,126
3,2,1,2,1125,1,150
2,2,1,1,365,5,135
2,8,1,1,5,2,110
3,6,1,1,1125,3,180
2,18,1,1,15,4,89
1,20,1,1,730,2,85
1,4,1,1,365,100,175
3,2,1,2,90,2,140
1,23,1,1,365,30,75
1,3,1,1,168,28,150
4,15,1,2,30,2,215
3,0,1,2,180,1,140
3,2,1,3,730,3,99
2,21,1,2,120,8,79
4,16,1,1,90,3,299
2,10,1,4,120,30,120
4,26,3,2,90,2,130
2,26,3,2,180,1,80
3,15,3,2,730,2,120
3,1,1,2,21,2,89
7,4,2,5,30,4,272
5,15,1,4,365,2,120
2,16,1,1,20,1,60
2,0,1,1,7,4,80
2,0,1,2,1125,10,150
2,18,1,2,30,3,44
3,8,1,1,60,4,180
2,13,1,1,365,1,50
2,6,2,1,730,2,52
2,17,1,1,365,1,50
3,20,1,1,730,1,70
2,17,1,1,20,4,89
2,6,1,2,50,2,85
1,30,1,1,730,1,150
1,2,1,1,28,1,40
2,8,1,1,75,2,68
2,20,1,1,30,3,120
2,0,2,1,30,7,120
2,15,1,1,365,4,135
3,13,1,2,730,7,150
2,0,1,2,240,14,150
4,3,1,2,25,3,130
2,4,1,2,365,7,110
5,0,1,4,10,3,115
1,26,1,1,30,1,60
4,30,1,1,365,2,68
2,4,1,1,1125,3,80
2,5,1,2,30,4,120
2,0,1,4,365,1,80
2,13,1,1,4,2,170
2,10,1,2,60,3,225
4,4,1,2,1125,2,144
2,0,1,2,30,7,200
2,5,1,2,45,2,140
3,1,1,1,1125,3,85
2,29,2,2,178,4,145
2,30,2,2,28,4,135
1,17,1,1,15,5,100
1,9,1,1,29,2,69
;
RUN;

/* Explore the target variable */
PROC UNIVARIATE DATA=TRAIN; VAR Price; HISTOGRAM ; RUN;


/* Eliminate outliers and create log transformed price variable */
DATA Price;
	SET TRAIN;
	WHERE 30 le Price le 750;
	Price_Log = LOG(Price);
RUN;


PROC UNIVARIATE DATA=WORK.Price; 
	VAR Price; 
	HISTOGRAM; 
RUN;

PROC UNIVARIATE DATA=WORK.Price; VAR Price_Log; HISTOGRAM; RUN;


PROC MEANS DATA=Price (KEEP = _NUMERIC_) N NMISS MIN MAX MEAN MEDIAN STD; RUN;

PROC REG DATA=WORK.PRICE PLOTS=ALL;
	model Price_Log= accommodates availability_30 bathrooms 
					 guests_included maximum_nights minimum_nights/ 
		selection=forward VIF COLLIN;
RUN;
