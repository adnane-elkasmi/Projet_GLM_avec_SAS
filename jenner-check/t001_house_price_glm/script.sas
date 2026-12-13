/************************************************/
/* Programme : Projet MLG						*/
/* Auteur    : Adnane EL KASMI                  */
/* Date      : 12/12/2020                       */
/************************************************/

/*----------------------------------------------*/
/* 1/ Import de la base de données */
/*----------------------------------------------*/

/* house_data.csv */ /* La nommer house_data  */

DATA house_data;
	INFILE DATALINES DSD TRUNCOVER;
	INPUT id :$12. date :$20. price bedrooms bathrooms sqft_living sqft_lot floors waterfront view condition grade sqft_above sqft_basement yr_built yr_renovated zipcode :$5. lat long sqft_living15 sqft_lot15;
DATALINES;
6054650070,20141007T000000,400000,3,1.75,1370,9680,1,0,0,4,7,1370,0,1977,0,98074,47.6127,-122.045,1370,10208
9297300055,20150124T000000,650000,4,3,2950,5000,2,0,3,3,9,1980,970,1979,0,98126,47.5714,-122.375,2140,4000
9435300030,20140528T000000,550000,4,1,1660,34848,1,0,0,1,5,930,730,1933,0,98052,47.6621,-122.132,2160,11467
9215400105,20150428T000000,450000,3,1.75,1250,5963,1,0,0,4,7,1250,0,1953,0,98115,47.6796,-122.301,970,5100
1516000055,20141210T000000,650000,3,2.25,2150,21235,1,0,3,4,8,1590,560,1959,0,98166,47.4336,-122.339,2570,18900
1189001180,20140603T000000,425000,3,2.25,1660,6000,1,0,0,3,7,1110,550,1979,0,98122,47.6113,-122.297,1440,4080
1049000060,20150105T000000,325000,3,2,1260,5612,1,0,0,4,7,1260,0,1972,0,98034,47.7362,-122.179,1640,4745
1328310370,20150402T000000,375000,3,2.5,2340,10005,1,0,0,4,8,1460,880,1978,0,98058,47.4431,-122.133,2250,8162
6071600370,20150227T000000,500000,4,2.25,2030,8517,1,0,0,4,8,1380,650,1961,0,98006,47.5495,-122.174,2230,8824
7920100045,20140516T000000,350000,1,1,700,5100,1,0,0,3,7,700,0,1942,0,98115,47.679,-122.3,1010,5100
6388930390,20141120T000000,650000,5,3.5,3960,25245,2,0,0,3,9,2500,1460,1996,0,98056,47.525,-122.172,2640,13675
7234600798,20150210T000000,425000,3,2.5,1120,1100,2,0,0,3,8,820,300,2008,0,98122,47.6106,-122.31,1590,1795
9158100075,20150107T000000,330000,2,1,1350,8220,1,0,0,3,7,1060,290,1949,0,98177,47.7224,-122.358,1540,8280
3663500060,20140625T000000,400000,3,2.5,2180,7508,1,0,0,4,7,1420,760,1962,0,98133,47.7606,-122.336,1900,7818
7465900060,20150205T000000,425000,3,1,1010,5864,1,0,0,3,7,1010,0,1915,0,98116,47.5733,-122.381,1290,5000
1922059282,20140918T000000,325000,3,2.25,2220,16020,1,0,0,4,8,1780,440,1966,0,98030,47.3758,-122.217,2080,9583
2424000060,20140616T000000,500000,4,2.75,2280,15347,1,0,0,5,7,2280,0,1960,0,98059,47.5218,-122.164,2280,15347
3677400445,20140902T000000,475000,3,1.5,2480,5280,1.5,0,0,5,7,1620,860,1947,0,98108,47.5575,-122.303,2090,4800
3021059276,20150314T000000,250000,4,2,2010,7312,1,0,0,4,7,2010,0,1976,0,98002,47.2785,-122.213,2010,7650
3325069129,20141216T000000,525000,3,2.25,2100,40510,2,0,0,3,10,1320,780,1979,0,98074,47.6154,-122.047,2380,33450
1400300055,20150428T000000,425000,2,1,770,5040,1,0,0,3,5,770,0,1930,0,98144,47.5964,-122.299,1330,2580
9189700045,20150127T000000,450000,3,2,2290,16258,1,0,0,5,8,2290,0,1960,0,98058,47.4672,-122.165,1660,10530
5634500392,20150410T000000,330000,3,3,2420,13959,1,0,0,4,8,1740,680,1988,0,98028,47.7486,-122.23,2570,13300
2200500350,20140812T000000,500000,2,1,1640,14100,1,0,0,4,7,1140,500,1954,0,98006,47.5712,-122.143,1520,13527
9297300045,20140709T000000,550000,3,2,1970,4166,2,0,3,5,8,1270,700,1929,0,98126,47.5717,-122.375,2390,4166
7280300196,20150403T000000,550000,4,2.75,1800,7750,1,0,0,4,8,1400,400,1965,0,98177,47.7776,-122.384,1800,8275
6414100671,20140909T000000,425000,3,1.75,2500,6840,1,0,0,3,8,1300,1200,1957,0,98125,47.7222,-122.32,1580,8691
6607000126,20140604T000000,375000,4,1.75,2200,7475,1,0,0,5,7,1100,1100,1955,0,98118,47.543,-122.28,1600,5766
5416510830,20140806T000000,300000,4,2.5,1910,4862,2,0,0,3,7,1910,0,2005,0,98038,47.3607,-122.034,2010,5091
9423400140,20140609T000000,450000,3,1.75,1640,13500,1,0,0,3,7,1110,530,1940,0,98125,47.7164,-122.304,1770,12600
4047200695,20140618T000000,330000,3,2.5,1600,26977,2,0,0,3,8,1600,0,2005,0,98019,47.7736,-121.901,1790,27743
3649100320,20150430T000000,330000,2,1,1220,10000,1,0,0,5,7,1220,0,1950,0,98028,47.7405,-122.241,2000,9600
9385200055,20140912T000000,650000,3,3.25,1510,2000,2,0,0,3,9,1330,180,2001,0,98116,47.5815,-122.402,1510,1352
7821200390,20140806T000000,450000,3,2,1290,1213,3,0,0,3,8,1290,0,2001,0,98103,47.6609,-122.344,1290,3235
7942600310,20140717T000000,375000,2,1,940,5120,1,0,0,3,7,940,0,1909,0,98122,47.6073,-122.308,1300,5120
8564950390,20140919T000000,525000,4,2.5,2450,5280,2,0,0,3,8,2450,0,2003,0,98011,47.7734,-122.224,2300,4674
0822079033,20150422T000000,350000,3,1.5,1250,219978,1,0,0,4,6,1250,0,1980,0,98038,47.4056,-121.955,1930,210394
1774000200,20141202T000000,400000,3,1.75,1920,9102,1,0,0,3,7,1920,0,1968,0,98072,47.7487,-122.082,1920,9760
7905370390,20141009T000000,475000,5,2.5,2340,7200,1,0,0,3,7,1300,1040,1975,0,98034,47.7206,-122.211,1930,7221
7282300125,20141112T000000,330000,3,1,980,7000,1,0,0,3,6,980,0,1953,0,98133,47.7617,-122.357,1220,7000
2621760350,20141015T000000,325000,4,2.5,1850,7324,2,0,0,3,8,1850,0,1997,0,98042,47.3701,-122.107,2100,7329
9169600135,20141027T000000,525000,3,1.5,1350,6000,1,0,2,3,7,900,450,1950,0,98136,47.5275,-122.391,1730,6012
7852170140,20150510T000000,650000,4,2.5,3180,5438,2,0,0,3,9,3180,0,2003,0,98065,47.5416,-121.864,3030,5335
7518503335,20140519T000000,475000,2,1,1490,3825,1,0,0,3,7,860,630,1929,0,98117,47.6799,-122.381,1460,3825
4402700070,20150311T000000,300000,2,1,1100,7680,1,0,0,4,7,1100,0,1950,0,98133,47.7439,-122.339,1460,7680
7202331420,20140620T000000,650000,4,2.5,3040,6587,2,0,0,3,7,3040,0,2003,0,98053,47.683,-122.039,2740,6587
7800800160,20141121T000000,375000,3,2.25,2120,18500,2,0,0,4,8,2120,0,1983,0,98031,47.3914,-122.169,2120,14479
0222069082,20141217T000000,300000,2,1,1220,75794,1,0,0,4,7,1220,0,1963,0,98038,47.4219,-122.007,2010,98010
0192460060,20140715T000000,330000,3,1.75,1510,15744,1,0,0,3,7,1510,0,1985,0,98045,47.476,-121.755,1470,15744
2826049234,20150114T000000,425000,3,2.25,1820,8814,1,0,0,3,7,1280,540,1967,0,98125,47.7162,-122.309,1810,7515
6600700030,20150506T000000,525000,3,2.25,1490,9414,2,0,0,3,7,1490,0,1981,0,98052,47.6844,-122.113,1290,10125
6411600069,20140521T000000,325000,3,1,990,6750,1,0,0,4,6,990,0,1947,0,98133,47.7125,-122.331,1440,6860
3226200105,20140523T000000,325000,3,1,1920,6862,1,0,2,3,7,1120,800,1952,0,98118,47.5193,-122.274,2000,6900
1062100116,20150121T000000,475000,3,2.5,1640,5097,2,0,0,3,7,1640,0,1969,0,98155,47.7522,-122.278,1880,6000
5102400105,20141013T000000,400000,4,1,1420,4875,1.5,0,0,3,7,1420,0,1930,0,98115,47.6942,-122.321,1110,5413
7203600550,20140804T000000,325000,2,1,1060,5703,1,0,2,4,6,1060,0,1946,0,98198,47.3444,-122.327,2240,4416
4022907770,20141014T000000,550000,4,1.75,2480,14782,1,0,3,3,8,1460,1020,1958,0,98155,47.7646,-122.271,2910,10800
3832200070,20141222T000000,250000,4,1.75,1710,7140,1,0,0,5,7,1010,700,1968,0,98032,47.3745,-122.275,1770,8960
2171400197,20140918T000000,350000,5,3,2520,5500,1,0,0,3,8,1550,970,2004,0,98178,47.4938,-122.255,1700,8000
4021100045,20140715T000000,550000,3,2,2380,17950,2,0,0,4,8,2110,270,1934,0,98155,47.7591,-122.28,2030,23900
6379500159,20140911T000000,400000,3,2.25,1190,1149,2,0,0,3,8,1050,140,2008,0,98116,47.5818,-122.387,1210,1316
1623300160,20140506T000000,450000,2,2,1100,3000,1.5,0,0,3,7,1100,0,1912,2005,98117,47.6797,-122.362,1390,4000
3191000240,20140612T000000,400000,3,1.75,1590,8219,1.5,0,0,5,6,970,620,1938,0,98034,47.7146,-122.217,2030,7504
2688100071,20150415T000000,500000,2,1,1280,5400,1,0,0,3,7,1280,0,1964,0,98117,47.6949,-122.371,1540,5670
3904980030,20150414T000000,500000,3,2.25,1690,4964,2,0,0,3,8,1690,0,1989,0,98029,47.5756,-122.01,1800,5036
1922059135,20150513T000000,250000,2,2,1130,5500,1,0,0,4,6,1130,0,1941,0,98030,47.3839,-122.225,1320,6600
8856890200,20140626T000000,350000,3,2.25,1780,16290,2,0,0,4,8,1780,0,1987,0,98058,47.4622,-122.127,1780,8810
4164100160,20140716T000000,450000,4,1.75,2390,23899,1,0,0,3,7,1750,640,1949,0,98028,47.7557,-122.237,1840,33900
2460700260,20150218T000000,300000,3,2,1480,6698,1,0,0,4,7,1080,400,1979,0,98058,47.4614,-122.168,1850,7348
1596600024,20141016T000000,550000,5,2.75,2160,5720,1,0,0,5,7,1500,660,1950,0,98144,47.5728,-122.304,2160,4996
7524000030,20140630T000000,250000,3,2,1440,9220,1,0,0,3,7,1440,0,1965,0,98198,47.3702,-122.317,1390,7830
3395070640,20140902T000000,300000,3,2.5,1320,2614,2,0,0,3,7,1320,0,2005,0,98118,47.5355,-122.283,1320,2533
1324079046,20150120T000000,350000,3,2.25,1580,47916,1,0,0,3,7,1580,0,1979,0,98024,47.5583,-121.852,1980,75358
7214820030,20141212T000000,475000,3,1.75,2020,8970,1,0,0,4,7,1180,840,1981,0,98072,47.7571,-122.145,2140,8008
6414100560,20140618T000000,475000,3,1.75,1700,8432,1,0,0,3,8,1230,470,1977,0,98125,47.7221,-122.317,1800,7842
8562500200,20140605T000000,375000,3,1.75,960,8106,1,0,0,3,7,960,0,1962,0,98052,47.6737,-122.156,1650,8035
1607100139,20140725T000000,250000,3,1,1190,6250,1,0,0,3,7,990,200,1954,0,98108,47.5658,-122.292,1760,6434
2473002080,20150317T000000,500000,3,2.75,3410,9360,1.5,0,0,4,8,3410,0,1967,0,98058,47.4497,-122.147,2260,10128
4037200295,20140819T000000,525000,3,1.75,1520,8835,1,0,0,4,7,1520,0,1957,0,98008,47.6054,-122.118,1760,8580
3901100055,20141222T000000,350000,3,1.75,1010,8580,1,0,0,3,7,1010,0,1961,0,98033,47.6703,-122.174,1500,8580
4123400340,20141203T000000,525000,4,2.25,1580,7307,1,0,0,3,8,1160,420,1973,0,98027,47.569,-122.086,2020,7458
0226059078,20150227T000000,375000,2,1,1840,81892,1,0,0,3,6,1840,0,1955,0,98072,47.7694,-122.124,2550,40089
3342700465,20150123T000000,250000,3,1.5,2840,10182,1,0,0,3,8,1510,1330,1951,0,98056,47.524,-122.2,2210,9669
0869700320,20140806T000000,300000,3,2.5,1260,3855,2,0,0,3,8,1260,0,1999,0,98059,47.4908,-122.154,1310,3344
;
RUN;

PROC CONTENTS DATA=	WORK.house_data ORDER = varnum; RUN;

/* 21613 observations   
   21 variables*/

PROC FREQ DATA = house_data;
	TABLES bathrooms bedrooms;
RUN;
PROC FREQ DATA = house_data;
	TABLES condition;
RUN;
PROC FREQ DATA = house_data;
	TABLES floors grade;
RUN;
PROC FREQ DATA = house_data;
	TABLES sqft_above;
RUN;
PROC FREQ DATA = house_data;
	TABLES sqft_basement sqft_living;
RUN;
PROC FREQ DATA = house_data;
	TABLES 	sqft_living15 sqft_lot;
RUN;
PROC FREQ DATA = house_data;
	TABLES sqft_lot15 view;
RUN;
PROC FREQ DATA = house_data;
	TABLES waterfront yr_built;
RUN;
PROC FREQ DATA = house_data;
	TABLES yr_renovated;
RUN;

/* bathrooms     : Regrouper certaines modalités (rééquilibrer les effectifs)    */								 */
/* bedrooms      : Regrouper certaines modalités (rééquilibrer les effectifs)	 */
/* condition     : Peu de notes 1 et 2 								             */
/* date          : Inutile ? De la forme 20140502T000000                         */
/* floors 		 : regroupement de 3 et 3.5 									 */
/* grade         : regroupement de 1:5 et de 12-13								 */
/* id 			 : Inutile car propre à chaque logement						     */						 */
/* lat           : Inutile ?  Car pas ordonnée									 */
/* long 		 : Inutile ? Car pas ordonnée								     */
/* price         : Regroupement de variables à faire 							 */
/* sqft_above    : Regroupement de variables à faire (plus de variables autour des dizaines)*/
/* sqft_basement : Regroupement de variables à faire 							 */
/* sqft_living   : Regroupement de variables à faire 							 */
/* sqft_living15 : Regroupement de variables à faire (pareil que living)		 */
/* sqft_lot      : Regroupement de variables à faire 							 */
/* sqft_lot15    : Regroupement de variables à faire (pareil que lot))		 */
/* view          : Rien à changer												 */
/* waterfront    : Rien à changer 												 */
/* yr_built      : Regroupement de certaines années ? Surtout anciennes ? 		 */
/* yr_renovated  : Regroupement de certaines années ? Surtout anciennes ? 		 */
/* zipcode       : Inutile ? Pas ordonnée										 */;



DATA house_rec;
SET house_data;
RUN;

/* Création d'une nouvelle base de données où réaliser les transormations */								 */;

DATA house_rec;
SET house_rec;
IF bedrooms < 2 then bedrooms_rec = 1;
ELSE IF bedrooms < 34 and bedrooms > 6 then bedrooms_rec = 6;
else bedrooms_rec = bedrooms;
RUN;

/* On recode bedrooms, car il n'y a pas assez de certaines valeurs*/

PROC FREQ DATA = house_rec ;
 	TABLE bedrooms_rec / NOPERCENT;
RUN;

/* On observe ce que cela donne via le proc freq */
/* On fait la même chose pour toutes les variables où c'est nécessaire */

DATA house_rec;
SET house_rec;
IF bathrooms < 1 then bathrooms_rec = 0;
ELSE IF bathrooms < 2 then bathrooms_rec = 1;
ELSE IF bathrooms < 3 then bathrooms_rec = 2;
ELSE IF bathrooms < 4 then bathrooms_rec = 3;
else bathrooms_rec = 4;
RUN;


PROC FREQ DATA = house_rec ;
 	TABLE bathrooms_rec / NOPERCENT;
RUN;


DATA house_rec;
SET house_rec;
IF floors = 3 or floors = 3.5 then floors_rec = 3;
else  floors_rec = floors;
RUN;

PROC FREQ DATA = house_rec ;
 	TABLE floors_rec / NOPERCENT;
RUN;

DATA house_rec;
SET house_rec;
IF grade < 6 then grade_rec = 5;
else if grade > 10 then grade_rec = 11;
else  grade_rec = grade;
RUN;

PROC FREQ DATA = house_rec ;
 	TABLE grade_rec / NOPERCENT;
RUN;

DATA house_rec;
SET house_rec;
IF sqft_above < 1001 then sqft_above_rec = 1000;
ELSE IF sqft_above < 2001 then sqft_above_rec = 2000;
ELSE IF sqft_above < 3001 then sqft_above_rec = 3000;
ELSE IF sqft_above< 4001 then sqft_above_rec = 4000;
else sqft_above_rec = 5000;
RUN;

PROC FREQ DATA = house_rec ;
 	TABLE sqft_above_rec / NOPERCENT;
RUN;


DATA house_rec;
SET house_rec;
IF sqft_living < 1001 then sqft_living_rec = 1000;
ELSE IF sqft_living < 2001 then sqft_living_rec = 2000;
ELSE IF sqft_living < 3001 then sqft_living_rec = 3000;
ELSE IF sqft_living< 4001 then sqft_living_rec = 4000;
ELSE IF sqft_living < 5001 then sqft_living_rec = 5000;
else sqft_living_rec = 6000;
RUN;

PROC FREQ DATA = house_rec ;
 	TABLE sqft_living_rec / NOPERCENT;
RUN;


DATA house_rec;
SET house_rec;
IF sqft_lot < 1001 then sqft_lot_rec = 1000;
ELSE IF sqft_lot < 2001 then sqft_lot_rec = 2000;
ELSE IF sqft_lot < 3001 then sqft_lot_rec = 3000;
ELSE IF sqft_lot< 4001 then sqft_lot_rec = 4000;
ELSE IF sqft_lot < 5001 then sqft_lot_rec = 5000;
ELSE IF sqft_lot < 6001 then sqft_lot_rec = 6000;
ELSE IF sqft_lot < 7001 then sqft_lot_rec = 7000;
ELSE IF sqft_lot < 8001 then sqft_lot_rec = 8000;
ELSE IF sqft_lot < 9001 then sqft_lot_rec = 9000;
ELSE IF sqft_lot < 10001 then sqft_lot_rec = 10000;
ELSE IF sqft_lot < 11001 then sqft_lot_rec = 11000;
ELSE IF sqft_lot < 12001 then sqft_lot_rec = 12000;
ELSE IF sqft_lot < 13001 then sqft_lot_rec = 13000;
else sqft_lot_rec = 14000;
RUN;

PROC FREQ DATA = house_rec ;
 	TABLE sqft_lot_rec / NOPERCENT;
RUN;

DATA house_rec;
SET house_rec;
IF sqft_basement <1 then sqft_basement_rec = 0;
ELSE IF sqft_basement < 501 then sqft_basement_rec = 500;
ELSE IF sqft_basement < 1001 and sqft_basement > 500 then sqft_basement_rec = 1000;
ELSE IF sqft_basement< 1501 and sqft_basement > 1000 then sqft_basement_rec = 1500;
else sqft_basement_rec = 2000;
RUN;

PROC FREQ DATA = house_rec ;
 	TABLE sqft_basement_rec / NOPERCENT;
RUN;



DATA house_rec;
SET house_rec;
IF sqft_living15 < 1001 then sqft_living15_rec = 1000;
ELSE IF sqft_living15 < 2001 then sqft_living15_rec = 2000;
ELSE IF sqft_living15 < 3001 then sqft_living15_rec = 3000;
ELSE IF sqft_living15< 4001 then sqft_living15_rec = 4000;
else sqft_living15_rec = 5000;
RUN;

PROC FREQ DATA = house_rec ;
 	TABLE sqft_living15_rec / NOPERCENT;
RUN;



DATA house_rec;
SET house_rec;
IF sqft_lot15 < 1001 then sqft_lot15_rec = 1000;
ELSE IF sqft_lot15 < 2001 then sqft_lot15_rec = 2000;
ELSE IF sqft_lot15 < 3001 then sqft_lot15_rec = 3000;
ELSE IF sqft_lot15< 4001 then sqft_lot15_rec = 4000;
ELSE IF sqft_lot15 < 5001 then sqft_lot15_rec = 5000;
ELSE IF sqft_lot15 < 6001 then sqft_lot15_rec = 6000;
ELSE IF sqft_lot15 < 7001 then sqft_lot15_rec = 7000;
ELSE IF sqft_lot15 < 8001 then sqft_lot15_rec = 8000;
ELSE IF sqft_lot15 < 9001 then sqft_lot15_rec = 9000;
ELSE IF sqft_lot15 < 10001 then sqft_lot15_rec = 10000;
ELSE IF sqft_lot15 < 11001 then sqft_lot15_rec = 11000;
ELSE IF sqft_lot15 < 12001 then sqft_lot15_rec = 12000;
ELSE IF sqft_lot15 < 13001 then sqft_lot15_rec = 13000;
else sqft_lot15_rec = 14000;
RUN;

PROC FREQ DATA = house_rec ;
 	TABLE sqft_lot15_rec / NOPERCENT;
RUN;

DATA house_rec;
SET house_rec;
IF yr_built<1906 then yr_built_rec=1905;
ELSE IF yr_built<1911 then yr_built_rec=1910;
ELSE IF yr_built<1916 then yr_built_rec=1915;
ELSE IF yr_built<1921 then yr_built_rec=1920;
ELSE IF yr_built<1926 then yr_built_rec=1925;
ELSE IF yr_built<1931 then yr_built_rec=1930;
ELSE IF yr_built<1936 then yr_built_rec=1935;
ELSE IF yr_built<1941 then yr_built_rec=1940;
ELSE IF yr_built>2013 then yr_built_rec=2014;
Else yr_built_rec=yr_built;
RUN;

PROC FREQ DATA = house_rec ;
 	TABLE yr_built_rec / NOPERCENT;
RUN;

DATA house_rec;
SET house_rec;
IF yr_renovated<1 then yr_renovated_rec=0;
ELSE IF yr_renovated<1981 then yr_renovated_rec=1980;
ELSE IF yr_renovated<2000 then yr_renovated_rec=2000;
ELSE IF yr_renovated<2011 then yr_renovated_rec=2010;
ELSE IF yr_renovated<2016 then yr_renovated_rec=2015;
Else yr_renovated_rec=yr_renovated;
RUN;

PROC FREQ DATA = house_rec ;
 	TABLE yr_renovated_rec / NOPERCENT;
RUN;

DATA house_rec;
SET house_rec;
IF condition<3 then condition_rec=2;
Else condition_rec=condition;
RUN;

PROC FREQ DATA = house_rec ;
 	TABLE condition_rec / NOPERCENT;
RUN;

DATA house_rec;
SET house_rec;
view_rec=view;
waterfront_rec=waterfront;
RUN;

/* On importe les deux dernières variables non modifiées */

PROC FREQ DATA = house_rec ;
 	TABLE view_rec / NOPERCENT;
 	TABLE waterfront / NOPERCENT;
RUN;



PROC SQL;
CREATE TABLE house_final AS
select bedrooms_rec, bathrooms_rec, condition_rec, floors_rec,
grade_rec, sqft_above_rec, sqft_living_rec, sqft_lot_rec,
sqft_basement_rec, sqft_living15_rec, sqft_lot15_rec,
yr_renovated_rec, yr_built_rec, view_rec, waterfront_rec, price
from house_rec;
QUIT;

/* On ne garde que les variables qu'on a modifiées */

PROC CONTENTS DATA=	house_final ORDER = varnum; 
RUN;

/* Tout va bien dans le proc contents */

TITLE 'Distribution du prix des logements';
PROC SGPLOT DATA = house_final;
	HISTOGRAM price;
	DENSITY price / TYPE = NORMAL LEGENDLABEL = 'NORMAL' LINEATTRS = (PATTERN = SOLID);
	*DENSITY price / TYPE = KERNEL LEGENDLABEL = 'KERNEL' LINEATTRS = (PATTERN = SOLID);
	KEYLEGEND / LOCATION = INSIDE POSITION = TOPRIGHT ACROSS = 1;
  	XAXIS DISPLAY = (NOLABEL);
RUN;

/* On regarde la distribution du prix du logement par rapport à celle d'une loi normale */

TITLE 'Distribution du nombre de chambre';
PROC SGPLOT DATA = house_final;
	HISTOGRAM bedrooms_rec;
	DENSITY bedrooms_rec / TYPE = NORMAL LEGENDLABEL = 'NORMAL' LINEATTRS = (PATTERN = SOLID);
	*DENSITY bedrooms_rec / TYPE = KERNEL LEGENDLABEL = 'KERNEL' LINEATTRS = (PATTERN = SOLID);
	KEYLEGEND / LOCATION = INSIDE POSITION = TOPRIGHT ACROSS = 1;
  	XAXIS DISPLAY = (NOLABEL);
RUN;

/* On fait de même pour les variables */

TITLE 'Distribution sqft_living_rec';
PROC SGPLOT DATA = house_final;
	HISTOGRAM sqft_living_rec;
	DENSITY sqft_living_rec / TYPE = NORMAL LEGENDLABEL = 'NORMAL' LINEATTRS = (PATTERN = SOLID);
	*DENSITY sqft_living_rec / TYPE = KERNEL LEGENDLABEL = 'KERNEL' LINEATTRS = (PATTERN = SOLID);
	KEYLEGEND / LOCATION = INSIDE POSITION = TOPRIGHT ACROSS = 1;
  	XAXIS DISPLAY = (NOLABEL);
RUN;

TITLE 'Distribution du nombre de salles de bain';
PROC SGPLOT DATA = house_final;
	HISTOGRAM bathrooms_rec;
	DENSITY bathrooms_rec / TYPE = NORMAL LEGENDLABEL = 'NORMAL' LINEATTRS = (PATTERN = SOLID);
	*DENSITY bathrooms_rec / TYPE = KERNEL LEGENDLABEL = 'KERNEL' LINEATTRS = (PATTERN = SOLID);
	KEYLEGEND / LOCATION = INSIDE POSITION = TOPRIGHT ACROSS = 1;
  	XAXIS DISPLAY = (NOLABEL);
RUN;

TITLE 'Distribution sqft_above_rec';
PROC SGPLOT DATA = house_final;
	HISTOGRAM sqft_above_rec;
	DENSITY sqft_above_rec / TYPE = NORMAL LEGENDLABEL = 'NORMAL' LINEATTRS = (PATTERN = SOLID);
	*DENSITY sqft_above_rec / TYPE = KERNEL LEGENDLABEL = 'KERNEL' LINEATTRS = (PATTERN = SOLID);
	KEYLEGEND / LOCATION = INSIDE POSITION = TOPRIGHT ACROSS = 1;
  	XAXIS DISPLAY = (NOLABEL);
RUN;

/* Des transformations n'aideraient pas à améliorer le modèle ici */


PROC SORT data=house_final;
	by price;
RUN;
/* On trie par ordre croissant en fonction du prix */

PROC SURVEYSELECT DATA=house_final METHOD=srs OUT=Base OUTALL SAMPRATE=0.75;
	strata price;
RUN;
/* On va décomposer la base de données en une base apprentissage et une base de validation */
/* Tout en conservant une même répartition de price */
 
data Apprent Valid;
	set Base;
	if Selected=0 then output Valid;
	if Selected=1 then output apprent;
run;

/* On introduit les deux nouvelles matrices*/


PROC SQL;
CREATE TABLE VAL AS
select bedrooms_rec, bathrooms_rec, condition_rec, floors_rec,
grade_rec, sqft_above_rec, sqft_living_rec, sqft_lot_rec,
sqft_basement_rec, sqft_living15_rec, sqft_lot15_rec,
yr_renovated_rec, yr_built_rec, view_rec, waterfront_rec, price
from Valid;
QUIT;
/* On retire les variables créées lors de la décomposition */

PROC SQL;
CREATE TABLE APP AS
select bedrooms_rec, bathrooms_rec, condition_rec, floors_rec,
grade_rec, sqft_above_rec, sqft_living_rec, sqft_lot_rec,
sqft_basement_rec, sqft_living15_rec, sqft_lot15_rec,
yr_renovated_rec, yr_built_rec, view_rec, waterfront_rec, price
from apprent;
QUIT;
/* On retire les variables créées lors de la décomposition */

PROC CONTENTS DATA=app ORDER = varnum; RUN;

PROC CONTENTS DATA=Val ORDER = varnum; RUN;

/* On vérifie que tout se passe bien dans le proc contents */

PROC REG DATA = app SIMPLE OUTEST = MODEL plots(maxpoints=none);
MODEL price = bedrooms_rec bathrooms_rec condition_rec floors_rec
grade_rec sqft_above_rec sqft_living_rec sqft_lot_rec
sqft_basement_rec sqft_living15_rec sqft_lot15_rec
yr_renovated_rec yr_built_rec view_rec waterfront_rec / selection = stepwise;
id price;
OUTPUT OUT = BASE_OUT PREDICTED = PRED RESIDUAL = RESIDU 
					 LCL = BORNE_INF UCL = BORNE_SUP 
					 COOKD = DISTANCE_COOK H = LEVIER;
RUN;
QUIT;

PROC CONTENTS DATA=MODEL ORDER = varnum; RUN;


DATA MODEL2;
SET MODEL;
CLE = 1; * clé de jointure qui permettra de faire la fusion avec la table d'échantillon;
keep CLE intercept bedrooms_rec bedrooms_rec bathrooms_rec condition_rec floors_rec
grade_rec sqft_above_rec sqft_living_rec sqft_lot_rec
sqft_basement_rec sqft_living15_rec sqft_lot15_rec
yr_renovated_rec yr_built_rec view_rec waterfront_rec ;
rename bedrooms_rec = B_bedrooms_rec
bathrooms_rec= B_bathrooms_recbedrooms_rec  
condition_rec=B_condition_rec 
floors_rec=B_floors_rec
grade_rec=B_grade_rec
sqft_above_rec=B_sqft_above_rec
sqft_living_rec=B_sqft_living_rec 
sqft_lot_rec=B_sqft_lot_rec
sqft_basement_rec=B_sqft_basement_rec
sqft_living15_rec=B_sqft_living15_rec
sqft_lot15_rec=B_sqft_lot15_rec
yr_renovated_rec=B_yr_renovated_rec 
yr_built_rec=B_yr_built_rec 
view_rec=B_view_rec 
waterfront_rec=B_waterfront_rec;
RUN;


/* Créer une clé de jointure pour la fusion */
DATA VAL2;
SET VAL;
CLE = 1;
RUN;

/* Fusionner les 2 bases et calculer le Y prédit avec les paramètres des variables */
DATA resultats;
MERGE VAL2 (in=a) MODEL2 (in=b);
By CLE;
y_pred = intercept + bedrooms_rec*B_bedrooms_rec+ bathrooms_rec* B_bathrooms_recbedrooms_rec  
+condition_rec*B_condition_rec +floors_rec*B_floors_rec
+grade_rec*B_grade_rec+sqft_above_rec*B_sqft_above_rec
+sqft_living_rec*B_sqft_living_rec+ sqft_lot_rec*B_sqft_lot_rec
+sqft_basement_rec*B_sqft_basement_rec+sqft_living15_rec*B_sqft_living15_rec
+sqft_lot15_rec*B_sqft_lot15_rec+yr_renovated_rec*B_yr_renovated_rec 
+yr_built_rec*B_yr_built_rec+ view_rec*B_view_rec 
+waterfront_rec*B_waterfront_rec;
RUN;

/* Calcul de la prédiction pour la base de Validation */

PROC CONTENTS DATA=resultats ORDER = varnum; RUN;

DATA BASE_GRAPH;
MERGE resultats (in=a) BASE_OUT (in=b);
RUN;

/* On rassemble resultats et BASE_OUT pour réaliser des graphiques */

PROC SGPLOT DATA= BASE_GRAPH;
SCATTER X=y_pred Y=RESIDU;
RUN;

/* Graphique des résidus en fonction de la prédiction de validation*/






