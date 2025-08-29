
-- gTower.xlsx 爬塔表
local gTower = {};

-- 数量
gTower.count = 1501;

-- key数组
gTower.keys = {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99,100,101,102,103,104,105,106,107,108,109,110,111,112,113,114,115,116,117,118,119,120,121,122,123,124,125,126,127,128,129,130,131,132,133,134,135,136,137,138,139,140,141,142,143,144,145,146,147,148,149,150,151,152,153,154,155,156,157,158,159,160,161,162,163,164,165,166,167,168,169,170,171,172,173,174,175,176,177,178,179,180,181,182,183,184,185,186,187,188,189,190,191,192,193,194,195,196,197,198,199,200,201,202,203,204,205,206,207,208,209,210,211,212,213,214,215,216,217,218,219,220,221,222,223,224,225,226,227,228,229,230,231,232,233,234,235,236,237,238,239,240,241,242,243,244,245,246,247,248,249,250,251,252,253,254,255,256,257,258,259,260,261,262,263,264,265,266,267,268,269,270,271,272,273,274,275,276,277,278,279,280,281,282,283,284,285,286,287,288,289,290,291,292,293,294,295,296,297,298,299,300,301,302,303,304,305,306,307,308,309,310,311,312,313,314,315,316,317,318,319,320,321,322,323,324,325,326,327,328,329,330,331,332,333,334,335,336,337,338,339,340,341,342,343,344,345,346,347,348,349,350,351,352,353,354,355,356,357,358,359,360,361,362,363,364,365,366,367,368,369,370,371,372,373,374,375,376,377,378,379,380,381,382,383,384,385,386,387,388,389,390,391,392,393,394,395,396,397,398,399,400,401,402,403,404,405,406,407,408,409,410,411,412,413,414,415,416,417,418,419,420,421,422,423,424,425,426,427,428,429,430,431,432,433,434,435,436,437,438,439,440,441,442,443,444,445,446,447,448,449,450,451,452,453,454,455,456,457,458,459,460,461,462,463,464,465,466,467,468,469,470,471,472,473,474,475,476,477,478,479,480,481,482,483,484,485,486,487,488,489,490,491,492,493,494,495,496,497,498,499,500,501,502,503,504,505,506,507,508,509,510,511,512,513,514,515,516,517,518,519,520,521,522,523,524,525,526,527,528,529,530,531,532,533,534,535,536,537,538,539,540,541,542,543,544,545,546,547,548,549,550,551,552,553,554,555,556,557,558,559,560,561,562,563,564,565,566,567,568,569,570,571,572,573,574,575,576,577,578,579,580,581,582,583,584,585,586,587,588,589,590,591,592,593,594,595,596,597,598,599,600,601,602,603,604,605,606,607,608,609,610,611,612,613,614,615,616,617,618,619,620,621,622,623,624,625,626,627,628,629,630,631,632,633,634,635,636,637,638,639,640,641,642,643,644,645,646,647,648,649,650,651,652,653,654,655,656,657,658,659,660,661,662,663,664,665,666,667,668,669,670,671,672,673,674,675,676,677,678,679,680,681,682,683,684,685,686,687,688,689,690,691,692,693,694,695,696,697,698,699,700,701,702,703,704,705,706,707,708,709,710,711,712,713,714,715,716,717,718,719,720,721,722,723,724,725,726,727,728,729,730,731,732,733,734,735,736,737,738,739,740,741,742,743,744,745,746,747,748,749,750,751,752,753,754,755,756,757,758,759,760,761,762,763,764,765,766,767,768,769,770,771,772,773,774,775,776,777,778,779,780,781,782,783,784,785,786,787,788,789,790,791,792,793,794,795,796,797,798,799,800,801,802,803,804,805,806,807,808,809,810,811,812,813,814,815,816,817,818,819,820,821,822,823,824,825,826,827,828,829,830,831,832,833,834,835,836,837,838,839,840,841,842,843,844,845,846,847,848,849,850,851,852,853,854,855,856,857,858,859,860,861,862,863,864,865,866,867,868,869,870,871,872,873,874,875,876,877,878,879,880,881,882,883,884,885,886,887,888,889,890,891,892,893,894,895,896,897,898,899,900,901,902,903,904,905,906,907,908,909,910,911,912,913,914,915,916,917,918,919,920,921,922,923,924,925,926,927,928,929,930,931,932,933,934,935,936,937,938,939,940,941,942,943,944,945,946,947,948,949,950,951,952,953,954,955,956,957,958,959,960,961,962,963,964,965,966,967,968,969,970,971,972,973,974,975,976,977,978,979,980,981,982,983,984,985,986,987,988,989,990,991,992,993,994,995,996,997,998,999,1000,1001,1002,1003,1004,1005,1006,1007,1008,1009,1010,1011,1012,1013,1014,1015,1016,1017,1018,1019,1020,1021,1022,1023,1024,1025,1026,1027,1028,1029,1030,1031,1032,1033,1034,1035,1036,1037,1038,1039,1040,1041,1042,1043,1044,1045,1046,1047,1048,1049,1050,1051,1052,1053,1054,1055,1056,1057,1058,1059,1060,1061,1062,1063,1064,1065,1066,1067,1068,1069,1070,1071,1072,1073,1074,1075,1076,1077,1078,1079,1080,1081,1082,1083,1084,1085,1086,1087,1088,1089,1090,1091,1092,1093,1094,1095,1096,1097,1098,1099,1100,1101,1102,1103,1104,1105,1106,1107,1108,1109,1110,1111,1112,1113,1114,1115,1116,1117,1118,1119,1120,1121,1122,1123,1124,1125,1126,1127,1128,1129,1130,1131,1132,1133,1134,1135,1136,1137,1138,1139,1140,1141,1142,1143,1144,1145,1146,1147,1148,1149,1150,1151,1152,1153,1154,1155,1156,1157,1158,1159,1160,1161,1162,1163,1164,1165,1166,1167,1168,1169,1170,1171,1172,1173,1174,1175,1176,1177,1178,1179,1180,1181,1182,1183,1184,1185,1186,1187,1188,1189,1190,1191,1192,1193,1194,1195,1196,1197,1198,1199,1200,1201,1202,1203,1204,1205,1206,1207,1208,1209,1210,1211,1212,1213,1214,1215,1216,1217,1218,1219,1220,1221,1222,1223,1224,1225,1226,1227,1228,1229,1230,1231,1232,1233,1234,1235,1236,1237,1238,1239,1240,1241,1242,1243,1244,1245,1246,1247,1248,1249,1250,1251,1252,1253,1254,1255,1256,1257,1258,1259,1260,1261,1262,1263,1264,1265,1266,1267,1268,1269,1270,1271,1272,1273,1274,1275,1276,1277,1278,1279,1280,1281,1282,1283,1284,1285,1286,1287,1288,1289,1290,1291,1292,1293,1294,1295,1296,1297,1298,1299,1300,1301,1302,1303,1304,1305,1306,1307,1308,1309,1310,1311,1312,1313,1314,1315,1316,1317,1318,1319,1320,1321,1322,1323,1324,1325,1326,1327,1328,1329,1330,1331,1332,1333,1334,1335,1336,1337,1338,1339,1340,1341,1342,1343,1344,1345,1346,1347,1348,1349,1350,1351,1352,1353,1354,1355,1356,1357,1358,1359,1360,1361,1362,1363,1364,1365,1366,1367,1368,1369,1370,1371,1372,1373,1374,1375,1376,1377,1378,1379,1380,1381,1382,1383,1384,1385,1386,1387,1388,1389,1390,1391,1392,1393,1394,1395,1396,1397,1398,1399,1400,1401,1402,1403,1404,1405,1406,1407,1408,1409,1410,1411,1412,1413,1414,1415,1416,1417,1418,1419,1420,1421,1422,1423,1424,1425,1426,1427,1428,1429,1430,1431,1432,1433,1434,1435,1436,1437,1438,1439,1440,1441,1442,1443,1444,1445,1446,1447,1448,1449,1450,1451,1452,1453,1454,1455,1456,1457,1458,1459,1460,1461,1462,1463,1464,1465,1466,1467,1468,1469,1470,1471,1472,1473,1474,1475,1476,1477,1478,1479,1480,1481,1482,1483,1484,1485,1486,1487,1488,1489,1490,1491,1492,1493,1494,1495,1496,1497,1498,1499,1500,1501};




gTower[1] = {
	 -- 层数
	floor =  1,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1000,5,67,67,67,67,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  0.6,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {{3,1}},
	 -- 奖励
	reward =  {{1,201,1080},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  885,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  1
};

gTower[2] = {
	 -- 层数
	floor =  2,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1210,6,81,81,81,81,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  0.6,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,1140},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  891,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  1
};

gTower[3] = {
	 -- 层数
	floor =  3,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1420,7,95,95,95,95,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  0.6,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,1200},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  897,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  1
};

gTower[4] = {
	 -- 层数
	floor =  4,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1630,8,109,109,109,109,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  0.6,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,1260},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  903,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  1
};

gTower[5] = {
	 -- 层数
	floor =  5,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {1840,9,123,123,123,123,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  0.6,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {{1,0.03}},
	 -- 奖励
	reward =  {{1,201,1320},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  909,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  1
};

gTower[6] = {
	 -- 层数
	floor =  6,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2050,10,137,137,137,137,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  0.7,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,1620},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  915,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  1
};

gTower[7] = {
	 -- 层数
	floor =  7,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2270,11,151,151,151,151,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  0.7,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,1670},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  921,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  1
};

gTower[8] = {
	 -- 层数
	floor =  8,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2590,13,173,173,173,173,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  0.7,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,1710},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  927,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  1
};

gTower[9] = {
	 -- 层数
	floor =  9,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2920,15,195,195,195,195,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  0.7,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,1760},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  933,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  1
};

gTower[10] = {
	 -- 层数
	floor =  10,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {3240,16,216,216,216,216,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  0.7,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {{2,0.03}},
	 -- 奖励
	reward =  {{1,201,1800},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  939,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  1
};

gTower[11] = {
	 -- 层数
	floor =  11,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {3570,18,238,238,238,238,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  0.7999999999999999,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,1850},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  945,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  1
};

gTower[12] = {
	 -- 层数
	floor =  12,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {3910,20,261,261,261,261,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  0.7999999999999999,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,1890},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  951,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  1
};

gTower[13] = {
	 -- 层数
	floor =  13,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {4240,21,283,283,283,283,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  0.7999999999999999,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,1940},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  957,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  1
};

gTower[14] = {
	 -- 层数
	floor =  14,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {4580,23,305,305,305,305,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  0.7999999999999999,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,1980},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  963,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  1
};

gTower[15] = {
	 -- 层数
	floor =  15,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {5030,25,335,335,335,335,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  0.7999999999999999,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {{1,0.06}},
	 -- 奖励
	reward =  {{1,201,2430},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  969,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  1
};

gTower[16] = {
	 -- 层数
	floor =  16,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {5490,27,366,366,366,366,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  0.8999999999999999,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,2500},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  975,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  1
};

gTower[17] = {
	 -- 层数
	floor =  17,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {5940,30,396,396,396,396,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  0.8999999999999999,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,2570},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  981,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  1
};

gTower[18] = {
	 -- 层数
	floor =  18,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {6410,32,427,427,427,427,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  0.8999999999999999,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,2640},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  987,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  1
};

gTower[19] = {
	 -- 层数
	floor =  19,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {6870,34,458,458,458,458,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  0.8999999999999999,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,2700},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  993,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  1
};

gTower[20] = {
	 -- 层数
	floor =  20,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {7340,37,489,489,489,489,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  0.8999999999999999,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {{2,0.06}},
	 -- 奖励
	reward =  {{1,201,2770},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  999,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  1
};

gTower[21] = {
	 -- 层数
	floor =  21,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {7810,39,521,521,521,521,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  0.9999999999999999,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,2840},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1005,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  1
};

gTower[22] = {
	 -- 层数
	floor =  22,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {8400,42,560,560,560,560,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  0.9999999999999999,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,2910},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1011,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  1
};

gTower[23] = {
	 -- 层数
	floor =  23,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {9000,45,600,600,600,600,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  0.9999999999999999,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,2970},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1017,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  1
};

gTower[24] = {
	 -- 层数
	floor =  24,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {9590,48,639,639,639,639,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  0.9999999999999999,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,3650},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1023,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  1
};

gTower[25] = {
	 -- 层数
	floor =  25,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {10200,51,680,680,680,680,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  0.9999999999999999,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {{1,0.09}},
	 -- 奖励
	reward =  {{1,201,3750},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1029,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  1
};

gTower[26] = {
	 -- 层数
	floor =  26,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {10800,54,720,720,720,720,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.0999999999999999,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,3850},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1034,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  1
};

gTower[27] = {
	 -- 层数
	floor =  27,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {11420,57,761,761,761,761,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.0999999999999999,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,3950},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1040,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  1
};

gTower[28] = {
	 -- 层数
	floor =  28,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {12040,60,803,803,803,803,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.0999999999999999,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,4050},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1046,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  1
};

gTower[29] = {
	 -- 层数
	floor =  29,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {16601,83,1107,1107,1107,1107,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.0999999999999999,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,4160},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1052,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  1
};

gTower[30] = {
	 -- 层数
	floor =  30,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {13520,68,901,901,901,901,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.0999999999999999,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {{2,0.09}},
	 -- 奖励
	reward =  {{1,201,4260},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1058,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  1
};

gTower[31] = {
	 -- 层数
	floor =  31,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {14260,71,951,951,951,951,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,4360},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1064,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  1
};

gTower[32] = {
	 -- 层数
	floor =  32,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {15020,75,1001,1001,1001,1001,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,4380},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1070,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  1
};

gTower[33] = {
	 -- 层数
	floor =  33,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {15780,79,1052,1052,1052,1052,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,4460},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1076,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  1
};

gTower[34] = {
	 -- 层数
	floor =  34,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {16550,83,1103,1103,1103,1103,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,4500},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1082,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  1
};

gTower[35] = {
	 -- 层数
	floor =  35,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {17320,87,1155,1155,1155,1155,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {{1,0.12}},
	 -- 奖励
	reward =  {{1,201,4620},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1088,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  1
};

gTower[36] = {
	 -- 层数
	floor =  36,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {18220,91,1215,1215,1215,1215,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,4740},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1094,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  1
};

gTower[37] = {
	 -- 层数
	floor =  37,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {19120,96,1275,1275,1275,1275,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,4860},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1100,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  1
};

gTower[38] = {
	 -- 层数
	floor =  38,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {20030,100,1335,1335,1335,1335,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,4990},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1106,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  1
};

gTower[39] = {
	 -- 层数
	floor =  39,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {20950,105,1397,1397,1397,1397,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,5110},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1112,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  1
};

gTower[40] = {
	 -- 层数
	floor =  40,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {21870,109,1458,1458,1458,1458,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {{2,0.12}},
	 -- 奖励
	reward =  {{1,201,5230},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1118,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  1
};

gTower[41] = {
	 -- 层数
	floor =  41,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {22800,114,1520,1520,1520,1520,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,5250},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1124,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  1
};

gTower[42] = {
	 -- 层数
	floor =  42,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {23640,118,1576,1576,1576,1576,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,5350},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1130,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  1
};

gTower[43] = {
	 -- 层数
	floor =  43,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {24600,123,1640,1640,1640,1640,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,5400},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1136,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  1
};

gTower[44] = {
	 -- 层数
	floor =  44,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {25560,128,1704,1704,1704,1704,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,5550},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1142,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  1
};

gTower[45] = {
	 -- 层数
	floor =  45,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {26520,133,1768,1768,1768,1768,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {{1,0.15}},
	 -- 奖励
	reward =  {{1,201,5690},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1148,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  1
};

gTower[46] = {
	 -- 层数
	floor =  46,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {27480,137,1832,1832,1832,1832,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,5980},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1154,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  1
};

gTower[47] = {
	 -- 层数
	floor =  47,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {28440,142,1896,1896,1896,1896,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,6130},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1160,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  1
};

gTower[48] = {
	 -- 层数
	floor =  48,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {29400,147,1960,1960,1960,1960,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,6270},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1166,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  1
};

gTower[49] = {
	 -- 层数
	floor =  49,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {30360,152,2024,2024,2024,2024,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,6300},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1172,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  1
};

gTower[50] = {
	 -- 层数
	floor =  50,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {31440,157,2096,2096,2096,2096,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {{2,0.15}},
	 -- 奖励
	reward =  {{1,201,6420},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1178,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[51] = {
	 -- 层数
	floor =  51,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {32520,163,2168,2168,2168,2168,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,6480},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1184,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[52] = {
	 -- 层数
	floor =  52,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {33600,168,2240,2240,2240,2240,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,6650},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1189,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[53] = {
	 -- 层数
	floor =  53,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {34680,173,2312,2312,2312,2312,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,6830},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1195,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[54] = {
	 -- 层数
	floor =  54,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {35760,179,2384,2384,2384,2384,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,7000},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1201,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[55] = {
	 -- 层数
	floor =  55,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {36840,184,2456,2456,2456,2456,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {{1,0.18}},
	 -- 奖励
	reward =  {{1,201,7180},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1207,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[56] = {
	 -- 层数
	floor =  56,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {37920,190,2528,2528,2528,2528,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,7350},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1213,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[57] = {
	 -- 层数
	floor =  57,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {39120,196,2608,2608,2608,2608,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,7530},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1219,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[58] = {
	 -- 层数
	floor =  58,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {40320,202,2688,2688,2688,2688,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,7560},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1225,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[59] = {
	 -- 层数
	floor =  59,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {51900,260,3460,3460,3460,3460,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,7700},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1231,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[60] = {
	 -- 层数
	floor =  60,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {42720,214,2848,2848,2848,2848,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {{2,0.18}},
	 -- 奖励
	reward =  {{1,201,7770},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1237,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[61] = {
	 -- 层数
	floor =  61,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {43920,220,2928,2928,2928,2928,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,7980},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1243,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[62] = {
	 -- 层数
	floor =  62,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {45120,226,3008,3008,3008,3008,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,8190},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1249,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[63] = {
	 -- 层数
	floor =  63,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {46320,232,3088,3088,3088,3088,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,8400},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1255,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[64] = {
	 -- 层数
	floor =  64,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {47640,238,3176,3176,3176,3176,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,8610},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1261,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[65] = {
	 -- 层数
	floor =  65,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {48960,245,3264,3264,3264,3264,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {{1,0.21}},
	 -- 奖励
	reward =  {{1,201,8820},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1267,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[66] = {
	 -- 层数
	floor =  66,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {50280,251,3352,3352,3352,3352,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,9030},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1273,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[67] = {
	 -- 层数
	floor =  67,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {51600,258,3440,3440,3440,3440,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,9070},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1279,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[68] = {
	 -- 层数
	floor =  68,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {52920,265,3528,3528,3528,3528,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,9240},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1285,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[69] = {
	 -- 层数
	floor =  69,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {54240,271,3616,3616,3616,3616,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,9330},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1291,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[70] = {
	 -- 层数
	floor =  70,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {55560,278,3704,3704,3704,3704,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {{2,0.21}},
	 -- 奖励
	reward =  {{1,201,9580},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1297,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[71] = {
	 -- 层数
	floor =  71,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {57000,285,3800,3800,3800,3800,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,9830},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1303,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[72] = {
	 -- 层数
	floor =  72,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {58440,292,3896,3896,3896,3896,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,10080},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1309,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[73] = {
	 -- 层数
	floor =  73,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {59880,299,3992,3992,3992,3992,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,10330},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1315,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[74] = {
	 -- 层数
	floor =  74,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {61320,307,4088,4088,4088,4088,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,10590},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1321,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[75] = {
	 -- 层数
	floor =  75,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {62760,314,4184,4184,4184,4184,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {{1,0.24}},
	 -- 奖励
	reward =  {{1,201,10840},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1327,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[76] = {
	 -- 层数
	floor =  76,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {64200,321,4280,4280,4280,4280,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,10890},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1333,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[77] = {
	 -- 层数
	floor =  77,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {65640,328,4376,4376,4376,4376,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,11090},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1339,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[78] = {
	 -- 层数
	floor =  78,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {67200,336,4480,4480,4480,4480,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,11190},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1345,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[79] = {
	 -- 层数
	floor =  79,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {68760,344,4584,4584,4584,4584,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,11490},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1350,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[80] = {
	 -- 层数
	floor =  80,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {70320,352,4688,4688,4688,4688,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {{2,0.24}},
	 -- 奖励
	reward =  {{1,201,11800},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1356,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[81] = {
	 -- 层数
	floor =  81,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {71880,359,4792,4792,4792,4792,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,12100},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1362,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[82] = {
	 -- 层数
	floor =  82,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {73440,367,4896,4896,4896,4896,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,12400},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1368,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[83] = {
	 -- 层数
	floor =  83,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {75000,375,5000,5000,5000,5000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,12700},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1374,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[84] = {
	 -- 层数
	floor =  84,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {76560,383,5104,5104,5104,5104,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,13010},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1380,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[85] = {
	 -- 层数
	floor =  85,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {78240,391,5216,5216,5216,5216,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {{1,0.27}},
	 -- 奖励
	reward =  {{1,201,13070},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1386,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[86] = {
	 -- 层数
	floor =  86,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {79920,400,5328,5328,5328,5328,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,13310},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1392,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[87] = {
	 -- 层数
	floor =  87,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {81600,408,5440,5440,5440,5440,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,13430},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1398,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[88] = {
	 -- 层数
	floor =  88,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {83280,416,5552,5552,5552,5552,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,13790},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1404,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[89] = {
	 -- 层数
	floor =  89,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {84960,425,5664,5664,5664,5664,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,14150},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1410,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[90] = {
	 -- 层数
	floor =  90,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {86640,433,5776,5776,5776,5776,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {{2,0.27}},
	 -- 奖励
	reward =  {{1,201,14520},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1416,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[91] = {
	 -- 层数
	floor =  91,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {88320,442,5888,5888,5888,5888,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,14880},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1422,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[92] = {
	 -- 层数
	floor =  92,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {90120,451,6008,6008,6008,6008,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,15240},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1428,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[93] = {
	 -- 层数
	floor =  93,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {91920,460,6128,6128,6128,6128,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,15610},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1434,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[94] = {
	 -- 层数
	floor =  94,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {93720,469,6248,6248,6248,6248,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,15680},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1440,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[95] = {
	 -- 层数
	floor =  95,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {95520,478,6368,6368,6368,6368,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {{1,0.3}},
	 -- 奖励
	reward =  {{1,201,15970},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1446,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[96] = {
	 -- 层数
	floor =  96,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {97320,487,6488,6488,6488,6488,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,16110},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1452,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[97] = {
	 -- 层数
	floor =  97,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {99120,496,6608,6608,6608,6608,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,16550},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1458,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[98] = {
	 -- 层数
	floor =  98,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {100920,505,6728,6728,6728,6728,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,16980},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1464,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[99] = {
	 -- 层数
	floor =  99,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {120480,602,8032,8032,8032,8032,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,17420},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1470,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[100] = {
	 -- 层数
	floor =  100,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {104760,524,6984,6984,6984,6984,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {{2,0.3},{3,2}},
	 -- 奖励
	reward =  {{1,201,17850},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1476,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[101] = {
	 -- 层数
	floor =  101,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {106680,533,7112,7112,7112,7112,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,18290},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1771,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[102] = {
	 -- 层数
	floor =  102,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {108600,543,7240,7240,7240,7240,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,18730},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1783,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[103] = {
	 -- 层数
	floor =  103,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {110520,553,7368,7368,7368,7368,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,18810},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1795,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[104] = {
	 -- 层数
	floor =  104,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {112440,562,7496,7496,7496,7496,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,19160},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1807,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[105] = {
	 -- 层数
	floor =  105,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {114360,572,7624,7624,7624,7624,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {{1,0.33}},
	 -- 奖励
	reward =  {{1,201,19330},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1819,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[106] = {
	 -- 层数
	floor =  106,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {116400,582,7760,7760,7760,7760,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,19860},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1830,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[107] = {
	 -- 层数
	floor =  107,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {118440,592,7896,7896,7896,7896,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,20380},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1842,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[108] = {
	 -- 层数
	floor =  108,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {120480,602,8032,8032,8032,8032,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,20900},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1854,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[109] = {
	 -- 层数
	floor =  109,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {122520,613,8168,8168,8168,8168,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,21420},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1866,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[110] = {
	 -- 层数
	floor =  110,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {124560,623,8304,8304,8304,8304,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {{2,0.33}},
	 -- 奖励
	reward =  {{1,201,21950},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1878,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[111] = {
	 -- 层数
	floor =  111,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {126600,633,8440,8440,8440,8440,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,22470},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1890,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[112] = {
	 -- 层数
	floor =  112,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {128640,643,8576,8576,8576,8576,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,22570},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1902,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[113] = {
	 -- 层数
	floor =  113,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {130800,654,8720,8720,8720,8720,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,22990},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1914,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[114] = {
	 -- 层数
	floor =  114,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {132960,665,8864,8864,8864,8864,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,23200},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1926,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[115] = {
	 -- 层数
	floor =  115,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {135120,676,9008,9008,9008,9008,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {{1,0.36}},
	 -- 奖励
	reward =  {{1,201,23830},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1938,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[116] = {
	 -- 层数
	floor =  116,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {137280,686,9152,9152,9152,9152,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,24450},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1950,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[117] = {
	 -- 层数
	floor =  117,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {139440,697,9296,9296,9296,9296,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,25080},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1962,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[118] = {
	 -- 层数
	floor =  118,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {141600,708,9440,9440,9440,9440,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,25710},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1974,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[119] = {
	 -- 层数
	floor =  119,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {143760,719,9584,9584,9584,9584,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,26340},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1985,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[120] = {
	 -- 层数
	floor =  120,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {146040,730,9736,9736,9736,9736,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {{2,0.36}},
	 -- 奖励
	reward =  {{1,201,26960},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  1997,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[121] = {
	 -- 层数
	floor =  121,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {148320,742,9888,9888,9888,9888,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,27090},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2009,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[122] = {
	 -- 层数
	floor =  122,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {150600,753,10040,10040,10040,10040,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,27590},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2021,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[123] = {
	 -- 层数
	floor =  123,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {152880,764,10192,10192,10192,10192,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,27840},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2033,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[124] = {
	 -- 层数
	floor =  124,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {155160,776,10344,10344,10344,10344,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,28590},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2045,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[125] = {
	 -- 层数
	floor =  125,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {157440,787,10496,10496,10496,10496,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {{1,0.39}},
	 -- 奖励
	reward =  {{1,201,29340},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2057,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[126] = {
	 -- 层数
	floor =  126,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {159720,799,10648,10648,10648,10648,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,30850},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2069,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[127] = {
	 -- 层数
	floor =  127,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {162120,811,10808,10808,10808,10808,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,31600},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2081,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[128] = {
	 -- 层数
	floor =  128,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {164520,823,10968,10968,10968,10968,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,32350},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2093,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[129] = {
	 -- 层数
	floor =  129,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {166920,835,11128,11128,11128,11128,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,32500},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2105,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[130] = {
	 -- 层数
	floor =  130,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {169320,847,11288,11288,11288,11288,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {{2,0.39}},
	 -- 奖励
	reward =  {{1,201,33110},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2117,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[131] = {
	 -- 层数
	floor =  131,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {171720,859,11448,11448,11448,11448,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,33410},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2129,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[132] = {
	 -- 层数
	floor =  132,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {174120,871,11608,11608,11608,11608,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,34310},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2141,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[133] = {
	 -- 层数
	floor =  133,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {176520,883,11768,11768,11768,11768,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,35210},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2152,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[134] = {
	 -- 层数
	floor =  134,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {179040,895,11936,11936,11936,11936,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,36120},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2164,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[135] = {
	 -- 层数
	floor =  135,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {181560,908,12104,12104,12104,12104,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {{1,0.42}},
	 -- 奖励
	reward =  {{1,201,37020},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2176,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[136] = {
	 -- 层数
	floor =  136,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {184080,920,12272,12272,12272,12272,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,37920},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2188,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[137] = {
	 -- 层数
	floor =  137,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {186600,933,12440,12440,12440,12440,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,38820},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2200,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[138] = {
	 -- 层数
	floor =  138,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {189120,946,12608,12608,12608,12608,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,39000},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2212,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[139] = {
	 -- 层数
	floor =  139,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {191640,958,12776,12776,12776,12776,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,39730},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2224,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[140] = {
	 -- 层数
	floor =  140,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {194160,971,12944,12944,12944,12944,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {{2,0.42}},
	 -- 奖励
	reward =  {{1,201,40090},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2236,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[141] = {
	 -- 层数
	floor =  141,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {196800,984,13120,13120,13120,13120,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,41170},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2248,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[142] = {
	 -- 层数
	floor =  142,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {199440,997,13296,13296,13296,13296,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,42250},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2260,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[143] = {
	 -- 层数
	floor =  143,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {202080,1010,13472,13472,13472,13472,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,43340},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2272,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[144] = {
	 -- 层数
	floor =  144,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {204720,1024,13648,13648,13648,13648,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,44420},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2284,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[145] = {
	 -- 层数
	floor =  145,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {207360,1037,13824,13824,13824,13824,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {{1,0.45}},
	 -- 奖励
	reward =  {{1,201,45500},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2296,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[146] = {
	 -- 层数
	floor =  146,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {210000,1050,14000,14000,14000,14000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,46590},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2307,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[147] = {
	 -- 层数
	floor =  147,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {212640,1063,14176,14176,14176,14176,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,46800},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2319,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[148] = {
	 -- 层数
	floor =  148,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {215400,1077,14360,14360,14360,14360,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,47670},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2331,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[149] = {
	 -- 层数
	floor =  149,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {239980,1200,15999,15999,15999,15999,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,48100},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2343,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[150] = {
	 -- 层数
	floor =  150,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {220920,1105,14728,14728,14728,14728,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {{2,0.45}},
	 -- 奖励
	reward =  {{1,201,49400},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2355,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[151] = {
	 -- 层数
	floor =  151,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {223680,1118,14912,14912,14912,14912,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,50700},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2367,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[152] = {
	 -- 层数
	floor =  152,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {226440,1132,15096,15096,15096,15096,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,52000},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2379,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[153] = {
	 -- 层数
	floor =  153,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {229200,1146,15280,15280,15280,15280,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,53300},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2391,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[154] = {
	 -- 层数
	floor =  154,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {231960,1160,15464,15464,15464,15464,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,54600},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2403,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[155] = {
	 -- 层数
	floor =  155,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {234840,1174,15656,15656,15656,15656,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {{1,0.48}},
	 -- 奖励
	reward =  {{1,201,55900},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2415,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[156] = {
	 -- 层数
	floor =  156,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {237720,1189,15848,15848,15848,15848,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,56160},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2427,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[157] = {
	 -- 层数
	floor =  157,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {240600,1203,16040,16040,16040,16040,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,57200},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2439,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[158] = {
	 -- 层数
	floor =  158,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {243480,1217,16232,16232,16232,16232,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,57720},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2451,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[159] = {
	 -- 层数
	floor =  159,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {246360,1232,16424,16424,16424,16424,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,59280},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2462,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[160] = {
	 -- 层数
	floor =  160,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {249240,1246,16616,16616,16616,16616,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {{2,0.48}},
	 -- 奖励
	reward =  {{1,201,60840},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2474,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[161] = {
	 -- 层数
	floor =  161,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {252120,1261,16808,16808,16808,16808,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,62400},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2486,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[162] = {
	 -- 层数
	floor =  162,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {255120,1276,17008,17008,17008,17008,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,63960},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2498,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[163] = {
	 -- 层数
	floor =  163,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {258120,1291,17208,17208,17208,17208,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,65520},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2510,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[164] = {
	 -- 层数
	floor =  164,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {261120,1306,17408,17408,17408,17408,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,67080},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2522,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[165] = {
	 -- 层数
	floor =  165,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {264120,1321,17608,17608,17608,17608,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {{1,0.51}},
	 -- 奖励
	reward =  {{1,201,67400},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2534,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[166] = {
	 -- 层数
	floor =  166,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {267120,1336,17808,17808,17808,17808,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,68640},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2546,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[167] = {
	 -- 层数
	floor =  167,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {270120,1351,18008,18008,18008,18008,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,71140},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2558,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[168] = {
	 -- 层数
	floor =  168,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {273120,1366,18208,18208,18208,18208,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,74880},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2570,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[169] = {
	 -- 层数
	floor =  169,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {276240,1381,18416,18416,18416,18416,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,78630},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2582,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[170] = {
	 -- 层数
	floor =  170,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {279360,1397,18624,18624,18624,18624,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {{2,0.51}},
	 -- 奖励
	reward =  {{1,201,82370},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2594,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[171] = {
	 -- 层数
	floor =  171,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {282480,1412,18832,18832,18832,18832,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,82430},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2606,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[172] = {
	 -- 层数
	floor =  172,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {285600,1428,19040,19040,19040,19040,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,82490},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2617,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[173] = {
	 -- 层数
	floor =  173,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {288720,1444,19248,19248,19248,19248,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,82550},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2629,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[174] = {
	 -- 层数
	floor =  174,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {291840,1459,19456,19456,19456,19456,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,82610},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2641,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[175] = {
	 -- 层数
	floor =  175,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {294960,1475,19664,19664,19664,19664,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {{1,0.54}},
	 -- 奖励
	reward =  {{1,201,82670},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2653,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[176] = {
	 -- 层数
	floor =  176,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {298200,1491,19880,19880,19880,19880,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,82730},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2665,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[177] = {
	 -- 层数
	floor =  177,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {301440,1507,20096,20096,20096,20096,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,82790},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2677,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[178] = {
	 -- 层数
	floor =  178,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {304680,1523,20312,20312,20312,20312,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,82850},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2689,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[179] = {
	 -- 层数
	floor =  179,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {307920,1540,20528,20528,20528,20528,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,82910},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2701,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[180] = {
	 -- 层数
	floor =  180,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {311160,1556,20744,20744,20744,20744,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {{2,0.54}},
	 -- 奖励
	reward =  {{1,201,82970},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2713,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[181] = {
	 -- 层数
	floor =  181,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {314400,1572,20960,20960,20960,20960,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,83030},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2725,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[182] = {
	 -- 层数
	floor =  182,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {317640,1588,21176,21176,21176,21176,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,83090},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2737,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[183] = {
	 -- 层数
	floor =  183,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {321000,1605,21400,21400,21400,21400,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,83150},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2749,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[184] = {
	 -- 层数
	floor =  184,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {324360,1622,21624,21624,21624,21624,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,83210},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2761,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[185] = {
	 -- 层数
	floor =  185,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {327720,1639,21848,21848,21848,21848,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {{1,0.57}},
	 -- 奖励
	reward =  {{1,201,83270},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2773,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[186] = {
	 -- 层数
	floor =  186,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {331080,1655,22072,22072,22072,22072,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,83330},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2784,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[187] = {
	 -- 层数
	floor =  187,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {334440,1672,22296,22296,22296,22296,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,83390},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2796,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[188] = {
	 -- 层数
	floor =  188,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {337800,1689,22520,22520,22520,22520,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,83450},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2808,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[189] = {
	 -- 层数
	floor =  189,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {341160,1706,22744,22744,22744,22744,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,83510},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2820,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[190] = {
	 -- 层数
	floor =  190,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {344640,1723,22976,22976,22976,22976,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {{2,0.57}},
	 -- 奖励
	reward =  {{1,201,83570},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2832,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[191] = {
	 -- 层数
	floor =  191,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {348120,1741,23208,23208,23208,23208,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,83630},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2844,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[192] = {
	 -- 层数
	floor =  192,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {351600,1758,23440,23440,23440,23440,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,83690},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2856,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[193] = {
	 -- 层数
	floor =  193,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {355080,1775,23672,23672,23672,23672,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,83750},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2868,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[194] = {
	 -- 层数
	floor =  194,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {358560,1793,23904,23904,23904,23904,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,83810},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2880,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[195] = {
	 -- 层数
	floor =  195,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {362040,1810,24136,24136,24136,24136,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {{1,0.6}},
	 -- 奖励
	reward =  {{1,201,83870},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2892,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[196] = {
	 -- 层数
	floor =  196,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {365520,1828,24368,24368,24368,24368,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,83930},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2904,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[197] = {
	 -- 层数
	floor =  197,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {369120,1846,24608,24608,24608,24608,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,83990},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2916,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[198] = {
	 -- 层数
	floor =  198,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {372720,1864,24848,24848,24848,24848,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,84050},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2928,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[199] = {
	 -- 层数
	floor =  199,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {413960,2070,27597,27597,27597,27597,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,84110},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2939,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[200] = {
	 -- 层数
	floor =  200,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {379920,1900,25328,25328,25328,25328,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {{2,0.6}},
	 -- 奖励
	reward =  {{1,201,84170},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  2951,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[201] = {
	 -- 层数
	floor =  201,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {383520,1918,25568,25568,25568,25568,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,84230},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  3542,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[202] = {
	 -- 层数
	floor =  202,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {387120,1936,25808,25808,25808,25808,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,84290},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  3566,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[203] = {
	 -- 层数
	floor =  203,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {390720,1954,26048,26048,26048,26048,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,84350},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  3589,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[204] = {
	 -- 层数
	floor =  204,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {394440,1972,26296,26296,26296,26296,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,84410},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  3613,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[205] = {
	 -- 层数
	floor =  205,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {398160,1991,26544,26544,26544,26544,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {{1,0.63}},
	 -- 奖励
	reward =  {{1,201,84470},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  3637,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[206] = {
	 -- 层数
	floor =  206,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {401880,2009,26792,26792,26792,26792,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,84530},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  3661,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[207] = {
	 -- 层数
	floor =  207,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {405600,2028,27040,27040,27040,27040,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,84590},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  3685,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[208] = {
	 -- 层数
	floor =  208,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {409320,2047,27288,27288,27288,27288,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,84650},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  3709,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[209] = {
	 -- 层数
	floor =  209,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {413040,2065,27536,27536,27536,27536,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,84710},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  3732,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[210] = {
	 -- 层数
	floor =  210,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {416760,2084,27784,27784,27784,27784,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {{2,0.63}},
	 -- 奖励
	reward =  {{1,201,84770},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  3756,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[211] = {
	 -- 层数
	floor =  211,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {420600,2103,28040,28040,28040,28040,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,84830},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  3780,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[212] = {
	 -- 层数
	floor =  212,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {424440,2122,28296,28296,28296,28296,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,84890},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  3804,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[213] = {
	 -- 层数
	floor =  213,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {428280,2141,28552,28552,28552,28552,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,84950},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  3828,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[214] = {
	 -- 层数
	floor =  214,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {432120,2161,28808,28808,28808,28808,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,85010},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  3852,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[215] = {
	 -- 层数
	floor =  215,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {435960,2180,29064,29064,29064,29064,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {{1,0.66}},
	 -- 奖励
	reward =  {{1,201,85070},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  3876,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[216] = {
	 -- 层数
	floor =  216,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {439800,2199,29320,29320,29320,29320,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,85130},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  3899,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[217] = {
	 -- 层数
	floor =  217,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {443640,2218,29576,29576,29576,29576,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,85190},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  3923,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[218] = {
	 -- 层数
	floor =  218,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {447600,2238,29840,29840,29840,29840,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,85250},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  3947,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[219] = {
	 -- 层数
	floor =  219,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {451560,2258,30104,30104,30104,30104,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,85310},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  3971,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[220] = {
	 -- 层数
	floor =  220,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {455520,2278,30368,30368,30368,30368,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {{2,0.66}},
	 -- 奖励
	reward =  {{1,201,85370},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  3995,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[221] = {
	 -- 层数
	floor =  221,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {459480,2297,30632,30632,30632,30632,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,85430},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  4019,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[222] = {
	 -- 层数
	floor =  222,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {463440,2317,30896,30896,30896,30896,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,85490},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  4043,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[223] = {
	 -- 层数
	floor =  223,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {467400,2337,31160,31160,31160,31160,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,85550},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  4066,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[224] = {
	 -- 层数
	floor =  224,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {471360,2357,31424,31424,31424,31424,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,85610},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  4090,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[225] = {
	 -- 层数
	floor =  225,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {475440,2377,31696,31696,31696,31696,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {{1,0.69}},
	 -- 奖励
	reward =  {{1,201,85670},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  4114,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[226] = {
	 -- 层数
	floor =  226,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {479520,2398,31968,31968,31968,31968,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,85730},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  4138,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[227] = {
	 -- 层数
	floor =  227,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {483600,2418,32240,32240,32240,32240,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,85800},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  4162,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[228] = {
	 -- 层数
	floor =  228,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {487680,2438,32512,32512,32512,32512,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,85870},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  4186,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[229] = {
	 -- 层数
	floor =  229,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {491760,2459,32784,32784,32784,32784,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,85940},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  4209,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[230] = {
	 -- 层数
	floor =  230,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {495840,2479,33056,33056,33056,33056,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {{2,0.69}},
	 -- 奖励
	reward =  {{1,201,86010},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  4233,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[231] = {
	 -- 层数
	floor =  231,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {499920,2500,33328,33328,33328,33328,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,86080},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  4257,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[232] = {
	 -- 层数
	floor =  232,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {504120,2521,33608,33608,33608,33608,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,86150},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  4281,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[233] = {
	 -- 层数
	floor =  233,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {508320,2542,33888,33888,33888,33888,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,86220},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  4305,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[234] = {
	 -- 层数
	floor =  234,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {512520,2563,34168,34168,34168,34168,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,86290},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  4329,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[235] = {
	 -- 层数
	floor =  235,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {516720,2584,34448,34448,34448,34448,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {{1,0.72}},
	 -- 奖励
	reward =  {{1,201,86360},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  4353,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[236] = {
	 -- 层数
	floor =  236,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {520920,2605,34728,34728,34728,34728,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,86430},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  4376,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[237] = {
	 -- 层数
	floor =  237,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {525120,2626,35008,35008,35008,35008,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,86500},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  4400,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[238] = {
	 -- 层数
	floor =  238,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {529320,2647,35288,35288,35288,35288,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,86570},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  4424,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[239] = {
	 -- 层数
	floor =  239,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {533640,2668,35576,35576,35576,35576,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,86640},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  4448,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[240] = {
	 -- 层数
	floor =  240,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {537960,2690,35864,35864,35864,35864,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {{2,0.72}},
	 -- 奖励
	reward =  {{1,201,86710},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  4472,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[241] = {
	 -- 层数
	floor =  241,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {542280,2711,36152,36152,36152,36152,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,86780},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  4496,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[242] = {
	 -- 层数
	floor =  242,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {546600,2733,36440,36440,36440,36440,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,86850},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  4520,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[243] = {
	 -- 层数
	floor =  243,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {550920,2755,36728,36728,36728,36728,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,86920},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  4543,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[244] = {
	 -- 层数
	floor =  244,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {555240,2776,37016,37016,37016,37016,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,86990},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  4567,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[245] = {
	 -- 层数
	floor =  245,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {559560,2798,37304,37304,37304,37304,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {{1,0.75}},
	 -- 奖励
	reward =  {{1,201,87060},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  4591,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[246] = {
	 -- 层数
	floor =  246,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {564000,2820,37600,37600,37600,37600,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,87130},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  4615,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[247] = {
	 -- 层数
	floor =  247,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {568440,2842,37896,37896,37896,37896,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,87200},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  4639,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[248] = {
	 -- 层数
	floor =  248,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {572880,2864,38192,38192,38192,38192,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,87270},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  4663,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[249] = {
	 -- 层数
	floor =  249,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {629280,3146,41952,41952,41952,41952,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,87340},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  4686,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[250] = {
	 -- 层数
	floor =  250,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {581760,2909,38784,38784,38784,38784,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {{2,0.75}},
	 -- 奖励
	reward =  {{1,201,87410},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  4710,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[251] = {
	 -- 层数
	floor =  251,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {586200,2931,39080,39080,39080,39080,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,87480},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  4734,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[252] = {
	 -- 层数
	floor =  252,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {590640,2953,39376,39376,39376,39376,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,87550},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  4758,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[253] = {
	 -- 层数
	floor =  253,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {595200,2976,39680,39680,39680,39680,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,87620},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  4782,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[254] = {
	 -- 层数
	floor =  254,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {599760,2999,39984,39984,39984,39984,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,87690},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  4806,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[255] = {
	 -- 层数
	floor =  255,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {604320,3022,40288,40288,40288,40288,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,87760},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  4830,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[256] = {
	 -- 层数
	floor =  256,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {608880,3044,40592,40592,40592,40592,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,87830},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  4853,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[257] = {
	 -- 层数
	floor =  257,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {613440,3067,40896,40896,40896,40896,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,87900},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  4877,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[258] = {
	 -- 层数
	floor =  258,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {618000,3090,41200,41200,41200,41200,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,87970},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  4901,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[259] = {
	 -- 层数
	floor =  259,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {622560,3113,41504,41504,41504,41504,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,88040},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  4925,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[260] = {
	 -- 层数
	floor =  260,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {627240,3136,41816,41816,41816,41816,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,88110},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  4949,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[261] = {
	 -- 层数
	floor =  261,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {631920,3160,42128,42128,42128,42128,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,88180},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  4973,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[262] = {
	 -- 层数
	floor =  262,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {636600,3183,42440,42440,42440,42440,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,88250},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  4996,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[263] = {
	 -- 层数
	floor =  263,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {641280,3206,42752,42752,42752,42752,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,88320},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  5020,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[264] = {
	 -- 层数
	floor =  264,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {645960,3230,43064,43064,43064,43064,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,88390},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  5044,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[265] = {
	 -- 层数
	floor =  265,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {650640,3253,43376,43376,43376,43376,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,88460},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  5068,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[266] = {
	 -- 层数
	floor =  266,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {655320,3277,43688,43688,43688,43688,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,88530},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  5092,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[267] = {
	 -- 层数
	floor =  267,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {660120,3301,44008,44008,44008,44008,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,88600},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  5116,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[268] = {
	 -- 层数
	floor =  268,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {664920,3325,44328,44328,44328,44328,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,88670},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  5140,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[269] = {
	 -- 层数
	floor =  269,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {669720,3349,44648,44648,44648,44648,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,88740},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  5163,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[270] = {
	 -- 层数
	floor =  270,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {674520,3373,44968,44968,44968,44968,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,88810},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  5187,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[271] = {
	 -- 层数
	floor =  271,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {679320,3397,45288,45288,45288,45288,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,88880},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  5211,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[272] = {
	 -- 层数
	floor =  272,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {684120,3421,45608,45608,45608,45608,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,88950},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  5235,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[273] = {
	 -- 层数
	floor =  273,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {688920,3445,45928,45928,45928,45928,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,89020},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  5259,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[274] = {
	 -- 层数
	floor =  274,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {693840,3469,46256,46256,46256,46256,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,89090},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  5283,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[275] = {
	 -- 层数
	floor =  275,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {698760,3494,46584,46584,46584,46584,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,89160},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  5307,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[276] = {
	 -- 层数
	floor =  276,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {703680,3518,46912,46912,46912,46912,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,89230},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  5330,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[277] = {
	 -- 层数
	floor =  277,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {708600,3543,47240,47240,47240,47240,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,89300},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  5354,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[278] = {
	 -- 层数
	floor =  278,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {713520,3568,47568,47568,47568,47568,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,89370},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  5378,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[279] = {
	 -- 层数
	floor =  279,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {718440,3592,47896,47896,47896,47896,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,89440},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  5402,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[280] = {
	 -- 层数
	floor =  280,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {723360,3617,48224,48224,48224,48224,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,89510},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  5426,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[281] = {
	 -- 层数
	floor =  281,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {728400,3642,48560,48560,48560,48560,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,89580},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  5450,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[282] = {
	 -- 层数
	floor =  282,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {733440,3667,48896,48896,48896,48896,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,89650},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  5473,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[283] = {
	 -- 层数
	floor =  283,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {738480,3692,49232,49232,49232,49232,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,89720},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  5497,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[284] = {
	 -- 层数
	floor =  284,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {743520,3718,49568,49568,49568,49568,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,89790},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  5521,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[285] = {
	 -- 层数
	floor =  285,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {748560,3743,49904,49904,49904,49904,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,89860},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  5545,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[286] = {
	 -- 层数
	floor =  286,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {753600,3768,50240,50240,50240,50240,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,89930},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  5569,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[287] = {
	 -- 层数
	floor =  287,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {758640,3793,50576,50576,50576,50576,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,90000},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  5593,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[288] = {
	 -- 层数
	floor =  288,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {763800,3819,50920,50920,50920,50920,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,90070},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  5617,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[289] = {
	 -- 层数
	floor =  289,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {768960,3845,51264,51264,51264,51264,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,90140},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  5640,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[290] = {
	 -- 层数
	floor =  290,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {774120,3871,51608,51608,51608,51608,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,90210},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  5664,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[291] = {
	 -- 层数
	floor =  291,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {779280,3896,51952,51952,51952,51952,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,90280},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  5688,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[292] = {
	 -- 层数
	floor =  292,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {784440,3922,52296,52296,52296,52296,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,90350},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  5712,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[293] = {
	 -- 层数
	floor =  293,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {789600,3948,52640,52640,52640,52640,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,90420},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  5736,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[294] = {
	 -- 层数
	floor =  294,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {794760,3974,52984,52984,52984,52984,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,90490},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  5760,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[295] = {
	 -- 层数
	floor =  295,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {800040,4000,53336,53336,53336,53336,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,90560},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  5784,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[296] = {
	 -- 层数
	floor =  296,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {805320,4027,53688,53688,53688,53688,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,90630},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  5807,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[297] = {
	 -- 层数
	floor =  297,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {810600,4053,54040,54040,54040,54040,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,90700},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  5831,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[298] = {
	 -- 层数
	floor =  298,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {815880,4079,54392,54392,54392,54392,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,90770},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  5855,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[299] = {
	 -- 层数
	floor =  299,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {895070,4475,59671,59671,59671,59671,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,90840},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  5879,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[300] = {
	 -- 层数
	floor =  300,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {826330,4132,55089,55089,55089,55089,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {{3,3}},
	 -- 奖励
	reward =  {{1,201,90910},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  5903,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[301] = {
	 -- 层数
	floor =  301,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {831030,4155,55402,55402,55402,55402,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,90980},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  7083,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[302] = {
	 -- 层数
	floor =  302,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {835730,4179,55715,55715,55715,55715,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,91050},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  7131,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[303] = {
	 -- 层数
	floor =  303,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {840420,4202,56028,56028,56028,56028,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,91120},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  7179,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[304] = {
	 -- 层数
	floor =  304,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {845100,4226,56340,56340,56340,56340,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,91190},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  7226,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[305] = {
	 -- 层数
	floor =  305,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {849770,4249,56651,56651,56651,56651,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,91260},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  7274,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[306] = {
	 -- 层数
	floor =  306,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {854430,4272,56962,56962,56962,56962,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,91330},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  7322,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[307] = {
	 -- 层数
	floor =  307,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {859080,4295,57272,57272,57272,57272,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,91400},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  7370,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[308] = {
	 -- 层数
	floor =  308,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {863730,4319,57582,57582,57582,57582,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,91470},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  7417,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[309] = {
	 -- 层数
	floor =  309,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {868480,4342,57899,57899,57899,57899,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,91540},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  7465,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[310] = {
	 -- 层数
	floor =  310,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {873230,4366,58215,58215,58215,58215,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,91610},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  7513,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[311] = {
	 -- 层数
	floor =  311,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {877960,4390,58531,58531,58531,58531,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,91680},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  7560,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[312] = {
	 -- 层数
	floor =  312,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {882690,4413,58846,58846,58846,58846,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,91750},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  7608,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[313] = {
	 -- 层数
	floor =  313,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {887410,4437,59161,59161,59161,59161,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,91820},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  7656,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[314] = {
	 -- 层数
	floor =  314,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {892110,4461,59474,59474,59474,59474,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,91890},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  7703,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[315] = {
	 -- 层数
	floor =  315,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {896810,4484,59787,59787,59787,59787,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,91960},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  7751,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[316] = {
	 -- 层数
	floor =  316,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {901620,4508,60108,60108,60108,60108,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,92030},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  7799,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[317] = {
	 -- 层数
	floor =  317,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {906420,4532,60428,60428,60428,60428,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,92100},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  7847,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[318] = {
	 -- 层数
	floor =  318,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {911210,4556,60747,60747,60747,60747,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,92170},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  7894,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[319] = {
	 -- 层数
	floor =  319,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {915990,4580,61066,61066,61066,61066,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,92240},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  7942,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[320] = {
	 -- 层数
	floor =  320,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {920760,4604,61384,61384,61384,61384,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,92310},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  7990,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[321] = {
	 -- 层数
	floor =  321,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {925520,4628,61701,61701,61701,61701,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,92380},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  8037,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[322] = {
	 -- 层数
	floor =  322,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {930270,4651,62018,62018,62018,62018,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,92450},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  8085,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[323] = {
	 -- 层数
	floor =  323,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {935130,4676,62342,62342,62342,62342,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,92520},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  8133,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[324] = {
	 -- 层数
	floor =  324,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {939980,4700,62665,62665,62665,62665,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,92590},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  8180,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[325] = {
	 -- 层数
	floor =  325,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {944820,4724,62988,62988,62988,62988,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,92660},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  8228,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[326] = {
	 -- 层数
	floor =  326,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {949650,4748,63310,63310,63310,63310,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,92730},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  8276,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[327] = {
	 -- 层数
	floor =  327,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {954480,4772,63632,63632,63632,63632,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,92800},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  8324,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[328] = {
	 -- 层数
	floor =  328,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {959290,4796,63953,63953,63953,63953,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,92870},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  8371,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[329] = {
	 -- 层数
	floor =  329,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {964090,4820,64273,64273,64273,64273,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,92940},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  8419,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[330] = {
	 -- 层数
	floor =  330,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {969000,4845,64600,64600,64600,64600,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,93010},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  8467,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[331] = {
	 -- 层数
	floor =  331,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {973900,4870,64927,64927,64927,64927,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,93080},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  8514,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[332] = {
	 -- 层数
	floor =  332,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {978790,4894,65253,65253,65253,65253,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,93150},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  8562,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[333] = {
	 -- 层数
	floor =  333,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {983670,4918,65578,65578,65578,65578,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,93220},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  8610,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[334] = {
	 -- 层数
	floor =  334,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {988540,4943,65903,65903,65903,65903,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,93290},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  8657,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[335] = {
	 -- 层数
	floor =  335,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {993400,4967,66227,66227,66227,66227,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,93360},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  8705,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[336] = {
	 -- 层数
	floor =  336,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {998250,4991,66550,66550,66550,66550,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,93430},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  8753,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[337] = {
	 -- 层数
	floor =  337,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1003210,5016,66881,66881,66881,66881,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,93500},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  8801,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[338] = {
	 -- 层数
	floor =  338,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1008160,5041,67211,67211,67211,67211,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,93570},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  8848,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[339] = {
	 -- 层数
	floor =  339,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1013090,5065,67539,67539,67539,67539,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,93640},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  8896,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[340] = {
	 -- 层数
	floor =  340,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {1018020,5090,67868,67868,67868,67868,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,93710},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  8944,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[341] = {
	 -- 层数
	floor =  341,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1022940,5115,68196,68196,68196,68196,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,93780},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  8991,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[342] = {
	 -- 层数
	floor =  342,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1027850,5139,68523,68523,68523,68523,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,93850},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  9039,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[343] = {
	 -- 层数
	floor =  343,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1032740,5164,68849,68849,68849,68849,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,93920},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  9087,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[344] = {
	 -- 层数
	floor =  344,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1037750,5189,69183,69183,69183,69183,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,93990},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  9134,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[345] = {
	 -- 层数
	floor =  345,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {1042740,5214,69516,69516,69516,69516,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,94060},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  9182,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[346] = {
	 -- 层数
	floor =  346,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1047720,5239,69848,69848,69848,69848,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,94130},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  9230,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[347] = {
	 -- 层数
	floor =  347,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1052690,5263,70179,70179,70179,70179,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,94200},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  9277,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[348] = {
	 -- 层数
	floor =  348,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1057660,5288,70511,70511,70511,70511,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,94270},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  9325,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[349] = {
	 -- 层数
	floor =  349,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1158250,5791,77217,77217,77217,77217,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,94340},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  9373,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[350] = {
	 -- 层数
	floor =  350,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {1067550,5338,71170,71170,71170,71170,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,94410},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  9421,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[351] = {
	 -- 层数
	floor =  351,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1072600,5363,71507,71507,71507,71507,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,94480},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  9468,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[352] = {
	 -- 层数
	floor =  352,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1077630,5388,71842,71842,71842,71842,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,94550},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  9516,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[353] = {
	 -- 层数
	floor =  353,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1082660,5413,72177,72177,72177,72177,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,94620},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  9564,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[354] = {
	 -- 层数
	floor =  354,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1087670,5438,72511,72511,72511,72511,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,94690},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  9611,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[355] = {
	 -- 层数
	floor =  355,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {1092680,5463,72845,72845,72845,72845,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,94760},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  9659,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[356] = {
	 -- 层数
	floor =  356,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1097670,5488,73178,73178,73178,73178,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,94830},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  9707,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[357] = {
	 -- 层数
	floor =  357,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1102660,5513,73511,73511,73511,73511,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,94900},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  9754,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[358] = {
	 -- 层数
	floor =  358,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1107740,5539,73849,73849,73849,73849,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,94970},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  9802,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[359] = {
	 -- 层数
	floor =  359,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1112820,5564,74188,74188,74188,74188,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,95040},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  9850,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[360] = {
	 -- 层数
	floor =  360,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {1117890,5589,74526,74526,74526,74526,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,95110},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  9898,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[361] = {
	 -- 层数
	floor =  361,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1122950,5615,74863,74863,74863,74863,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,95180},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  9945,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[362] = {
	 -- 层数
	floor =  362,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1127990,5640,75199,75199,75199,75199,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,95250},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  9993,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[363] = {
	 -- 层数
	floor =  363,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1133030,5665,75535,75535,75535,75535,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,95320},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  10041,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[364] = {
	 -- 层数
	floor =  364,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1138050,5690,75870,75870,75870,75870,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,95390},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  10088,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[365] = {
	 -- 层数
	floor =  365,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {1143180,5716,76212,76212,76212,76212,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,95460},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  10136,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[366] = {
	 -- 层数
	floor =  366,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1148290,5741,76553,76553,76553,76553,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,95530},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  10184,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[367] = {
	 -- 层数
	floor =  367,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1153400,5767,76893,76893,76893,76893,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,95600},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  10231,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[368] = {
	 -- 层数
	floor =  368,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1158490,5792,77233,77233,77233,77233,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,95670},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  10279,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[369] = {
	 -- 层数
	floor =  369,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1163580,5818,77572,77572,77572,77572,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,95740},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  10327,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[370] = {
	 -- 层数
	floor =  370,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {1168650,5843,77910,77910,77910,77910,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,95810},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  10375,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[371] = {
	 -- 层数
	floor =  371,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1173710,5869,78247,78247,78247,78247,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,95880},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  10422,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[372] = {
	 -- 层数
	floor =  372,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1178880,5894,78592,78592,78592,78592,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,95950},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  10470,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[373] = {
	 -- 层数
	floor =  373,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1184030,5920,78935,78935,78935,78935,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,96020},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  10518,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[374] = {
	 -- 层数
	floor =  374,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1189170,5946,79278,79278,79278,79278,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,96090},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  10565,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[375] = {
	 -- 层数
	floor =  375,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {1194300,5972,79620,79620,79620,79620,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,96160},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  10613,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[376] = {
	 -- 层数
	floor =  376,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1199430,5997,79962,79962,79962,79962,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,96230},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  10661,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[377] = {
	 -- 层数
	floor =  377,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1204530,6023,80302,80302,80302,80302,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,96300},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  10708,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[378] = {
	 -- 层数
	floor =  378,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1209630,6048,80642,80642,80642,80642,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,96370},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  10756,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[379] = {
	 -- 层数
	floor =  379,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1214830,6074,80989,80989,80989,80989,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,96440},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  10804,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[380] = {
	 -- 层数
	floor =  380,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {1220020,6100,81335,81335,81335,81335,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,96510},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  10852,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[381] = {
	 -- 层数
	floor =  381,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1225200,6126,81680,81680,81680,81680,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,96580},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  10899,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[382] = {
	 -- 层数
	floor =  382,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1230360,6152,82024,82024,82024,82024,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,96650},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  10947,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[383] = {
	 -- 层数
	floor =  383,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1235520,6178,82368,82368,82368,82368,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,96720},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  10995,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[384] = {
	 -- 层数
	floor =  384,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1240660,6203,82711,82711,82711,82711,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,96790},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  11042,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[385] = {
	 -- 层数
	floor =  385,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {1245790,6229,83053,83053,83053,83053,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,96860},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  11090,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[386] = {
	 -- 层数
	floor =  386,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1251030,6255,83402,83402,83402,83402,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,96930},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  11138,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[387] = {
	 -- 层数
	floor =  387,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1256250,6281,83750,83750,83750,83750,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,97000},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  11185,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[388] = {
	 -- 层数
	floor =  388,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1261460,6307,84097,84097,84097,84097,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,97070},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  11233,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[389] = {
	 -- 层数
	floor =  389,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1266660,6333,84444,84444,84444,84444,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,97140},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  11281,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[390] = {
	 -- 层数
	floor =  390,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {1271840,6359,84789,84789,84789,84789,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,97210},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  11329,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[391] = {
	 -- 层数
	floor =  391,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1277020,6385,85135,85135,85135,85135,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,97280},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  11376,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[392] = {
	 -- 层数
	floor =  392,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1282180,6411,85479,85479,85479,85479,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,97350},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  11424,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[393] = {
	 -- 层数
	floor =  393,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1287450,6437,85830,85830,85830,85830,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,97420},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  11472,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[394] = {
	 -- 层数
	floor =  394,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1292700,6464,86180,86180,86180,86180,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,97490},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  11519,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[395] = {
	 -- 层数
	floor =  395,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {1297940,6490,86529,86529,86529,86529,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,97560},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  11567,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[396] = {
	 -- 层数
	floor =  396,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1303170,6516,86878,86878,86878,86878,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,97630},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  11615,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[397] = {
	 -- 层数
	floor =  397,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1308380,6542,87225,87225,87225,87225,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,97700},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  11662,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[398] = {
	 -- 层数
	floor =  398,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1313590,6568,87573,87573,87573,87573,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,97770},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  11710,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[399] = {
	 -- 层数
	floor =  399,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1437480,7187,95832,95832,95832,95832,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,97840},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  11758,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[400] = {
	 -- 层数
	floor =  400,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {1324100,6621,88273,88273,88273,88273,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,97910},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  11806,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[401] = {
	 -- 层数
	floor =  401,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1329360,6647,88624,88624,88624,88624,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,97980},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  14167,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[402] = {
	 -- 层数
	floor =  402,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1334620,6673,88975,88975,88975,88975,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,98050},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  14262,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[403] = {
	 -- 层数
	floor =  403,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1339880,6699,89325,89325,89325,89325,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,98120},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  14357,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[404] = {
	 -- 层数
	floor =  404,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1345130,6726,89675,89675,89675,89675,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,98190},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  14453,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[405] = {
	 -- 层数
	floor =  405,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {1350360,6752,90024,90024,90024,90024,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,98260},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  14548,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[406] = {
	 -- 层数
	floor =  406,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1355580,6778,90372,90372,90372,90372,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,98330},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  14644,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[407] = {
	 -- 层数
	floor =  407,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1360900,6805,90727,90727,90727,90727,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,98400},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  14739,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[408] = {
	 -- 层数
	floor =  408,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1366210,6831,91081,91081,91081,91081,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,98470},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  14834,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[409] = {
	 -- 层数
	floor =  409,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1371500,6858,91433,91433,91433,91433,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,98540},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  14930,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[410] = {
	 -- 层数
	floor =  410,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {1376780,6884,91785,91785,91785,91785,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,98610},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  15025,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[411] = {
	 -- 层数
	floor =  411,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1382050,6910,92137,92137,92137,92137,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,98680},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  15121,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[412] = {
	 -- 层数
	floor =  412,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1387310,6937,92487,92487,92487,92487,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,98750},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  15216,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[413] = {
	 -- 层数
	floor =  413,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1392560,6963,92837,92837,92837,92837,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,98820},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  15311,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[414] = {
	 -- 层数
	floor =  414,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1397900,6990,93193,93193,93193,93193,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,98890},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  15407,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[415] = {
	 -- 层数
	floor =  415,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {1403240,7016,93549,93549,93549,93549,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,98960},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  15502,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[416] = {
	 -- 层数
	floor =  416,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1408550,7043,93903,93903,93903,93903,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,99030},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  15598,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[417] = {
	 -- 层数
	floor =  417,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1413860,7069,94257,94257,94257,94257,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,99100},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  15693,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[418] = {
	 -- 层数
	floor =  418,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1419160,7096,94611,94611,94611,94611,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,99170},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  15788,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[419] = {
	 -- 层数
	floor =  419,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1424440,7122,94963,94963,94963,94963,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,99240},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  15884,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[420] = {
	 -- 层数
	floor =  420,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {1429710,7149,95314,95314,95314,95314,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,99310},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  15979,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[421] = {
	 -- 层数
	floor =  421,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1435070,7175,95671,95671,95671,95671,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,99380},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  16075,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[422] = {
	 -- 层数
	floor =  422,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1440430,7202,96029,96029,96029,96029,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,99450},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  16170,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[423] = {
	 -- 层数
	floor =  423,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1445770,7229,96385,96385,96385,96385,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,99520},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  16265,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[424] = {
	 -- 层数
	floor =  424,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1451100,7256,96740,96740,96740,96740,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,99590},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  16361,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[425] = {
	 -- 层数
	floor =  425,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {1456410,7282,97094,97094,97094,97094,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,99660},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  16456,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[426] = {
	 -- 层数
	floor =  426,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1461720,7309,97448,97448,97448,97448,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,99730},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  16552,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[427] = {
	 -- 层数
	floor =  427,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1467010,7335,97801,97801,97801,97801,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,99800},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  16647,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[428] = {
	 -- 层数
	floor =  428,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1472400,7362,98160,98160,98160,98160,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,99870},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  16742,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[429] = {
	 -- 层数
	floor =  429,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1477770,7389,98518,98518,98518,98518,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,99940},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  16838,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[430] = {
	 -- 层数
	floor =  430,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {1483130,7416,98875,98875,98875,98875,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,100010},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  16933,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[431] = {
	 -- 层数
	floor =  431,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1488480,7442,99232,99232,99232,99232,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,100090},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  17029,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[432] = {
	 -- 层数
	floor =  432,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1493820,7469,99588,99588,99588,99588,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,100170},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  17124,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[433] = {
	 -- 层数
	floor =  433,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1499140,7496,99943,99943,99943,99943,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,100250},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  17219,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[434] = {
	 -- 层数
	floor =  434,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1504450,7522,100297,100297,100297,100297,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,100330},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  17315,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[435] = {
	 -- 层数
	floor =  435,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {1509860,7549,100657,100657,100657,100657,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,100410},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  17410,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[436] = {
	 -- 层数
	floor =  436,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1515250,7576,101017,101017,101017,101017,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,100490},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  17506,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[437] = {
	 -- 层数
	floor =  437,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1520630,7603,101375,101375,101375,101375,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,100570},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  17601,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[438] = {
	 -- 层数
	floor =  438,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1525990,7630,101733,101733,101733,101733,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,100650},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  17696,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[439] = {
	 -- 层数
	floor =  439,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1531350,7657,102090,102090,102090,102090,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,100730},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  17792,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[440] = {
	 -- 层数
	floor =  440,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {1536690,7683,102446,102446,102446,102446,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,100810},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  17887,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[441] = {
	 -- 层数
	floor =  441,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1542010,7710,102801,102801,102801,102801,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,100890},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  17983,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[442] = {
	 -- 层数
	floor =  442,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1547440,7737,103163,103163,103163,103163,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,100970},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  18078,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[443] = {
	 -- 层数
	floor =  443,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1552840,7764,103523,103523,103523,103523,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,101050},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  18173,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[444] = {
	 -- 层数
	floor =  444,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1558240,7791,103883,103883,103883,103883,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,101130},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  18269,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[445] = {
	 -- 层数
	floor =  445,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {1563620,7818,104241,104241,104241,104241,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,101210},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  18364,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[446] = {
	 -- 层数
	floor =  446,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1568990,7845,104599,104599,104599,104599,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,101290},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  18460,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[447] = {
	 -- 层数
	floor =  447,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1574350,7872,104957,104957,104957,104957,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,101370},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  18555,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[448] = {
	 -- 层数
	floor =  448,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1579690,7898,105313,105313,105313,105313,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,101450},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  18650,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[449] = {
	 -- 层数
	floor =  449,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1648530,8243,109902,109902,109902,109902,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,101530},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  18746,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[450] = {
	 -- 层数
	floor =  450,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {1590540,7953,106036,106036,106036,106036,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,101610},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  18841,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[451] = {
	 -- 层数
	floor =  451,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1595950,7980,106397,106397,106397,106397,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,101690},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  18937,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[452] = {
	 -- 层数
	floor =  452,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1601350,8007,106757,106757,106757,106757,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,101770},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  19032,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[453] = {
	 -- 层数
	floor =  453,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1606730,8034,107115,107115,107115,107115,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,101850},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  19127,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[454] = {
	 -- 层数
	floor =  454,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1612100,8061,107473,107473,107473,107473,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,101930},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  19223,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[455] = {
	 -- 层数
	floor =  455,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {1617460,8087,107831,107831,107831,107831,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,102010},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  19318,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[456] = {
	 -- 层数
	floor =  456,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1622900,8115,108193,108193,108193,108193,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,102090},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  19414,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[457] = {
	 -- 层数
	floor =  457,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1628340,8142,108556,108556,108556,108556,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,102170},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  19509,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[458] = {
	 -- 层数
	floor =  458,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1633760,8169,108917,108917,108917,108917,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,102250},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  19604,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[459] = {
	 -- 层数
	floor =  459,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1639160,8196,109277,109277,109277,109277,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,102330},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  19700,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[460] = {
	 -- 层数
	floor =  460,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {1644560,8223,109637,109637,109637,109637,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,102410},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  19795,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[461] = {
	 -- 层数
	floor =  461,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1649940,8250,109996,109996,109996,109996,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,102490},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  19891,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[462] = {
	 -- 层数
	floor =  462,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1655300,8277,110353,110353,110353,110353,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,102570},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  19986,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[463] = {
	 -- 层数
	floor =  463,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1660760,8304,110717,110717,110717,110717,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,102650},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  20081,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[464] = {
	 -- 层数
	floor =  464,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1666200,8331,111080,111080,111080,111080,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,102730},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  20177,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[465] = {
	 -- 层数
	floor =  465,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {1671630,8358,111442,111442,111442,111442,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,102810},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  20272,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[466] = {
	 -- 层数
	floor =  466,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1677050,8385,111803,111803,111803,111803,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,102890},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  20368,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[467] = {
	 -- 层数
	floor =  467,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1682450,8412,112163,112163,112163,112163,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,102970},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  20463,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[468] = {
	 -- 层数
	floor =  468,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1687840,8439,112523,112523,112523,112523,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,103050},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  20558,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[469] = {
	 -- 层数
	floor =  469,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1693220,8466,112881,112881,112881,112881,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,103130},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  20654,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[470] = {
	 -- 层数
	floor =  470,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {1698680,8493,113245,113245,113245,113245,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,103210},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  20749,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[471] = {
	 -- 层数
	floor =  471,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1704130,8521,113609,113609,113609,113609,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,103290},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  20845,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[472] = {
	 -- 层数
	floor =  472,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1709570,8548,113971,113971,113971,113971,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,103370},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  20940,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[473] = {
	 -- 层数
	floor =  473,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1714990,8575,114333,114333,114333,114333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,103450},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  21035,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[474] = {
	 -- 层数
	floor =  474,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1720400,8602,114693,114693,114693,114693,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,103530},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  21131,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[475] = {
	 -- 层数
	floor =  475,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {1725800,8629,115053,115053,115053,115053,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,103610},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  21226,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[476] = {
	 -- 层数
	floor =  476,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1731180,8656,115412,115412,115412,115412,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,103690},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  21322,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[477] = {
	 -- 层数
	floor =  477,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1736650,8683,115777,115777,115777,115777,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,103770},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  21417,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[478] = {
	 -- 层数
	floor =  478,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1742110,8711,116141,116141,116141,116141,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,103850},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  21512,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[479] = {
	 -- 层数
	floor =  479,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1747550,8738,116503,116503,116503,116503,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,103930},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  21608,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[480] = {
	 -- 层数
	floor =  480,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {1752980,8765,116865,116865,116865,116865,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,104010},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  21703,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[481] = {
	 -- 层数
	floor =  481,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1758390,8792,117226,117226,117226,117226,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,104090},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  21799,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[482] = {
	 -- 层数
	floor =  482,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1763790,8819,117586,117586,117586,117586,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,104170},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  21894,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[483] = {
	 -- 层数
	floor =  483,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1769180,8846,117945,117945,117945,117945,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,104250},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  21989,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[484] = {
	 -- 层数
	floor =  484,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1774650,8873,118310,118310,118310,118310,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,104330},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  22085,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[485] = {
	 -- 层数
	floor =  485,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {1780110,8901,118674,118674,118674,118674,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,104410},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  22180,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[486] = {
	 -- 层数
	floor =  486,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1785560,8928,119037,119037,119037,119037,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,104490},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  22276,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[487] = {
	 -- 层数
	floor =  487,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1790990,8955,119399,119399,119399,119399,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,104570},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  22371,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[488] = {
	 -- 层数
	floor =  488,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1796410,8982,119761,119761,119761,119761,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,104650},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  22466,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[489] = {
	 -- 层数
	floor =  489,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1801810,9009,120121,120121,120121,120121,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,104730},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  22562,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[490] = {
	 -- 层数
	floor =  490,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {1807200,9036,120480,120480,120480,120480,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,104810},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  22657,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[491] = {
	 -- 层数
	floor =  491,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1812670,9063,120845,120845,120845,120845,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,104890},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  22753,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[492] = {
	 -- 层数
	floor =  492,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1818130,9091,121209,121209,121209,121209,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,104970},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  22848,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[493] = {
	 -- 层数
	floor =  493,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1823580,9118,121572,121572,121572,121572,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,105050},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  22943,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[494] = {
	 -- 层数
	floor =  494,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1829010,9145,121934,121934,121934,121934,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,105130},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  23039,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[495] = {
	 -- 层数
	floor =  495,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {1834430,9172,122295,122295,122295,122295,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,105210},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  23134,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[496] = {
	 -- 层数
	floor =  496,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1839830,9199,122655,122655,122655,122655,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,105290},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  23230,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[497] = {
	 -- 层数
	floor =  497,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1845220,9226,123015,123015,123015,123015,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,105370},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  23325,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[498] = {
	 -- 层数
	floor =  498,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1850700,9254,123380,123380,123380,123380,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,105450},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  23420,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[499] = {
	 -- 层数
	floor =  499,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2041780,10209,136119,136119,136119,136119,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,105530},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  23516,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[500] = {
	 -- 层数
	floor =  500,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {1861400,9307,124093,124093,124093,124093,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,105610},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  23611,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[501] = {
	 -- 层数
	floor =  501,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1868900,9345,124593,124593,124593,124593,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,105690},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  28333,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[502] = {
	 -- 层数
	floor =  502,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1876400,9382,125093,125093,125093,125093,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,105770},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  28524,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[503] = {
	 -- 层数
	floor =  503,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1884100,9421,125607,125607,125607,125607,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,105850},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  28715,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[504] = {
	 -- 层数
	floor =  504,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1892000,9460,126133,126133,126133,126133,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,105930},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  28906,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[505] = {
	 -- 层数
	floor =  505,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {1900100,9501,126673,126673,126673,126673,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,106010},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  29097,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[506] = {
	 -- 层数
	floor =  506,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1908400,9542,127227,127227,127227,127227,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,106090},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  29287,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[507] = {
	 -- 层数
	floor =  507,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1916900,9585,127793,127793,127793,127793,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,106170},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  29478,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[508] = {
	 -- 层数
	floor =  508,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1925600,9628,128373,128373,128373,128373,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,106250},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  29669,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[509] = {
	 -- 层数
	floor =  509,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1934500,9673,128967,128967,128967,128967,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,106330},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  29860,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[510] = {
	 -- 层数
	floor =  510,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {1943600,9718,129573,129573,129573,129573,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,106410},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  30051,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[511] = {
	 -- 层数
	floor =  511,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1952900,9765,130193,130193,130193,130193,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,106490},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  30241,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[512] = {
	 -- 层数
	floor =  512,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1962400,9812,130827,130827,130827,130827,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,106570},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  30432,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[513] = {
	 -- 层数
	floor =  513,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1972100,9861,131473,131473,131473,131473,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,106650},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  30623,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[514] = {
	 -- 层数
	floor =  514,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1982000,9910,132133,132133,132133,132133,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,106730},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  30814,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[515] = {
	 -- 层数
	floor =  515,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {1992100,9961,132807,132807,132807,132807,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,106810},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  31004,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[516] = {
	 -- 层数
	floor =  516,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2002400,10012,133493,133493,133493,133493,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,106890},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  31195,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[517] = {
	 -- 层数
	floor =  517,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2012900,10065,134193,134193,134193,134193,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,106970},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  31386,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[518] = {
	 -- 层数
	floor =  518,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2023600,10118,134907,134907,134907,134907,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,107050},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  31577,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[519] = {
	 -- 层数
	floor =  519,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2034500,10173,135633,135633,135633,135633,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,107130},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  31768,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[520] = {
	 -- 层数
	floor =  520,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {2045600,10228,136373,136373,136373,136373,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,107210},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  31958,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[521] = {
	 -- 层数
	floor =  521,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2056900,10285,137127,137127,137127,137127,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,107290},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  32149,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[522] = {
	 -- 层数
	floor =  522,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2068400,10342,137893,137893,137893,137893,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,107370},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  32340,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[523] = {
	 -- 层数
	floor =  523,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2080100,10401,138673,138673,138673,138673,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,107450},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  32531,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[524] = {
	 -- 层数
	floor =  524,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2092000,10460,139467,139467,139467,139467,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,107530},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  32722,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[525] = {
	 -- 层数
	floor =  525,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {2104100,10521,140273,140273,140273,140273,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,107610},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  32912,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[526] = {
	 -- 层数
	floor =  526,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2116400,10582,141093,141093,141093,141093,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,107690},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  33103,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[527] = {
	 -- 层数
	floor =  527,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2128900,10645,141927,141927,141927,141927,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,107770},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  33294,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[528] = {
	 -- 层数
	floor =  528,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2141600,10708,142773,142773,142773,142773,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,107850},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  33485,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[529] = {
	 -- 层数
	floor =  529,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2154500,10773,143633,143633,143633,143633,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,107930},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  33676,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[530] = {
	 -- 层数
	floor =  530,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {2167600,10838,144507,144507,144507,144507,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,108010},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  33866,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[531] = {
	 -- 层数
	floor =  531,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2180900,10905,145393,145393,145393,145393,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,108090},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  34057,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[532] = {
	 -- 层数
	floor =  532,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2194400,10972,146293,146293,146293,146293,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,108170},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  34248,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[533] = {
	 -- 层数
	floor =  533,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2208100,11041,147207,147207,147207,147207,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,108250},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  34439,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[534] = {
	 -- 层数
	floor =  534,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2222000,11110,148133,148133,148133,148133,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,108330},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  34630,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[535] = {
	 -- 层数
	floor =  535,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {2236100,11181,149073,149073,149073,149073,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,108410},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  34820,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[536] = {
	 -- 层数
	floor =  536,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2250400,11252,150027,150027,150027,150027,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,108490},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  35011,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[537] = {
	 -- 层数
	floor =  537,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2264900,11325,150993,150993,150993,150993,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,108570},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  35202,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[538] = {
	 -- 层数
	floor =  538,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2279600,11398,151973,151973,151973,151973,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,108650},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  35393,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[539] = {
	 -- 层数
	floor =  539,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2294500,11473,152967,152967,152967,152967,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,108730},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  35584,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[540] = {
	 -- 层数
	floor =  540,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {2309600,11548,153973,153973,153973,153973,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,108810},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  35774,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[541] = {
	 -- 层数
	floor =  541,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2324900,11625,154993,154993,154993,154993,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,108890},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  35965,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[542] = {
	 -- 层数
	floor =  542,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2340400,11702,156027,156027,156027,156027,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,108970},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  36156,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[543] = {
	 -- 层数
	floor =  543,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2356100,11781,157073,157073,157073,157073,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,109050},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  36347,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[544] = {
	 -- 层数
	floor =  544,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2372000,11860,158133,158133,158133,158133,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,109130},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  36538,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[545] = {
	 -- 层数
	floor =  545,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {2388100,11941,159207,159207,159207,159207,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,109210},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  36728,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[546] = {
	 -- 层数
	floor =  546,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2404400,12022,160293,160293,160293,160293,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,109290},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  36919,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[547] = {
	 -- 层数
	floor =  547,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2420900,12105,161393,161393,161393,161393,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,109370},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  37110,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[548] = {
	 -- 层数
	floor =  548,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2437600,12188,162507,162507,162507,162507,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,109450},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  37301,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[549] = {
	 -- 层数
	floor =  549,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2650860,13254,176724,176724,176724,176724,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,109530},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  37492,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[550] = {
	 -- 层数
	floor =  550,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {2471600,12358,164773,164773,164773,164773,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,109610},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  37682,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[551] = {
	 -- 层数
	floor =  551,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2488900,12445,165927,165927,165927,165927,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,109690},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  37873,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[552] = {
	 -- 层数
	floor =  552,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2506400,12532,167093,167093,167093,167093,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,109770},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  38064,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[553] = {
	 -- 层数
	floor =  553,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2524100,12621,168273,168273,168273,168273,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,109850},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  38255,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[554] = {
	 -- 层数
	floor =  554,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2542000,12710,169467,169467,169467,169467,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,109930},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  38446,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[555] = {
	 -- 层数
	floor =  555,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {2560100,12801,170673,170673,170673,170673,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,110010},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  38636,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[556] = {
	 -- 层数
	floor =  556,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2578400,12892,171893,171893,171893,171893,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,110090},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  38827,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[557] = {
	 -- 层数
	floor =  557,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2596900,12985,173127,173127,173127,173127,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,110170},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  39018,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[558] = {
	 -- 层数
	floor =  558,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2615600,13078,174373,174373,174373,174373,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,110250},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  39209,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[559] = {
	 -- 层数
	floor =  559,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2634500,13173,175633,175633,175633,175633,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,110330},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  39400,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[560] = {
	 -- 层数
	floor =  560,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {2653600,13268,176907,176907,176907,176907,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,110410},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  39590,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[561] = {
	 -- 层数
	floor =  561,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2672900,13365,178193,178193,178193,178193,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,110490},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  39781,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[562] = {
	 -- 层数
	floor =  562,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2692400,13462,179493,179493,179493,179493,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,110570},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  39972,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[563] = {
	 -- 层数
	floor =  563,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2712100,13561,180807,180807,180807,180807,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,110650},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  40163,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[564] = {
	 -- 层数
	floor =  564,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2732000,13660,182133,182133,182133,182133,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,110730},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  40354,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[565] = {
	 -- 层数
	floor =  565,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {2752100,13761,183473,183473,183473,183473,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,110810},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  40544,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[566] = {
	 -- 层数
	floor =  566,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2772400,13862,184827,184827,184827,184827,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,110890},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  40735,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[567] = {
	 -- 层数
	floor =  567,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2792900,13965,186193,186193,186193,186193,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,110970},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  40926,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[568] = {
	 -- 层数
	floor =  568,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2813600,14068,187573,187573,187573,187573,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,111050},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  41117,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[569] = {
	 -- 层数
	floor =  569,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2834500,14173,188967,188967,188967,188967,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,111130},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  41308,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[570] = {
	 -- 层数
	floor =  570,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {2855600,14278,190373,190373,190373,190373,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,111210},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  41498,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[571] = {
	 -- 层数
	floor =  571,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2876900,14385,191793,191793,191793,191793,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,111290},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  41689,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[572] = {
	 -- 层数
	floor =  572,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2898400,14492,193227,193227,193227,193227,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,111370},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  41880,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[573] = {
	 -- 层数
	floor =  573,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2920100,14601,194673,194673,194673,194673,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,111450},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  42071,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[574] = {
	 -- 层数
	floor =  574,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2942000,14710,196133,196133,196133,196133,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,111530},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  42262,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[575] = {
	 -- 层数
	floor =  575,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {2964100,14821,197607,197607,197607,197607,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,111610},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  42452,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[576] = {
	 -- 层数
	floor =  576,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2986400,14932,199093,199093,199093,199093,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,111690},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  42643,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[577] = {
	 -- 层数
	floor =  577,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {3008900,15045,200593,200593,200593,200593,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,111770},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  42834,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[578] = {
	 -- 层数
	floor =  578,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {3031600,15158,202107,202107,202107,202107,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,111850},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  43025,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[579] = {
	 -- 层数
	floor =  579,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {3054500,15273,203633,203633,203633,203633,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,111930},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  43215,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[580] = {
	 -- 层数
	floor =  580,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {3077600,15388,205173,205173,205173,205173,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,112010},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  43406,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[581] = {
	 -- 层数
	floor =  581,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {3100900,15505,206727,206727,206727,206727,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,112090},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  43597,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[582] = {
	 -- 层数
	floor =  582,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {3124400,15622,208293,208293,208293,208293,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,112170},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  43788,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[583] = {
	 -- 层数
	floor =  583,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {3148100,15741,209873,209873,209873,209873,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,112250},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  43979,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[584] = {
	 -- 层数
	floor =  584,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {3172000,15860,211467,211467,211467,211467,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,112330},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  44169,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[585] = {
	 -- 层数
	floor =  585,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {3196100,15981,213073,213073,213073,213073,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,112410},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  44360,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[586] = {
	 -- 层数
	floor =  586,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {3220400,16102,214693,214693,214693,214693,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,112490},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  44551,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[587] = {
	 -- 层数
	floor =  587,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {3244900,16225,216327,216327,216327,216327,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,112570},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  44742,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[588] = {
	 -- 层数
	floor =  588,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {3269600,16348,217973,217973,217973,217973,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,112650},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  44933,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[589] = {
	 -- 层数
	floor =  589,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {3294500,16473,219633,219633,219633,219633,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,112730},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  45123,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[590] = {
	 -- 层数
	floor =  590,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {3319600,16598,221307,221307,221307,221307,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,112810},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  45314,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[591] = {
	 -- 层数
	floor =  591,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {3344900,16725,222993,222993,222993,222993,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,112890},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  45505,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[592] = {
	 -- 层数
	floor =  592,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {3370400,16852,224693,224693,224693,224693,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,112970},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  45696,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[593] = {
	 -- 层数
	floor =  593,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {3396100,16981,226407,226407,226407,226407,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,113050},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  45887,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[594] = {
	 -- 层数
	floor =  594,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {3422000,17110,228133,228133,228133,228133,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,113130},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  46077,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[595] = {
	 -- 层数
	floor =  595,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {3448100,17241,229873,229873,229873,229873,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,113210},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  46268,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[596] = {
	 -- 层数
	floor =  596,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {3474400,17372,231627,231627,231627,231627,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,113290},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  46459,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[597] = {
	 -- 层数
	floor =  597,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {3500900,17505,233393,233393,233393,233393,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,113370},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  46650,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[598] = {
	 -- 层数
	floor =  598,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {3527600,17638,235173,235173,235173,235173,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,113450},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  46841,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[599] = {
	 -- 层数
	floor =  599,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {4158770,20794,277251,277251,277251,277251,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,113530},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  47031,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[600] = {
	 -- 层数
	floor =  600,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {3581400,17907,238760,238760,238760,238760,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {{3,4}},
	 -- 奖励
	reward =  {{1,201,113610},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  47222,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[601] = {
	 -- 层数
	floor =  601,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {3608900,18045,240593,240593,240593,240593,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,113690},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  56667,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[602] = {
	 -- 层数
	floor =  602,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {3636400,18182,242427,242427,242427,242427,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,113770},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  57048,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[603] = {
	 -- 层数
	floor =  603,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {3664100,18321,244273,244273,244273,244273,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,113850},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  57430,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[604] = {
	 -- 层数
	floor =  604,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {3692000,18460,246133,246133,246133,246133,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,113930},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  57811,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[605] = {
	 -- 层数
	floor =  605,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {3720100,18601,248007,248007,248007,248007,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,114010},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  58193,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[606] = {
	 -- 层数
	floor =  606,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {3748400,18742,249893,249893,249893,249893,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,114090},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  58575,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[607] = {
	 -- 层数
	floor =  607,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {3776900,18885,251793,251793,251793,251793,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,114170},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  58956,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[608] = {
	 -- 层数
	floor =  608,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {3805600,19028,253707,253707,253707,253707,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,114250},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  59338,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[609] = {
	 -- 层数
	floor =  609,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {3834500,19173,255633,255633,255633,255633,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,114330},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  59719,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[610] = {
	 -- 层数
	floor =  610,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {3863600,19318,257573,257573,257573,257573,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,114420},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  60101,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[611] = {
	 -- 层数
	floor =  611,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {3892900,19465,259527,259527,259527,259527,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,114510},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  60483,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[612] = {
	 -- 层数
	floor =  612,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {3922400,19612,261493,261493,261493,261493,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,114600},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  60864,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[613] = {
	 -- 层数
	floor =  613,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {3952100,19761,263473,263473,263473,263473,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,114690},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  61246,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[614] = {
	 -- 层数
	floor =  614,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {3982000,19910,265467,265467,265467,265467,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,114780},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  61627,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[615] = {
	 -- 层数
	floor =  615,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {4012100,20061,267473,267473,267473,267473,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,114870},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  62009,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[616] = {
	 -- 层数
	floor =  616,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {4042400,20212,269493,269493,269493,269493,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,114960},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  62391,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[617] = {
	 -- 层数
	floor =  617,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {4072900,20365,271527,271527,271527,271527,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,115050},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  62772,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[618] = {
	 -- 层数
	floor =  618,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {4103600,20518,273573,273573,273573,273573,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,115140},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  63154,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[619] = {
	 -- 层数
	floor =  619,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {4134500,20673,275633,275633,275633,275633,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,115230},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  63535,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[620] = {
	 -- 层数
	floor =  620,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {4165600,20828,277707,277707,277707,277707,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,115320},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  63917,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[621] = {
	 -- 层数
	floor =  621,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {4196900,20985,279793,279793,279793,279793,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,115410},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  64299,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[622] = {
	 -- 层数
	floor =  622,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {4228400,21142,281893,281893,281893,281893,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,115500},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  64680,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[623] = {
	 -- 层数
	floor =  623,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {4260100,21301,284007,284007,284007,284007,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,115590},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  65062,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[624] = {
	 -- 层数
	floor =  624,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {4292000,21460,286133,286133,286133,286133,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,115680},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  65443,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[625] = {
	 -- 层数
	floor =  625,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {4324100,21621,288273,288273,288273,288273,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,115770},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  65825,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[626] = {
	 -- 层数
	floor =  626,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {4356400,21782,290427,290427,290427,290427,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,115860},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  66207,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[627] = {
	 -- 层数
	floor =  627,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {4388900,21945,292593,292593,292593,292593,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,115950},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  66588,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[628] = {
	 -- 层数
	floor =  628,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {4421600,22108,294773,294773,294773,294773,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,116040},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  66970,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[629] = {
	 -- 层数
	floor =  629,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {4454500,22273,296967,296967,296967,296967,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,116130},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  67351,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[630] = {
	 -- 层数
	floor =  630,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {4487600,22438,299173,299173,299173,299173,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,116220},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  67733,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[631] = {
	 -- 层数
	floor =  631,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {4520900,22605,301393,301393,301393,301393,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,116310},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  68114,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[632] = {
	 -- 层数
	floor =  632,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {4554400,22772,303627,303627,303627,303627,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,116400},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  68496,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[633] = {
	 -- 层数
	floor =  633,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {4588100,22941,305873,305873,305873,305873,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,116490},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  68878,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[634] = {
	 -- 层数
	floor =  634,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {4622000,23110,308133,308133,308133,308133,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,116580},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  69259,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[635] = {
	 -- 层数
	floor =  635,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {4656100,23281,310407,310407,310407,310407,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,116670},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  69641,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[636] = {
	 -- 层数
	floor =  636,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {4690400,23452,312693,312693,312693,312693,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,116760},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  70022,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[637] = {
	 -- 层数
	floor =  637,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {4724900,23625,314993,314993,314993,314993,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,116850},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  70404,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[638] = {
	 -- 层数
	floor =  638,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {4759600,23798,317307,317307,317307,317307,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,116940},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  70786,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[639] = {
	 -- 层数
	floor =  639,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {4794500,23973,319633,319633,319633,319633,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,117030},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  71167,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[640] = {
	 -- 层数
	floor =  640,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {4829600,24148,321973,321973,321973,321973,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,117120},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  71549,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[641] = {
	 -- 层数
	floor =  641,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {4864900,24325,324327,324327,324327,324327,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,117210},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  71930,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[642] = {
	 -- 层数
	floor =  642,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {4900400,24502,326693,326693,326693,326693,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,117300},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  72312,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[643] = {
	 -- 层数
	floor =  643,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {4936100,24681,329073,329073,329073,329073,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,117390},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  72694,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[644] = {
	 -- 层数
	floor =  644,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {4972000,24860,331467,331467,331467,331467,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,117480},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  73075,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[645] = {
	 -- 层数
	floor =  645,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {5008100,25041,333873,333873,333873,333873,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,117570},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  73457,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[646] = {
	 -- 层数
	floor =  646,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {5044400,25222,336293,336293,336293,336293,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,117660},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  73838,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[647] = {
	 -- 层数
	floor =  647,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {5080900,25405,338727,338727,338727,338727,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,117750},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  74220,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[648] = {
	 -- 层数
	floor =  648,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {5117600,25588,341173,341173,341173,341173,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,117840},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  74602,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[649] = {
	 -- 层数
	floor =  649,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {5618410,28092,374561,374561,374561,374561,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,117930},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  74983,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[650] = {
	 -- 层数
	floor =  650,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {5191600,25958,346107,346107,346107,346107,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,118020},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  75365,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[651] = {
	 -- 层数
	floor =  651,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {5228900,26145,348593,348593,348593,348593,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,118110},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  75746,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[652] = {
	 -- 层数
	floor =  652,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {5266400,26332,351093,351093,351093,351093,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,118200},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  76128,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[653] = {
	 -- 层数
	floor =  653,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {5304100,26521,353607,353607,353607,353607,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,118290},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  76510,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[654] = {
	 -- 层数
	floor =  654,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {5342000,26710,356133,356133,356133,356133,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,118380},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  76891,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[655] = {
	 -- 层数
	floor =  655,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {5380100,26901,358673,358673,358673,358673,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,118470},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  77273,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[656] = {
	 -- 层数
	floor =  656,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {5418400,27092,361227,361227,361227,361227,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,118560},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  77654,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[657] = {
	 -- 层数
	floor =  657,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {5456900,27285,363793,363793,363793,363793,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,118650},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  78036,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[658] = {
	 -- 层数
	floor =  658,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {5495600,27478,366373,366373,366373,366373,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,118740},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  78418,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[659] = {
	 -- 层数
	floor =  659,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {5534500,27673,368967,368967,368967,368967,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,118830},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  78799,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[660] = {
	 -- 层数
	floor =  660,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {5573600,27868,371573,371573,371573,371573,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,118920},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  79181,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[661] = {
	 -- 层数
	floor =  661,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {5612900,28065,374193,374193,374193,374193,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,119010},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  79562,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[662] = {
	 -- 层数
	floor =  662,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {5652400,28262,376827,376827,376827,376827,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,119100},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  79944,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[663] = {
	 -- 层数
	floor =  663,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {5692100,28461,379473,379473,379473,379473,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,119190},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  80325,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[664] = {
	 -- 层数
	floor =  664,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {5732000,28660,382133,382133,382133,382133,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,119280},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  80707,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[665] = {
	 -- 层数
	floor =  665,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {5772100,28861,384807,384807,384807,384807,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,119370},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  81089,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[666] = {
	 -- 层数
	floor =  666,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {5812400,29062,387493,387493,387493,387493,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,119460},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  81470,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[667] = {
	 -- 层数
	floor =  667,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {5852900,29265,390193,390193,390193,390193,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,119550},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  81852,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[668] = {
	 -- 层数
	floor =  668,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {5893600,29468,392907,392907,392907,392907,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,119640},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  82233,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[669] = {
	 -- 层数
	floor =  669,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {5934500,29673,395633,395633,395633,395633,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,119730},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  82615,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[670] = {
	 -- 层数
	floor =  670,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {5975600,29878,398373,398373,398373,398373,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,119820},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  82997,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[671] = {
	 -- 层数
	floor =  671,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {6016900,30085,401127,401127,401127,401127,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,119910},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  83378,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[672] = {
	 -- 层数
	floor =  672,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {6058400,30292,403893,403893,403893,403893,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,120000},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  83760,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[673] = {
	 -- 层数
	floor =  673,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {6100100,30501,406673,406673,406673,406673,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,120090},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  84141,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[674] = {
	 -- 层数
	floor =  674,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {6142000,30710,409467,409467,409467,409467,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,120180},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  84523,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[675] = {
	 -- 层数
	floor =  675,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {6184100,30921,412273,412273,412273,412273,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,120270},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  84905,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[676] = {
	 -- 层数
	floor =  676,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {6226400,31132,415093,415093,415093,415093,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,120360},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  85286,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[677] = {
	 -- 层数
	floor =  677,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {6268900,31345,417927,417927,417927,417927,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,120450},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  85668,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[678] = {
	 -- 层数
	floor =  678,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {6311600,31558,420773,420773,420773,420773,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,120540},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  86049,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[679] = {
	 -- 层数
	floor =  679,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {6354500,31773,423633,423633,423633,423633,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,120630},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  86431,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[680] = {
	 -- 层数
	floor =  680,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {6397600,31988,426507,426507,426507,426507,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,120720},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  86813,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[681] = {
	 -- 层数
	floor =  681,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {6440900,32205,429393,429393,429393,429393,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,120810},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  87194,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[682] = {
	 -- 层数
	floor =  682,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {6484400,32422,432293,432293,432293,432293,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,120900},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  87576,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[683] = {
	 -- 层数
	floor =  683,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {6528100,32641,435207,435207,435207,435207,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,120990},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  87957,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[684] = {
	 -- 层数
	floor =  684,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {6572000,32860,438133,438133,438133,438133,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,121080},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  88339,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[685] = {
	 -- 层数
	floor =  685,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {6616100,33081,441073,441073,441073,441073,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,121170},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  88721,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[686] = {
	 -- 层数
	floor =  686,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {6660400,33302,444027,444027,444027,444027,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,121260},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  89102,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[687] = {
	 -- 层数
	floor =  687,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {6704900,33525,446993,446993,446993,446993,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,121350},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  89484,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[688] = {
	 -- 层数
	floor =  688,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {6749600,33748,449973,449973,449973,449973,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,121440},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  89865,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[689] = {
	 -- 层数
	floor =  689,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {6794500,33973,452967,452967,452967,452967,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,121530},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  90247,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[690] = {
	 -- 层数
	floor =  690,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {6839600,34198,455973,455973,455973,455973,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,121620},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  90629,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[691] = {
	 -- 层数
	floor =  691,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {6884900,34425,458993,458993,458993,458993,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,121710},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  91010,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[692] = {
	 -- 层数
	floor =  692,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {6930400,34652,462027,462027,462027,462027,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,121800},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  91392,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[693] = {
	 -- 层数
	floor =  693,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {6976100,34881,465073,465073,465073,465073,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,121890},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  91773,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[694] = {
	 -- 层数
	floor =  694,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {7022000,35110,468133,468133,468133,468133,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,121980},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  92155,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[695] = {
	 -- 层数
	floor =  695,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {7068100,35341,471207,471207,471207,471207,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,122070},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  92536,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[696] = {
	 -- 层数
	floor =  696,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {7114400,35572,474293,474293,474293,474293,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,122160},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  92918,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[697] = {
	 -- 层数
	floor =  697,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {7160900,35805,477393,477393,477393,477393,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,122250},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  93300,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[698] = {
	 -- 层数
	floor =  698,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {7207600,36038,480507,480507,480507,480507,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,122340},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  93681,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[699] = {
	 -- 层数
	floor =  699,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {8342700,41714,556180,556180,556180,556180,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,122430},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  94063,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[700] = {
	 -- 层数
	floor =  700,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {7301000,36505,486733,486733,486733,486733,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,122520},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  94444,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[701] = {
	 -- 层数
	floor =  701,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {7348900,36745,489927,489927,489927,489927,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,122610},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  113333,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[702] = {
	 -- 层数
	floor =  702,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {7396800,36984,493120,493120,493120,493120,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,122700},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  114097,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[703] = {
	 -- 层数
	floor =  703,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {7445300,37227,496353,496353,496353,496353,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,122790},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  114860,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[704] = {
	 -- 层数
	floor =  704,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {7494400,37472,499627,499627,499627,499627,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,122880},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  115623,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[705] = {
	 -- 层数
	floor =  705,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {7544100,37721,502940,502940,502940,502940,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,122970},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  116386,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[706] = {
	 -- 层数
	floor =  706,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {7594400,37972,506293,506293,506293,506293,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,123060},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  117149,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[707] = {
	 -- 层数
	floor =  707,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {7645300,38227,509687,509687,509687,509687,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,123150},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  117912,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[708] = {
	 -- 层数
	floor =  708,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {7696800,38484,513120,513120,513120,513120,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,123240},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  118676,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[709] = {
	 -- 层数
	floor =  709,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {7748900,38745,516593,516593,516593,516593,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,123330},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  119439,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[710] = {
	 -- 层数
	floor =  710,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {7801600,39008,520107,520107,520107,520107,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,123420},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  120202,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[711] = {
	 -- 层数
	floor =  711,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {7854900,39275,523660,523660,523660,523660,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,123510},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  120965,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[712] = {
	 -- 层数
	floor =  712,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {7908800,39544,527253,527253,527253,527253,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,123600},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  121728,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[713] = {
	 -- 层数
	floor =  713,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {7963300,39817,530887,530887,530887,530887,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,123690},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  122492,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[714] = {
	 -- 层数
	floor =  714,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {8018400,40092,534560,534560,534560,534560,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,123780},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  123255,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[715] = {
	 -- 层数
	floor =  715,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {8074100,40371,538273,538273,538273,538273,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,123870},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  124018,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[716] = {
	 -- 层数
	floor =  716,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {8130400,40652,542027,542027,542027,542027,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,123960},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  124781,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[717] = {
	 -- 层数
	floor =  717,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {8187300,40937,545820,545820,545820,545820,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,124050},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  125544,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[718] = {
	 -- 层数
	floor =  718,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {8244800,41224,549653,549653,549653,549653,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,124140},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  126308,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[719] = {
	 -- 层数
	floor =  719,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {8302900,41515,553527,553527,553527,553527,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,124230},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  127071,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[720] = {
	 -- 层数
	floor =  720,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {8361600,41808,557440,557440,557440,557440,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,124320},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  127834,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[721] = {
	 -- 层数
	floor =  721,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {8420900,42105,561393,561393,561393,561393,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,124410},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  128597,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[722] = {
	 -- 层数
	floor =  722,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {8480800,42404,565387,565387,565387,565387,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,124500},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  129360,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[723] = {
	 -- 层数
	floor =  723,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {8541300,42707,569420,569420,569420,569420,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,124590},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  130123,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[724] = {
	 -- 层数
	floor =  724,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {8602400,43012,573493,573493,573493,573493,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,124680},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  130887,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[725] = {
	 -- 层数
	floor =  725,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {8664100,43321,577607,577607,577607,577607,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,124770},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  131650,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[726] = {
	 -- 层数
	floor =  726,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {8726400,43632,581760,581760,581760,581760,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,124860},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  132413,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[727] = {
	 -- 层数
	floor =  727,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {8789300,43947,585953,585953,585953,585953,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,124950},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  133176,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[728] = {
	 -- 层数
	floor =  728,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {8852800,44264,590187,590187,590187,590187,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,125040},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  133939,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[729] = {
	 -- 层数
	floor =  729,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {8916900,44585,594460,594460,594460,594460,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,125130},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  134703,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[730] = {
	 -- 层数
	floor =  730,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {8981600,44908,598773,598773,598773,598773,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,125220},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  135466,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[731] = {
	 -- 层数
	floor =  731,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {9046900,45235,603127,603127,603127,603127,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,125310},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  136229,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[732] = {
	 -- 层数
	floor =  732,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {9112800,45564,607520,607520,607520,607520,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,125400},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  136992,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[733] = {
	 -- 层数
	floor =  733,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {9179300,45897,611953,611953,611953,611953,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,125490},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  137755,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[734] = {
	 -- 层数
	floor =  734,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {9246400,46232,616427,616427,616427,616427,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,125580},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  138519,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[735] = {
	 -- 层数
	floor =  735,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {9314100,46571,620940,620940,620940,620940,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,125670},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  139282,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[736] = {
	 -- 层数
	floor =  736,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {9382400,46912,625493,625493,625493,625493,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,125760},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  140045,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[737] = {
	 -- 层数
	floor =  737,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {9451300,47257,630087,630087,630087,630087,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,125850},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  140808,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[738] = {
	 -- 层数
	floor =  738,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {9520800,47604,634720,634720,634720,634720,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,125940},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  141571,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[739] = {
	 -- 层数
	floor =  739,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {9590900,47955,639393,639393,639393,639393,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,126030},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  142334,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[740] = {
	 -- 层数
	floor =  740,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {9661600,48308,644107,644107,644107,644107,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,126120},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  143098,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[741] = {
	 -- 层数
	floor =  741,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {9732900,48665,648860,648860,648860,648860,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,126210},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  143861,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[742] = {
	 -- 层数
	floor =  742,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {9804800,49024,653653,653653,653653,653653,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,126300},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  144624,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[743] = {
	 -- 层数
	floor =  743,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {9877300,49387,658487,658487,658487,658487,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,126390},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  145387,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[744] = {
	 -- 层数
	floor =  744,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {9950400,49752,663360,663360,663360,663360,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,126480},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  146150,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[745] = {
	 -- 层数
	floor =  745,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {10024100,50121,668273,668273,668273,668273,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,126570},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  146914,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[746] = {
	 -- 层数
	floor =  746,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {10098400,50492,673227,673227,673227,673227,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,126660},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  147677,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[747] = {
	 -- 层数
	floor =  747,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {10173300,50867,678220,678220,678220,678220,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,126750},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  148440,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[748] = {
	 -- 层数
	floor =  748,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {10248800,51244,683253,683253,683253,683253,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,126840},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  149203,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[749] = {
	 -- 层数
	floor =  749,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {11357400,56787,757160,757160,757160,757160,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,126930},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  149966,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[750] = {
	 -- 层数
	floor =  750,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {10401600,52008,693440,693440,693440,693440,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,127020},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  150730,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[751] = {
	 -- 层数
	floor =  751,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {10478900,52395,698593,698593,698593,698593,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,127110},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  151493,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[752] = {
	 -- 层数
	floor =  752,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {10556800,52784,703787,703787,703787,703787,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,127200},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  152256,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[753] = {
	 -- 层数
	floor =  753,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {10635300,53177,709020,709020,709020,709020,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,127290},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  153019,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[754] = {
	 -- 层数
	floor =  754,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {10714400,53572,714293,714293,714293,714293,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,127380},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  153782,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[755] = {
	 -- 层数
	floor =  755,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {10794100,53971,719607,719607,719607,719607,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,127470},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  154545,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[756] = {
	 -- 层数
	floor =  756,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {10874400,54372,724960,724960,724960,724960,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,127560},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  155309,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[757] = {
	 -- 层数
	floor =  757,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {10955300,54777,730353,730353,730353,730353,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,127650},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  156072,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[758] = {
	 -- 层数
	floor =  758,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {11036800,55184,735787,735787,735787,735787,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,127740},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  156835,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[759] = {
	 -- 层数
	floor =  759,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {11118900,55595,741260,741260,741260,741260,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,127830},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  157598,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[760] = {
	 -- 层数
	floor =  760,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {11201600,56008,746773,746773,746773,746773,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,127920},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  158361,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[761] = {
	 -- 层数
	floor =  761,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {11284900,56425,752327,752327,752327,752327,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,128010},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  159125,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[762] = {
	 -- 层数
	floor =  762,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {11368800,56844,757920,757920,757920,757920,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,128100},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  159888,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[763] = {
	 -- 层数
	floor =  763,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {11453300,57267,763553,763553,763553,763553,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,128190},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  160651,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[764] = {
	 -- 层数
	floor =  764,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {11538400,57692,769227,769227,769227,769227,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,128280},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  161414,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[765] = {
	 -- 层数
	floor =  765,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {11624100,58121,774940,774940,774940,774940,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,128370},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  162177,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[766] = {
	 -- 层数
	floor =  766,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {11710400,58552,780693,780693,780693,780693,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,128460},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  162941,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[767] = {
	 -- 层数
	floor =  767,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {11797300,58987,786487,786487,786487,786487,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,128550},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  163704,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[768] = {
	 -- 层数
	floor =  768,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {11884800,59424,792320,792320,792320,792320,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,128640},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  164467,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[769] = {
	 -- 层数
	floor =  769,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {11972900,59865,798193,798193,798193,798193,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,128740},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  165230,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[770] = {
	 -- 层数
	floor =  770,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {12061600,60308,804107,804107,804107,804107,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,128840},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  165993,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[771] = {
	 -- 层数
	floor =  771,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {12150900,60755,810060,810060,810060,810060,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,128940},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  166756,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[772] = {
	 -- 层数
	floor =  772,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {12240800,61204,816053,816053,816053,816053,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,129040},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  167520,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[773] = {
	 -- 层数
	floor =  773,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {12331300,61657,822087,822087,822087,822087,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,129140},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  168283,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[774] = {
	 -- 层数
	floor =  774,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {12422400,62112,828160,828160,828160,828160,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,129240},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  169046,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[775] = {
	 -- 层数
	floor =  775,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {12514100,62571,834273,834273,834273,834273,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,129340},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  169809,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[776] = {
	 -- 层数
	floor =  776,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {12606400,63032,840427,840427,840427,840427,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,129440},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  170572,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[777] = {
	 -- 层数
	floor =  777,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {12699300,63497,846620,846620,846620,846620,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,129540},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  171336,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[778] = {
	 -- 层数
	floor =  778,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {12792800,63964,852853,852853,852853,852853,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,129640},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  172099,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[779] = {
	 -- 层数
	floor =  779,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {12886900,64435,859127,859127,859127,859127,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,129740},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  172862,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[780] = {
	 -- 层数
	floor =  780,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {12981600,64908,865440,865440,865440,865440,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,129840},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  173625,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[781] = {
	 -- 层数
	floor =  781,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {13076900,65385,871793,871793,871793,871793,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,129940},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  174388,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[782] = {
	 -- 层数
	floor =  782,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {13172800,65864,878187,878187,878187,878187,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,130040},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  175152,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[783] = {
	 -- 层数
	floor =  783,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {13269300,66347,884620,884620,884620,884620,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,130140},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  175915,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[784] = {
	 -- 层数
	floor =  784,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {13366400,66832,891093,891093,891093,891093,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,130240},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  176678,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[785] = {
	 -- 层数
	floor =  785,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {13464100,67321,897607,897607,897607,897607,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,130340},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  177441,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[786] = {
	 -- 层数
	floor =  786,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {13562400,67812,904160,904160,904160,904160,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,130440},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  178204,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[787] = {
	 -- 层数
	floor =  787,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {13661300,68307,910753,910753,910753,910753,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,130540},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  178967,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[788] = {
	 -- 层数
	floor =  788,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {13760800,68804,917387,917387,917387,917387,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,130640},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  179731,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[789] = {
	 -- 层数
	floor =  789,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {13860900,69305,924060,924060,924060,924060,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,130740},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  180494,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[790] = {
	 -- 层数
	floor =  790,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {13961600,69808,930773,930773,930773,930773,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,130840},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  181257,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[791] = {
	 -- 层数
	floor =  791,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {14062900,70315,937527,937527,937527,937527,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,130940},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  182020,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[792] = {
	 -- 层数
	floor =  792,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {14164800,70824,944320,944320,944320,944320,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,131040},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  182783,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[793] = {
	 -- 层数
	floor =  793,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {14267300,71337,951153,951153,951153,951153,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,131140},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  183547,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[794] = {
	 -- 层数
	floor =  794,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {14370400,71852,958027,958027,958027,958027,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,131240},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  184310,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[795] = {
	 -- 层数
	floor =  795,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {14474100,72371,964940,964940,964940,964940,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,131340},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  185073,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[796] = {
	 -- 层数
	floor =  796,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {14578400,72892,971893,971893,971893,971893,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,131440},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  185836,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[797] = {
	 -- 层数
	floor =  797,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {14683300,73417,978887,978887,978887,978887,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,131540},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  186599,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[798] = {
	 -- 层数
	floor =  798,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {14788800,73944,985920,985920,985920,985920,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,131640},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  187363,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[799] = {
	 -- 层数
	floor =  799,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {17873900,89370,1191593,1191593,1191593,1191593,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,131740},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  188126,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[800] = {
	 -- 层数
	floor =  800,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {15001600,75008,1000107,1000107,1000107,1000107,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,131840},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  188889,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[801] = {
	 -- 层数
	floor =  801,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {15151590,75758,1010106,1010106,1010106,1010106,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,131940},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  226667,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[802] = {
	 -- 层数
	floor =  802,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {15301580,76508,1020105,1020105,1020105,1020105,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,132040},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  228193,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[803] = {
	 -- 层数
	floor =  803,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {15451570,77258,1030105,1030105,1030105,1030105,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,132140},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  229719,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[804] = {
	 -- 层数
	floor =  804,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {15601560,78008,1040104,1040104,1040104,1040104,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,132240},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  231246,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[805] = {
	 -- 层数
	floor =  805,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {15751550,78758,1050103,1050103,1050103,1050103,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,132340},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  232772,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[806] = {
	 -- 层数
	floor =  806,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {15901540,79508,1060103,1060103,1060103,1060103,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,132440},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  234299,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[807] = {
	 -- 层数
	floor =  807,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {16051530,80258,1070102,1070102,1070102,1070102,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,132540},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  235825,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[808] = {
	 -- 层数
	floor =  808,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {16201520,81008,1080101,1080101,1080101,1080101,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,132640},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  237351,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[809] = {
	 -- 层数
	floor =  809,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {16351510,81758,1090101,1090101,1090101,1090101,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,132740},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  238878,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[810] = {
	 -- 层数
	floor =  810,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {16501500,82508,1100100,1100100,1100100,1100100,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,132840},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  240404,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[811] = {
	 -- 层数
	floor =  811,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {16651490,83257,1110099,1110099,1110099,1110099,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,132940},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  241930,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[812] = {
	 -- 层数
	floor =  812,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {16801480,84007,1120099,1120099,1120099,1120099,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,133040},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  243457,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[813] = {
	 -- 层数
	floor =  813,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {16951470,84757,1130098,1130098,1130098,1130098,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,133140},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  244983,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[814] = {
	 -- 层数
	floor =  814,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {17101460,85507,1140097,1140097,1140097,1140097,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,133240},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  246510,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[815] = {
	 -- 层数
	floor =  815,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {17251450,86257,1150097,1150097,1150097,1150097,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,133340},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  248036,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[816] = {
	 -- 层数
	floor =  816,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {17401440,87007,1160096,1160096,1160096,1160096,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,133440},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  249562,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[817] = {
	 -- 层数
	floor =  817,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {17551430,87757,1170095,1170095,1170095,1170095,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,133540},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  251089,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[818] = {
	 -- 层数
	floor =  818,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {17701420,88507,1180095,1180095,1180095,1180095,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,133640},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  252615,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[819] = {
	 -- 层数
	floor =  819,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {17851410,89257,1190094,1190094,1190094,1190094,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,133740},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  254141,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[820] = {
	 -- 层数
	floor =  820,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {18001400,90007,1200093,1200093,1200093,1200093,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,133840},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  255668,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[821] = {
	 -- 层数
	floor =  821,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {18151390,90757,1210093,1210093,1210093,1210093,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,133940},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  257194,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[822] = {
	 -- 层数
	floor =  822,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {18301380,91507,1220092,1220092,1220092,1220092,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,134040},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  258721,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[823] = {
	 -- 层数
	floor =  823,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {18451370,92257,1230091,1230091,1230091,1230091,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,134140},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  260247,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[824] = {
	 -- 层数
	floor =  824,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {18601360,93007,1240091,1240091,1240091,1240091,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,134240},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  261773,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[825] = {
	 -- 层数
	floor =  825,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {18751350,93757,1250090,1250090,1250090,1250090,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,134340},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  263300,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[826] = {
	 -- 层数
	floor =  826,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {18901340,94507,1260089,1260089,1260089,1260089,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,134440},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  264826,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[827] = {
	 -- 层数
	floor =  827,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {19051330,95257,1270089,1270089,1270089,1270089,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,134540},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  266352,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[828] = {
	 -- 层数
	floor =  828,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {19201320,96007,1280088,1280088,1280088,1280088,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,134640},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  267879,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[829] = {
	 -- 层数
	floor =  829,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {19351310,96757,1290087,1290087,1290087,1290087,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,134740},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  269405,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[830] = {
	 -- 层数
	floor =  830,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {19501300,97507,1300087,1300087,1300087,1300087,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,134840},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  270932,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[831] = {
	 -- 层数
	floor =  831,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {19651290,98256,1310086,1310086,1310086,1310086,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,134940},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  272458,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[832] = {
	 -- 层数
	floor =  832,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {19801280,99006,1320085,1320085,1320085,1320085,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,135040},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  273984,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[833] = {
	 -- 层数
	floor =  833,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {19951270,99756,1330085,1330085,1330085,1330085,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,135140},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  275511,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[834] = {
	 -- 层数
	floor =  834,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {20101260,100506,1340084,1340084,1340084,1340084,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,135240},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  277037,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[835] = {
	 -- 层数
	floor =  835,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {20251250,101256,1350083,1350083,1350083,1350083,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,135340},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  278563,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[836] = {
	 -- 层数
	floor =  836,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {20401240,102006,1360083,1360083,1360083,1360083,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,135440},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  280090,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[837] = {
	 -- 层数
	floor =  837,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {20551230,102756,1370082,1370082,1370082,1370082,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,135540},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  281616,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[838] = {
	 -- 层数
	floor =  838,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {20701220,103506,1380081,1380081,1380081,1380081,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,135640},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  283143,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[839] = {
	 -- 层数
	floor =  839,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {20851210,104256,1390081,1390081,1390081,1390081,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,135740},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  284669,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[840] = {
	 -- 层数
	floor =  840,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {21001200,105006,1400080,1400080,1400080,1400080,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,135840},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  286195,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[841] = {
	 -- 层数
	floor =  841,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {21151190,105756,1410079,1410079,1410079,1410079,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,135940},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  287722,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[842] = {
	 -- 层数
	floor =  842,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {21301180,106506,1420079,1420079,1420079,1420079,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,136040},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  289248,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[843] = {
	 -- 层数
	floor =  843,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {21451170,107256,1430078,1430078,1430078,1430078,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,136140},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  290774,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[844] = {
	 -- 层数
	floor =  844,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {21601160,108006,1440077,1440077,1440077,1440077,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,136240},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  292301,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[845] = {
	 -- 层数
	floor =  845,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {21751150,108756,1450077,1450077,1450077,1450077,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,136340},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  293827,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[846] = {
	 -- 层数
	floor =  846,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {21901140,109506,1460076,1460076,1460076,1460076,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,136440},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  295354,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[847] = {
	 -- 层数
	floor =  847,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {22051130,110256,1470075,1470075,1470075,1470075,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,136540},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  296880,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[848] = {
	 -- 层数
	floor =  848,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {22201120,111006,1480075,1480075,1480075,1480075,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,136640},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  298406,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[849] = {
	 -- 层数
	floor =  849,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {24586300,122932,1639087,1639087,1639087,1639087,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,136740},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  299933,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[850] = {
	 -- 层数
	floor =  850,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {22501100,112506,1500073,1500073,1500073,1500073,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,136840},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  301459,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[851] = {
	 -- 层数
	floor =  851,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {22651090,113255,1510073,1510073,1510073,1510073,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,136940},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  302985,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[852] = {
	 -- 层数
	floor =  852,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {22801080,114005,1520072,1520072,1520072,1520072,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,137040},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  304512,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[853] = {
	 -- 层数
	floor =  853,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {22951070,114755,1530071,1530071,1530071,1530071,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,137140},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  306038,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[854] = {
	 -- 层数
	floor =  854,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {23101060,115505,1540071,1540071,1540071,1540071,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,137240},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  307565,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[855] = {
	 -- 层数
	floor =  855,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {23251050,116255,1550070,1550070,1550070,1550070,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,137340},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  309091,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[856] = {
	 -- 层数
	floor =  856,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {23401040,117005,1560069,1560069,1560069,1560069,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,137440},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  310617,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[857] = {
	 -- 层数
	floor =  857,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {23551030,117755,1570069,1570069,1570069,1570069,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,137540},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  312144,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[858] = {
	 -- 层数
	floor =  858,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {23701020,118505,1580068,1580068,1580068,1580068,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,137640},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  313670,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[859] = {
	 -- 层数
	floor =  859,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {23851010,119255,1590067,1590067,1590067,1590067,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,137740},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  315196,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[860] = {
	 -- 层数
	floor =  860,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {24001000,120005,1600067,1600067,1600067,1600067,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,137840},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  316723,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[861] = {
	 -- 层数
	floor =  861,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {24150990,120755,1610066,1610066,1610066,1610066,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,137940},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  318249,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[862] = {
	 -- 层数
	floor =  862,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {24300980,121505,1620065,1620065,1620065,1620065,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,138040},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  319776,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[863] = {
	 -- 层数
	floor =  863,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {24450970,122255,1630065,1630065,1630065,1630065,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,138140},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  321302,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[864] = {
	 -- 层数
	floor =  864,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {24600960,123005,1640064,1640064,1640064,1640064,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,138240},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  322828,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[865] = {
	 -- 层数
	floor =  865,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {24750950,123755,1650063,1650063,1650063,1650063,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,138340},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  324355,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[866] = {
	 -- 层数
	floor =  866,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {24900940,124505,1660063,1660063,1660063,1660063,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,138440},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  325881,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[867] = {
	 -- 层数
	floor =  867,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {25050930,125255,1670062,1670062,1670062,1670062,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,138540},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  327407,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[868] = {
	 -- 层数
	floor =  868,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {25200920,126005,1680061,1680061,1680061,1680061,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,138640},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  328934,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[869] = {
	 -- 层数
	floor =  869,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {25350910,126755,1690061,1690061,1690061,1690061,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,138740},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  330460,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[870] = {
	 -- 层数
	floor =  870,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {25500900,127505,1700060,1700060,1700060,1700060,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,138840},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  331987,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[871] = {
	 -- 层数
	floor =  871,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {25650890,128254,1710059,1710059,1710059,1710059,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,138940},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  333513,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[872] = {
	 -- 层数
	floor =  872,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {25800880,129004,1720059,1720059,1720059,1720059,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,139040},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  335039,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[873] = {
	 -- 层数
	floor =  873,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {25950870,129754,1730058,1730058,1730058,1730058,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,139140},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  336566,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[874] = {
	 -- 层数
	floor =  874,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {26100860,130504,1740057,1740057,1740057,1740057,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,139240},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  338092,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[875] = {
	 -- 层数
	floor =  875,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {26250850,131254,1750057,1750057,1750057,1750057,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,139340},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  339618,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[876] = {
	 -- 层数
	floor =  876,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {26400840,132004,1760056,1760056,1760056,1760056,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,139440},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  341145,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[877] = {
	 -- 层数
	floor =  877,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {26550830,132754,1770055,1770055,1770055,1770055,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,139540},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  342671,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[878] = {
	 -- 层数
	floor =  878,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {26700820,133504,1780055,1780055,1780055,1780055,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,139640},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  344198,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[879] = {
	 -- 层数
	floor =  879,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {26850810,134254,1790054,1790054,1790054,1790054,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,139740},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  345724,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[880] = {
	 -- 层数
	floor =  880,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {27000800,135004,1800053,1800053,1800053,1800053,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,139840},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  347250,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[881] = {
	 -- 层数
	floor =  881,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {27150790,135754,1810053,1810053,1810053,1810053,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,139940},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  348777,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[882] = {
	 -- 层数
	floor =  882,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {27300780,136504,1820052,1820052,1820052,1820052,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,140040},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  350303,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[883] = {
	 -- 层数
	floor =  883,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {27450770,137254,1830051,1830051,1830051,1830051,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,140140},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  351829,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[884] = {
	 -- 层数
	floor =  884,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {27600760,138004,1840051,1840051,1840051,1840051,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,140240},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  353356,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[885] = {
	 -- 层数
	floor =  885,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {27750750,138754,1850050,1850050,1850050,1850050,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,140340},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  354882,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[886] = {
	 -- 层数
	floor =  886,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {27900740,139504,1860049,1860049,1860049,1860049,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,140440},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  356409,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[887] = {
	 -- 层数
	floor =  887,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {28050730,140254,1870049,1870049,1870049,1870049,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,140540},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  357935,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[888] = {
	 -- 层数
	floor =  888,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {28200720,141004,1880048,1880048,1880048,1880048,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,140640},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  359461,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[889] = {
	 -- 层数
	floor =  889,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {28350710,141754,1890047,1890047,1890047,1890047,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,140740},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  360988,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[890] = {
	 -- 层数
	floor =  890,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {28500700,142504,1900047,1900047,1900047,1900047,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,140840},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  362514,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[891] = {
	 -- 层数
	floor =  891,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {28650690,143253,1910046,1910046,1910046,1910046,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,140940},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  364040,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[892] = {
	 -- 层数
	floor =  892,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {28800680,144003,1920045,1920045,1920045,1920045,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,141040},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  365567,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[893] = {
	 -- 层数
	floor =  893,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {28950670,144753,1930045,1930045,1930045,1930045,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,141140},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  367093,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[894] = {
	 -- 层数
	floor =  894,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {29100660,145503,1940044,1940044,1940044,1940044,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,141240},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  368620,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[895] = {
	 -- 层数
	floor =  895,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {29250650,146253,1950043,1950043,1950043,1950043,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,141340},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  370146,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[896] = {
	 -- 层数
	floor =  896,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {29400640,147003,1960043,1960043,1960043,1960043,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,141440},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  371672,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[897] = {
	 -- 层数
	floor =  897,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {29550630,147753,1970042,1970042,1970042,1970042,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,141540},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  373199,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[898] = {
	 -- 层数
	floor =  898,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {29700620,148503,1980041,1980041,1980041,1980041,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,141640},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  374725,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[899] = {
	 -- 层数
	floor =  899,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {35830000,179150,2388667,2388667,2388667,2388667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,141740},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  376251,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[900] = {
	 -- 层数
	floor =  900,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {30000000,150000,2000000,2000000,2000000,2000000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,141840},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  377778,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[901] = {
	 -- 层数
	floor =  901,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {30300000,151500,2020000,2020000,2020000,2020000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,141940},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  377800,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[902] = {
	 -- 层数
	floor =  902,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {30600000,153000,2040000,2040000,2040000,2040000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,142040},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  377900,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[903] = {
	 -- 层数
	floor =  903,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {30900000,154500,2060000,2060000,2060000,2060000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,142140},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  378000,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[904] = {
	 -- 层数
	floor =  904,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {31200000,156000,2080000,2080000,2080000,2080000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,142240},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  378100,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[905] = {
	 -- 层数
	floor =  905,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {31500000,157500,2100000,2100000,2100000,2100000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,142340},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  378200,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[906] = {
	 -- 层数
	floor =  906,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {31800000,159000,2120000,2120000,2120000,2120000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,142440},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  378300,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[907] = {
	 -- 层数
	floor =  907,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {32100000,160500,2140000,2140000,2140000,2140000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,142540},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  378400,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[908] = {
	 -- 层数
	floor =  908,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {32400000,162000,2160000,2160000,2160000,2160000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,142640},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  378500,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[909] = {
	 -- 层数
	floor =  909,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {32700000,163500,2180000,2180000,2180000,2180000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,142740},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  378600,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[910] = {
	 -- 层数
	floor =  910,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {33000000,165000,2200000,2200000,2200000,2200000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,142840},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  378700,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[911] = {
	 -- 层数
	floor =  911,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {33300000,166500,2220000,2220000,2220000,2220000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,142940},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  378800,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[912] = {
	 -- 层数
	floor =  912,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {33600000,168000,2240000,2240000,2240000,2240000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,143050},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  378900,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[913] = {
	 -- 层数
	floor =  913,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {33900000,169500,2260000,2260000,2260000,2260000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,143160},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  379000,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[914] = {
	 -- 层数
	floor =  914,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {34200000,171000,2280000,2280000,2280000,2280000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,143270},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  379100,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[915] = {
	 -- 层数
	floor =  915,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {34500000,172500,2300000,2300000,2300000,2300000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,143380},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  379200,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[916] = {
	 -- 层数
	floor =  916,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {34800000,174000,2320000,2320000,2320000,2320000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,143490},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  379300,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[917] = {
	 -- 层数
	floor =  917,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {35100000,175500,2340000,2340000,2340000,2340000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,143600},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  379400,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[918] = {
	 -- 层数
	floor =  918,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {35400000,177000,2360000,2360000,2360000,2360000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,143710},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  379500,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[919] = {
	 -- 层数
	floor =  919,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {35700000,178500,2380000,2380000,2380000,2380000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,143820},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  379600,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[920] = {
	 -- 层数
	floor =  920,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {36000000,180000,2400000,2400000,2400000,2400000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,143930},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  379700,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[921] = {
	 -- 层数
	floor =  921,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {36300000,181500,2420000,2420000,2420000,2420000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,144040},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  379800,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[922] = {
	 -- 层数
	floor =  922,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {36600000,183000,2440000,2440000,2440000,2440000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,144150},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  379900,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[923] = {
	 -- 层数
	floor =  923,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {36900000,184500,2460000,2460000,2460000,2460000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,144260},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  380000,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[924] = {
	 -- 层数
	floor =  924,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {37200000,186000,2480000,2480000,2480000,2480000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,144370},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  380100,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[925] = {
	 -- 层数
	floor =  925,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {37500000,187500,2500000,2500000,2500000,2500000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,144480},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  380200,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[926] = {
	 -- 层数
	floor =  926,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {37800000,189000,2520000,2520000,2520000,2520000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,144590},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  380300,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[927] = {
	 -- 层数
	floor =  927,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {38100000,190500,2540000,2540000,2540000,2540000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,144700},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  380400,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[928] = {
	 -- 层数
	floor =  928,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {38400000,192000,2560000,2560000,2560000,2560000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,144810},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  380500,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[929] = {
	 -- 层数
	floor =  929,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {38700000,193500,2580000,2580000,2580000,2580000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,144920},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  380600,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[930] = {
	 -- 层数
	floor =  930,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {39000000,195000,2600000,2600000,2600000,2600000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,145030},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  380700,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[931] = {
	 -- 层数
	floor =  931,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {39300000,196500,2620000,2620000,2620000,2620000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,145140},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  380800,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[932] = {
	 -- 层数
	floor =  932,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {39600000,198000,2640000,2640000,2640000,2640000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,145250},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  380900,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[933] = {
	 -- 层数
	floor =  933,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {39900000,199500,2660000,2660000,2660000,2660000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,145360},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  381000,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[934] = {
	 -- 层数
	floor =  934,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {40200000,201000,2680000,2680000,2680000,2680000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,145470},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  381100,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[935] = {
	 -- 层数
	floor =  935,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {40500000,202500,2700000,2700000,2700000,2700000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,145580},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  381200,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[936] = {
	 -- 层数
	floor =  936,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {40800000,204000,2720000,2720000,2720000,2720000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,145690},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  381300,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[937] = {
	 -- 层数
	floor =  937,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {41100000,205500,2740000,2740000,2740000,2740000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,145800},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  381400,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[938] = {
	 -- 层数
	floor =  938,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {41400000,207000,2760000,2760000,2760000,2760000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,145910},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  381500,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[939] = {
	 -- 层数
	floor =  939,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {41700000,208500,2780000,2780000,2780000,2780000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,146020},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  381600,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[940] = {
	 -- 层数
	floor =  940,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {42000000,210000,2800000,2800000,2800000,2800000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,146130},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  381700,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[941] = {
	 -- 层数
	floor =  941,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {42300000,211500,2820000,2820000,2820000,2820000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,146240},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  381800,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[942] = {
	 -- 层数
	floor =  942,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {42600000,213000,2840000,2840000,2840000,2840000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,146350},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  381900,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[943] = {
	 -- 层数
	floor =  943,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {42900000,214500,2860000,2860000,2860000,2860000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,146460},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  382000,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[944] = {
	 -- 层数
	floor =  944,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {43200000,216000,2880000,2880000,2880000,2880000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,146570},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  382100,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[945] = {
	 -- 层数
	floor =  945,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {43500000,217500,2900000,2900000,2900000,2900000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,146680},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  382200,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[946] = {
	 -- 层数
	floor =  946,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {43800000,219000,2920000,2920000,2920000,2920000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,146790},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  382300,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[947] = {
	 -- 层数
	floor =  947,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {44100000,220500,2940000,2940000,2940000,2940000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,146900},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  382400,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[948] = {
	 -- 层数
	floor =  948,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {44400000,222000,2960000,2960000,2960000,2960000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,147010},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  382500,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[949] = {
	 -- 层数
	floor =  949,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {48730000,243650,3248667,3248667,3248667,3248667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,147120},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  382600,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[950] = {
	 -- 层数
	floor =  950,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {45000000,225000,3000000,3000000,3000000,3000000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,147230},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  382700,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[951] = {
	 -- 层数
	floor =  951,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {45300000,226500,3020000,3020000,3020000,3020000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,147340},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  382800,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[952] = {
	 -- 层数
	floor =  952,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {45600000,228000,3040000,3040000,3040000,3040000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,147450},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  382900,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[953] = {
	 -- 层数
	floor =  953,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {45900000,229500,3060000,3060000,3060000,3060000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,147560},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  383000,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[954] = {
	 -- 层数
	floor =  954,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {46200000,231000,3080000,3080000,3080000,3080000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,147670},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  383100,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[955] = {
	 -- 层数
	floor =  955,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {46500000,232500,3100000,3100000,3100000,3100000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,147780},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  383200,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[956] = {
	 -- 层数
	floor =  956,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {46800000,234000,3120000,3120000,3120000,3120000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,147890},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  383300,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[957] = {
	 -- 层数
	floor =  957,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {47100000,235500,3140000,3140000,3140000,3140000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,148000},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  383400,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[958] = {
	 -- 层数
	floor =  958,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {47400000,237000,3160000,3160000,3160000,3160000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,148110},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  383500,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[959] = {
	 -- 层数
	floor =  959,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {47700000,238500,3180000,3180000,3180000,3180000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,148220},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  383600,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[960] = {
	 -- 层数
	floor =  960,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {48000000,240000,3200000,3200000,3200000,3200000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,148330},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  383700,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[961] = {
	 -- 层数
	floor =  961,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {48300000,241500,3220000,3220000,3220000,3220000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,148440},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  383800,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[962] = {
	 -- 层数
	floor =  962,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {48600000,243000,3240000,3240000,3240000,3240000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,148550},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  383900,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[963] = {
	 -- 层数
	floor =  963,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {48900000,244500,3260000,3260000,3260000,3260000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,148660},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  384000,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[964] = {
	 -- 层数
	floor =  964,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {49200000,246000,3280000,3280000,3280000,3280000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,148770},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  384100,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[965] = {
	 -- 层数
	floor =  965,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {49500000,247500,3300000,3300000,3300000,3300000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,148880},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  384200,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[966] = {
	 -- 层数
	floor =  966,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {49800000,249000,3320000,3320000,3320000,3320000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,148990},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  384300,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[967] = {
	 -- 层数
	floor =  967,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {50100000,250500,3340000,3340000,3340000,3340000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,149100},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  384400,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[968] = {
	 -- 层数
	floor =  968,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {50400000,252000,3360000,3360000,3360000,3360000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,149210},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  384500,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[969] = {
	 -- 层数
	floor =  969,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {50700000,253500,3380000,3380000,3380000,3380000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,149320},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  384600,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[970] = {
	 -- 层数
	floor =  970,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {51000000,255000,3400000,3400000,3400000,3400000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,149430},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  384700,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[971] = {
	 -- 层数
	floor =  971,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {51300000,256500,3420000,3420000,3420000,3420000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,149540},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  384800,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[972] = {
	 -- 层数
	floor =  972,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {51600000,258000,3440000,3440000,3440000,3440000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,149650},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  384900,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[973] = {
	 -- 层数
	floor =  973,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {51900000,259500,3460000,3460000,3460000,3460000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,149760},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  385000,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[974] = {
	 -- 层数
	floor =  974,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {52200000,261000,3480000,3480000,3480000,3480000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,149870},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  385100,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[975] = {
	 -- 层数
	floor =  975,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {52500000,262500,3500000,3500000,3500000,3500000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,149980},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  385200,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[976] = {
	 -- 层数
	floor =  976,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {52800000,264000,3520000,3520000,3520000,3520000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,150090},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  385300,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[977] = {
	 -- 层数
	floor =  977,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {53100000,265500,3540000,3540000,3540000,3540000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,150200},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  385400,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[978] = {
	 -- 层数
	floor =  978,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {53400000,267000,3560000,3560000,3560000,3560000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,150310},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  385500,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[979] = {
	 -- 层数
	floor =  979,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {53700000,268500,3580000,3580000,3580000,3580000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,150420},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  385600,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[980] = {
	 -- 层数
	floor =  980,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {54000000,270000,3600000,3600000,3600000,3600000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,150530},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  385700,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[981] = {
	 -- 层数
	floor =  981,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {54300000,271500,3620000,3620000,3620000,3620000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,150640},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  385800,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[982] = {
	 -- 层数
	floor =  982,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {54600000,273000,3640000,3640000,3640000,3640000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,150750},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  385900,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[983] = {
	 -- 层数
	floor =  983,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {54900000,274500,3660000,3660000,3660000,3660000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,150860},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  386000,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[984] = {
	 -- 层数
	floor =  984,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {55200000,276000,3680000,3680000,3680000,3680000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,150970},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  386100,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[985] = {
	 -- 层数
	floor =  985,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {55500000,277500,3700000,3700000,3700000,3700000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,151080},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  386200,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[986] = {
	 -- 层数
	floor =  986,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {55800000,279000,3720000,3720000,3720000,3720000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,151190},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  386300,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[987] = {
	 -- 层数
	floor =  987,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {56100000,280500,3740000,3740000,3740000,3740000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,151300},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  386400,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[988] = {
	 -- 层数
	floor =  988,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {56400000,282000,3760000,3760000,3760000,3760000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,151410},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  386500,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[989] = {
	 -- 层数
	floor =  989,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {56700000,283500,3780000,3780000,3780000,3780000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,151520},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  386600,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[990] = {
	 -- 层数
	floor =  990,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {57000000,285000,3800000,3800000,3800000,3800000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,151630},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  386700,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[991] = {
	 -- 层数
	floor =  991,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {57300000,286500,3820000,3820000,3820000,3820000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,151740},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  386800,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[992] = {
	 -- 层数
	floor =  992,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {57600000,288000,3840000,3840000,3840000,3840000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,151850},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  386900,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[993] = {
	 -- 层数
	floor =  993,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {57900000,289500,3860000,3860000,3860000,3860000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,151960},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  387000,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[994] = {
	 -- 层数
	floor =  994,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {58200000,291000,3880000,3880000,3880000,3880000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,152070},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  387100,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[995] = {
	 -- 层数
	floor =  995,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {58500000,292500,3900000,3900000,3900000,3900000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,152180},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  387200,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[996] = {
	 -- 层数
	floor =  996,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {58800000,294000,3920000,3920000,3920000,3920000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,152290},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  387300,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[997] = {
	 -- 层数
	floor =  997,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {59100000,295500,3940000,3940000,3940000,3940000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,152400},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  387400,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[998] = {
	 -- 层数
	floor =  998,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {59400000,297000,3960000,3960000,3960000,3960000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,152510},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  387500,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[999] = {
	 -- 层数
	floor =  999,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {69850000,349250,4656667,4656667,4656667,4656667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,152620},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  387600,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1000] = {
	 -- 层数
	floor =  1000,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {60000000,300000,4000000,4000000,4000000,4000000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,152730},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  387700,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1001] = {
	 -- 层数
	floor =  1001,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {60400000,302000,4026667,4026667,4026667,4026667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,152840},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  387800,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1002] = {
	 -- 层数
	floor =  1002,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {60800000,304000,4053333,4053333,4053333,4053333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,152950},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  387810,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1003] = {
	 -- 层数
	floor =  1003,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {61200000,306000,4080000,4080000,4080000,4080000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,153060},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  387820,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1004] = {
	 -- 层数
	floor =  1004,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {61600000,308000,4106667,4106667,4106667,4106667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,153170},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  387830,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1005] = {
	 -- 层数
	floor =  1005,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {62000000,310000,4133333,4133333,4133333,4133333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,153280},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  387840,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1006] = {
	 -- 层数
	floor =  1006,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {62400000,312000,4160000,4160000,4160000,4160000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,153390},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  387850,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1007] = {
	 -- 层数
	floor =  1007,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {62800000,314000,4186667,4186667,4186667,4186667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,153500},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  387860,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1008] = {
	 -- 层数
	floor =  1008,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {63200000,316000,4213333,4213333,4213333,4213333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,153610},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  387870,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1009] = {
	 -- 层数
	floor =  1009,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {63600000,318000,4240000,4240000,4240000,4240000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,153720},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  387880,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1010] = {
	 -- 层数
	floor =  1010,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {64000000,320000,4266667,4266667,4266667,4266667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,153830},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  387890,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1011] = {
	 -- 层数
	floor =  1011,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {64400000,322000,4293333,4293333,4293333,4293333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,153940},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  387900,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1012] = {
	 -- 层数
	floor =  1012,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {64800000,324000,4320000,4320000,4320000,4320000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,154050},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  387910,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1013] = {
	 -- 层数
	floor =  1013,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {65200000,326000,4346667,4346667,4346667,4346667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,154160},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  387920,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1014] = {
	 -- 层数
	floor =  1014,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {65600000,328000,4373333,4373333,4373333,4373333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,154270},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  387930,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1015] = {
	 -- 层数
	floor =  1015,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {66000000,330000,4400000,4400000,4400000,4400000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,154380},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  387940,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1016] = {
	 -- 层数
	floor =  1016,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {66400000,332000,4426667,4426667,4426667,4426667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,154490},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  387950,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1017] = {
	 -- 层数
	floor =  1017,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {66800000,334000,4453333,4453333,4453333,4453333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,154600},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  387960,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1018] = {
	 -- 层数
	floor =  1018,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {67200000,336000,4480000,4480000,4480000,4480000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,154710},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  387970,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1019] = {
	 -- 层数
	floor =  1019,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {67600000,338000,4506667,4506667,4506667,4506667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,154820},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  387980,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1020] = {
	 -- 层数
	floor =  1020,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {68000000,340000,4533333,4533333,4533333,4533333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,154930},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  387990,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1021] = {
	 -- 层数
	floor =  1021,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {68400000,342000,4560000,4560000,4560000,4560000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,155040},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388000,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1022] = {
	 -- 层数
	floor =  1022,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {68800000,344000,4586667,4586667,4586667,4586667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,155150},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388010,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1023] = {
	 -- 层数
	floor =  1023,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {69200000,346000,4613333,4613333,4613333,4613333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,155260},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388020,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1024] = {
	 -- 层数
	floor =  1024,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {69600000,348000,4640000,4640000,4640000,4640000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,155370},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388030,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1025] = {
	 -- 层数
	floor =  1025,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {70000000,350000,4666667,4666667,4666667,4666667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,155480},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388040,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1026] = {
	 -- 层数
	floor =  1026,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {70400000,352000,4693333,4693333,4693333,4693333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,155590},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388050,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1027] = {
	 -- 层数
	floor =  1027,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {70800000,354000,4720000,4720000,4720000,4720000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,155700},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388060,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1028] = {
	 -- 层数
	floor =  1028,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {71200000,356000,4746667,4746667,4746667,4746667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,155810},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388070,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1029] = {
	 -- 层数
	floor =  1029,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {71600000,358000,4773333,4773333,4773333,4773333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,155920},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388080,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1030] = {
	 -- 层数
	floor =  1030,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {72000000,360000,4800000,4800000,4800000,4800000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,156030},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388090,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1031] = {
	 -- 层数
	floor =  1031,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {72400000,362000,4826667,4826667,4826667,4826667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,156140},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388100,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1032] = {
	 -- 层数
	floor =  1032,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {72800000,364000,4853333,4853333,4853333,4853333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,156250},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388110,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1033] = {
	 -- 层数
	floor =  1033,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {73200000,366000,4880000,4880000,4880000,4880000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,156360},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388120,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1034] = {
	 -- 层数
	floor =  1034,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {73600000,368000,4906667,4906667,4906667,4906667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,156470},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388130,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1035] = {
	 -- 层数
	floor =  1035,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {74000000,370000,4933333,4933333,4933333,4933333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,156580},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388140,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1036] = {
	 -- 层数
	floor =  1036,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {74400000,372000,4960000,4960000,4960000,4960000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,156690},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388150,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1037] = {
	 -- 层数
	floor =  1037,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {74800000,374000,4986667,4986667,4986667,4986667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,156800},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388160,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1038] = {
	 -- 层数
	floor =  1038,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {75200000,376000,5013333,5013333,5013333,5013333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,156910},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388170,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1039] = {
	 -- 层数
	floor =  1039,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {75600000,378000,5040000,5040000,5040000,5040000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,157020},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388180,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1040] = {
	 -- 层数
	floor =  1040,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {76000000,380000,5066667,5066667,5066667,5066667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,157130},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388190,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1041] = {
	 -- 层数
	floor =  1041,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {76400000,382000,5093333,5093333,5093333,5093333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,157240},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388200,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1042] = {
	 -- 层数
	floor =  1042,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {76800000,384000,5120000,5120000,5120000,5120000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,157360},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388210,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1043] = {
	 -- 层数
	floor =  1043,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {77200000,386000,5146667,5146667,5146667,5146667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,157480},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388220,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1044] = {
	 -- 层数
	floor =  1044,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {77600000,388000,5173333,5173333,5173333,5173333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,157600},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388230,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1045] = {
	 -- 层数
	floor =  1045,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {78000000,390000,5200000,5200000,5200000,5200000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,157720},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388240,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1046] = {
	 -- 层数
	floor =  1046,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {78400000,392000,5226667,5226667,5226667,5226667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,157840},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388250,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1047] = {
	 -- 层数
	floor =  1047,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {78800000,394000,5253333,5253333,5253333,5253333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,157960},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388260,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1048] = {
	 -- 层数
	floor =  1048,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {79200000,396000,5280000,5280000,5280000,5280000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,158080},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388270,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1049] = {
	 -- 层数
	floor =  1049,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {84380000,421900,5625333,5625333,5625333,5625333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,158200},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388280,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1050] = {
	 -- 层数
	floor =  1050,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {80000000,400000,5333333,5333333,5333333,5333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,158320},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388290,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1051] = {
	 -- 层数
	floor =  1051,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {80400000,402000,5360000,5360000,5360000,5360000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,158440},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388300,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1052] = {
	 -- 层数
	floor =  1052,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {80800000,404000,5386667,5386667,5386667,5386667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,158560},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388310,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1053] = {
	 -- 层数
	floor =  1053,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {81200000,406000,5413333,5413333,5413333,5413333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,158680},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388320,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1054] = {
	 -- 层数
	floor =  1054,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {81600000,408000,5440000,5440000,5440000,5440000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,158800},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388330,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1055] = {
	 -- 层数
	floor =  1055,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {82000000,410000,5466667,5466667,5466667,5466667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,158920},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388340,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1056] = {
	 -- 层数
	floor =  1056,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {82400000,412000,5493333,5493333,5493333,5493333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,159040},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388350,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1057] = {
	 -- 层数
	floor =  1057,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {82800000,414000,5520000,5520000,5520000,5520000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,159160},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388360,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1058] = {
	 -- 层数
	floor =  1058,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {83200000,416000,5546667,5546667,5546667,5546667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,159280},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388370,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1059] = {
	 -- 层数
	floor =  1059,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {83600000,418000,5573333,5573333,5573333,5573333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,159400},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388380,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1060] = {
	 -- 层数
	floor =  1060,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {84000000,420000,5600000,5600000,5600000,5600000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,159520},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388390,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1061] = {
	 -- 层数
	floor =  1061,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {84400000,422000,5626667,5626667,5626667,5626667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,159640},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388400,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1062] = {
	 -- 层数
	floor =  1062,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {84800000,424000,5653333,5653333,5653333,5653333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,159760},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388410,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1063] = {
	 -- 层数
	floor =  1063,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {85200000,426000,5680000,5680000,5680000,5680000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,159880},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388420,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1064] = {
	 -- 层数
	floor =  1064,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {85600000,428000,5706667,5706667,5706667,5706667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,160000},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388430,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1065] = {
	 -- 层数
	floor =  1065,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {86000000,430000,5733333,5733333,5733333,5733333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,160120},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388440,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1066] = {
	 -- 层数
	floor =  1066,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {86400000,432000,5760000,5760000,5760000,5760000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,160240},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388450,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1067] = {
	 -- 层数
	floor =  1067,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {86800000,434000,5786667,5786667,5786667,5786667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,160360},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388460,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1068] = {
	 -- 层数
	floor =  1068,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {87200000,436000,5813333,5813333,5813333,5813333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,160480},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388470,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1069] = {
	 -- 层数
	floor =  1069,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {87600000,438000,5840000,5840000,5840000,5840000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,160600},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388480,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1070] = {
	 -- 层数
	floor =  1070,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {88000000,440000,5866667,5866667,5866667,5866667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,160720},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388490,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1071] = {
	 -- 层数
	floor =  1071,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {88400000,442000,5893333,5893333,5893333,5893333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,160840},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388500,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1072] = {
	 -- 层数
	floor =  1072,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {88800000,444000,5920000,5920000,5920000,5920000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,160960},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388510,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1073] = {
	 -- 层数
	floor =  1073,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {89200000,446000,5946667,5946667,5946667,5946667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,161080},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388520,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1074] = {
	 -- 层数
	floor =  1074,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {89600000,448000,5973333,5973333,5973333,5973333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,161200},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388530,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1075] = {
	 -- 层数
	floor =  1075,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {90000000,450000,6000000,6000000,6000000,6000000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,161320},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388540,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1076] = {
	 -- 层数
	floor =  1076,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {90400000,452000,6026667,6026667,6026667,6026667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,161440},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388550,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1077] = {
	 -- 层数
	floor =  1077,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {90800000,454000,6053333,6053333,6053333,6053333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,161560},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388560,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1078] = {
	 -- 层数
	floor =  1078,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {91200000,456000,6080000,6080000,6080000,6080000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,161680},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388570,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1079] = {
	 -- 层数
	floor =  1079,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {91600000,458000,6106667,6106667,6106667,6106667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,161800},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388580,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1080] = {
	 -- 层数
	floor =  1080,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {92000000,460000,6133333,6133333,6133333,6133333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,161920},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388590,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1081] = {
	 -- 层数
	floor =  1081,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {92400000,462000,6160000,6160000,6160000,6160000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,162040},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388600,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1082] = {
	 -- 层数
	floor =  1082,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {92800000,464000,6186667,6186667,6186667,6186667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,162160},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388610,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1083] = {
	 -- 层数
	floor =  1083,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {93200000,466000,6213333,6213333,6213333,6213333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,162280},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388620,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1084] = {
	 -- 层数
	floor =  1084,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {93600000,468000,6240000,6240000,6240000,6240000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,162400},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388630,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1085] = {
	 -- 层数
	floor =  1085,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {94000000,470000,6266667,6266667,6266667,6266667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,162520},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388640,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1086] = {
	 -- 层数
	floor =  1086,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {94400000,472000,6293333,6293333,6293333,6293333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,162640},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388650,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1087] = {
	 -- 层数
	floor =  1087,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {94800000,474000,6320000,6320000,6320000,6320000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,162760},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388660,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1088] = {
	 -- 层数
	floor =  1088,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {95200000,476000,6346667,6346667,6346667,6346667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,162880},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388670,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1089] = {
	 -- 层数
	floor =  1089,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {95600000,478000,6373333,6373333,6373333,6373333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,163000},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388680,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1090] = {
	 -- 层数
	floor =  1090,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {96000000,480000,6400000,6400000,6400000,6400000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,163120},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388690,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1091] = {
	 -- 层数
	floor =  1091,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {96400000,482000,6426667,6426667,6426667,6426667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,163240},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388700,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1092] = {
	 -- 层数
	floor =  1092,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {96800000,484000,6453333,6453333,6453333,6453333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,163360},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388710,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1093] = {
	 -- 层数
	floor =  1093,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {97200000,486000,6480000,6480000,6480000,6480000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,163480},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388720,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1094] = {
	 -- 层数
	floor =  1094,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {97600000,488000,6506667,6506667,6506667,6506667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,163600},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388730,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1095] = {
	 -- 层数
	floor =  1095,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {98000000,490000,6533333,6533333,6533333,6533333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,163720},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388740,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1096] = {
	 -- 层数
	floor =  1096,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {98400000,492000,6560000,6560000,6560000,6560000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,163840},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388750,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1097] = {
	 -- 层数
	floor =  1097,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {98800000,494000,6586667,6586667,6586667,6586667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,163960},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388760,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1098] = {
	 -- 层数
	floor =  1098,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {99200000,496000,6613333,6613333,6613333,6613333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,164080},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388770,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1099] = {
	 -- 层数
	floor =  1099,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {114540000,572700,7636000,7636000,7636000,7636000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,164200},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388780,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1100] = {
	 -- 层数
	floor =  1100,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {100000000,500000,6666667,6666667,6666667,6666667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,164320},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388790,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1101] = {
	 -- 层数
	floor =  1101,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {101000000,505000,6733333,6733333,6733333,6733333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,164440},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388800,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1102] = {
	 -- 层数
	floor =  1102,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {102000000,510000,6800000,6800000,6800000,6800000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,164560},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388810,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1103] = {
	 -- 层数
	floor =  1103,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {103000000,515000,6866667,6866667,6866667,6866667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,164680},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388820,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1104] = {
	 -- 层数
	floor =  1104,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {104000000,520000,6933333,6933333,6933333,6933333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,164800},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388830,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1105] = {
	 -- 层数
	floor =  1105,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {105000000,525000,7000000,7000000,7000000,7000000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,164920},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388840,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1106] = {
	 -- 层数
	floor =  1106,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {106000000,530000,7066667,7066667,7066667,7066667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,165040},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388850,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1107] = {
	 -- 层数
	floor =  1107,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {107000000,535000,7133333,7133333,7133333,7133333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,165160},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388860,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1108] = {
	 -- 层数
	floor =  1108,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {108000000,540000,7200000,7200000,7200000,7200000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,165280},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388870,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1109] = {
	 -- 层数
	floor =  1109,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {109000000,545000,7266667,7266667,7266667,7266667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,165400},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388880,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1110] = {
	 -- 层数
	floor =  1110,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {110000000,550000,7333333,7333333,7333333,7333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,165520},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388890,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1111] = {
	 -- 层数
	floor =  1111,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {111000000,555000,7400000,7400000,7400000,7400000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,165640},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388900,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1112] = {
	 -- 层数
	floor =  1112,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {112000000,560000,7466667,7466667,7466667,7466667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,165760},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388910,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1113] = {
	 -- 层数
	floor =  1113,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {113000000,565000,7533333,7533333,7533333,7533333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,165880},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388920,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1114] = {
	 -- 层数
	floor =  1114,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {114000000,570000,7600000,7600000,7600000,7600000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,166000},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388930,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1115] = {
	 -- 层数
	floor =  1115,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {115000000,575000,7666667,7666667,7666667,7666667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,166120},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388940,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1116] = {
	 -- 层数
	floor =  1116,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {116000000,580000,7733333,7733333,7733333,7733333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,166240},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388950,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1117] = {
	 -- 层数
	floor =  1117,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {117000000,585000,7800000,7800000,7800000,7800000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,166360},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388960,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1118] = {
	 -- 层数
	floor =  1118,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {118000000,590000,7866667,7866667,7866667,7866667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,166480},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388970,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1119] = {
	 -- 层数
	floor =  1119,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {119000000,595000,7933333,7933333,7933333,7933333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,166600},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388980,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1120] = {
	 -- 层数
	floor =  1120,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {120000000,600000,8000000,8000000,8000000,8000000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,166720},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  388990,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1121] = {
	 -- 层数
	floor =  1121,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {121000000,605000,8066667,8066667,8066667,8066667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,166840},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389000,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1122] = {
	 -- 层数
	floor =  1122,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {122000000,610000,8133333,8133333,8133333,8133333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,166960},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389010,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1123] = {
	 -- 层数
	floor =  1123,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {123000000,615000,8200000,8200000,8200000,8200000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,167080},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389020,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1124] = {
	 -- 层数
	floor =  1124,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {124000000,620000,8266667,8266667,8266667,8266667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,167200},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389030,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1125] = {
	 -- 层数
	floor =  1125,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {125000000,625000,8333333,8333333,8333333,8333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,167320},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389040,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1126] = {
	 -- 层数
	floor =  1126,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {126000000,630000,8400000,8400000,8400000,8400000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,167440},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389050,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1127] = {
	 -- 层数
	floor =  1127,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {127000000,635000,8466667,8466667,8466667,8466667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,167560},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389060,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1128] = {
	 -- 层数
	floor =  1128,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {128000000,640000,8533333,8533333,8533333,8533333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,167680},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389070,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1129] = {
	 -- 层数
	floor =  1129,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {129000000,645000,8600000,8600000,8600000,8600000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,167800},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389080,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1130] = {
	 -- 层数
	floor =  1130,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {130000000,650000,8666667,8666667,8666667,8666667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,167920},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389090,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1131] = {
	 -- 层数
	floor =  1131,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {131000000,655000,8733333,8733333,8733333,8733333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,168040},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389100,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1132] = {
	 -- 层数
	floor =  1132,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {132000000,660000,8800000,8800000,8800000,8800000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,168160},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389110,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1133] = {
	 -- 层数
	floor =  1133,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {133000000,665000,8866667,8866667,8866667,8866667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,168280},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389120,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1134] = {
	 -- 层数
	floor =  1134,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {134000000,670000,8933333,8933333,8933333,8933333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,168400},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389130,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1135] = {
	 -- 层数
	floor =  1135,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {135000000,675000,9000000,9000000,9000000,9000000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,168520},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389140,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1136] = {
	 -- 层数
	floor =  1136,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {136000000,680000,9066667,9066667,9066667,9066667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,168640},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389150,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1137] = {
	 -- 层数
	floor =  1137,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {137000000,685000,9133333,9133333,9133333,9133333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,168760},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389160,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1138] = {
	 -- 层数
	floor =  1138,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {138000000,690000,9200000,9200000,9200000,9200000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,168880},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389170,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1139] = {
	 -- 层数
	floor =  1139,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {139000000,695000,9266667,9266667,9266667,9266667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,169000},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389180,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1140] = {
	 -- 层数
	floor =  1140,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {140000000,700000,9333333,9333333,9333333,9333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,169120},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389190,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1141] = {
	 -- 层数
	floor =  1141,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {141000000,705000,9400000,9400000,9400000,9400000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,169240},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389200,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1142] = {
	 -- 层数
	floor =  1142,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {142000000,710000,9466667,9466667,9466667,9466667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,169360},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389210,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1143] = {
	 -- 层数
	floor =  1143,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {143000000,715000,9533333,9533333,9533333,9533333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,169480},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389220,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1144] = {
	 -- 层数
	floor =  1144,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {144000000,720000,9600000,9600000,9600000,9600000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,169600},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389230,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1145] = {
	 -- 层数
	floor =  1145,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {145000000,725000,9666667,9666667,9666667,9666667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,169720},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389240,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1146] = {
	 -- 层数
	floor =  1146,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {146000000,730000,9733333,9733333,9733333,9733333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,169840},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389250,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1147] = {
	 -- 层数
	floor =  1147,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {147000000,735000,9800000,9800000,9800000,9800000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,169960},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389260,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1148] = {
	 -- 层数
	floor =  1148,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {148000000,740000,9866667,9866667,9866667,9866667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,170080},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389270,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1149] = {
	 -- 层数
	floor =  1149,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {162500000,812500,10833333,10833333,10833333,10833333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,170200},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389280,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1150] = {
	 -- 层数
	floor =  1150,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {150000000,750000,10000000,10000000,10000000,10000000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,170320},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389290,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1151] = {
	 -- 层数
	floor =  1151,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {151000000,755000,10066667,10066667,10066667,10066667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,170440},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389300,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1152] = {
	 -- 层数
	floor =  1152,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {152000000,760000,10133333,10133333,10133333,10133333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,170560},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389310,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1153] = {
	 -- 层数
	floor =  1153,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {153000000,765000,10200000,10200000,10200000,10200000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,170680},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389320,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1154] = {
	 -- 层数
	floor =  1154,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {154000000,770000,10266667,10266667,10266667,10266667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,170800},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389330,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1155] = {
	 -- 层数
	floor =  1155,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {155000000,775000,10333333,10333333,10333333,10333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,170920},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389340,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1156] = {
	 -- 层数
	floor =  1156,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {156000000,780000,10400000,10400000,10400000,10400000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,171040},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389350,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1157] = {
	 -- 层数
	floor =  1157,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {157000000,785000,10466667,10466667,10466667,10466667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,171160},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389360,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1158] = {
	 -- 层数
	floor =  1158,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {158000000,790000,10533333,10533333,10533333,10533333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,171280},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389370,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1159] = {
	 -- 层数
	floor =  1159,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {159000000,795000,10600000,10600000,10600000,10600000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,171400},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389380,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1160] = {
	 -- 层数
	floor =  1160,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {160000000,800000,10666667,10666667,10666667,10666667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,171520},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389390,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1161] = {
	 -- 层数
	floor =  1161,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {161000000,805000,10733333,10733333,10733333,10733333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,171650},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389400,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1162] = {
	 -- 层数
	floor =  1162,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {162000000,810000,10800000,10800000,10800000,10800000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,171780},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389410,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1163] = {
	 -- 层数
	floor =  1163,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {163000000,815000,10866667,10866667,10866667,10866667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,171910},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389420,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1164] = {
	 -- 层数
	floor =  1164,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {164000000,820000,10933333,10933333,10933333,10933333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,172040},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389430,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1165] = {
	 -- 层数
	floor =  1165,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {165000000,825000,11000000,11000000,11000000,11000000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,172170},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389440,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1166] = {
	 -- 层数
	floor =  1166,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {166000000,830000,11066667,11066667,11066667,11066667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,172300},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389450,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1167] = {
	 -- 层数
	floor =  1167,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {167000000,835000,11133333,11133333,11133333,11133333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,172430},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389460,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1168] = {
	 -- 层数
	floor =  1168,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {168000000,840000,11200000,11200000,11200000,11200000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,172560},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389470,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1169] = {
	 -- 层数
	floor =  1169,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {169000000,845000,11266667,11266667,11266667,11266667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,172690},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389480,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1170] = {
	 -- 层数
	floor =  1170,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {170000000,850000,11333333,11333333,11333333,11333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,172820},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389490,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1171] = {
	 -- 层数
	floor =  1171,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {171000000,855000,11400000,11400000,11400000,11400000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,172950},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389500,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1172] = {
	 -- 层数
	floor =  1172,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {172000000,860000,11466667,11466667,11466667,11466667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,173080},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389510,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1173] = {
	 -- 层数
	floor =  1173,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {173000000,865000,11533333,11533333,11533333,11533333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,173210},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389520,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1174] = {
	 -- 层数
	floor =  1174,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {174000000,870000,11600000,11600000,11600000,11600000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,173340},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389530,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1175] = {
	 -- 层数
	floor =  1175,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {175000000,875000,11666667,11666667,11666667,11666667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,173470},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389540,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1176] = {
	 -- 层数
	floor =  1176,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {176000000,880000,11733333,11733333,11733333,11733333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,173600},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389550,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1177] = {
	 -- 层数
	floor =  1177,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {177000000,885000,11800000,11800000,11800000,11800000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,173730},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389560,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1178] = {
	 -- 层数
	floor =  1178,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {178000000,890000,11866667,11866667,11866667,11866667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,173860},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389570,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1179] = {
	 -- 层数
	floor =  1179,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {179000000,895000,11933333,11933333,11933333,11933333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,173990},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389580,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1180] = {
	 -- 层数
	floor =  1180,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {180000000,900000,12000000,12000000,12000000,12000000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,174120},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389590,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1181] = {
	 -- 层数
	floor =  1181,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {181000000,905000,12066667,12066667,12066667,12066667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,174250},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389600,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1182] = {
	 -- 层数
	floor =  1182,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {182000000,910000,12133333,12133333,12133333,12133333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,174380},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389610,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1183] = {
	 -- 层数
	floor =  1183,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {183000000,915000,12200000,12200000,12200000,12200000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,174510},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389620,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1184] = {
	 -- 层数
	floor =  1184,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {184000000,920000,12266667,12266667,12266667,12266667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,174640},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389630,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1185] = {
	 -- 层数
	floor =  1185,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {185000000,925000,12333333,12333333,12333333,12333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,174770},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389640,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1186] = {
	 -- 层数
	floor =  1186,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {186000000,930000,12400000,12400000,12400000,12400000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,174900},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389650,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1187] = {
	 -- 层数
	floor =  1187,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {187000000,935000,12466667,12466667,12466667,12466667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,175030},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389660,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1188] = {
	 -- 层数
	floor =  1188,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {188000000,940000,12533333,12533333,12533333,12533333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,175160},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389670,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1189] = {
	 -- 层数
	floor =  1189,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {189000000,945000,12600000,12600000,12600000,12600000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,175290},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389680,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1190] = {
	 -- 层数
	floor =  1190,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {190000000,950000,12666667,12666667,12666667,12666667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,175420},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389690,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1191] = {
	 -- 层数
	floor =  1191,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {191000000,955000,12733333,12733333,12733333,12733333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,175550},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389700,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1192] = {
	 -- 层数
	floor =  1192,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {192000000,960000,12800000,12800000,12800000,12800000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,175680},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389710,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1193] = {
	 -- 层数
	floor =  1193,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {193000000,965000,12866667,12866667,12866667,12866667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,175810},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389720,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1194] = {
	 -- 层数
	floor =  1194,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {194000000,970000,12933333,12933333,12933333,12933333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,175940},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389730,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1195] = {
	 -- 层数
	floor =  1195,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {195000000,975000,13000000,13000000,13000000,13000000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,176070},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389740,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1196] = {
	 -- 层数
	floor =  1196,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {196000000,980000,13066667,13066667,13066667,13066667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,176200},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389750,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1197] = {
	 -- 层数
	floor =  1197,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {197000000,985000,13133333,13133333,13133333,13133333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,176330},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389760,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1198] = {
	 -- 层数
	floor =  1198,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {198000000,990000,13200000,13200000,13200000,13200000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,176460},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389770,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1199] = {
	 -- 层数
	floor =  1199,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {228900000,1144500,15260000,15260000,15260000,15260000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,176590},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389780,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1200] = {
	 -- 层数
	floor =  1200,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {200000000,1000000,13333333,13333333,13333333,13333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,176720},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389790,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1201] = {
	 -- 层数
	floor =  1201,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {201500000,1007500,13433333,13433333,13433333,13433333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,176850},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389800,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1202] = {
	 -- 层数
	floor =  1202,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {203000000,1015000,13533333,13533333,13533333,13533333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,176980},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389810,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1203] = {
	 -- 层数
	floor =  1203,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {204500000,1022500,13633333,13633333,13633333,13633333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,177110},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389820,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1204] = {
	 -- 层数
	floor =  1204,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {206000000,1030000,13733333,13733333,13733333,13733333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,177240},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389830,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1205] = {
	 -- 层数
	floor =  1205,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {207500000,1037500,13833333,13833333,13833333,13833333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,177370},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389840,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1206] = {
	 -- 层数
	floor =  1206,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {209000000,1045000,13933333,13933333,13933333,13933333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,177500},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389850,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1207] = {
	 -- 层数
	floor =  1207,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {210500000,1052500,14033333,14033333,14033333,14033333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,177630},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389860,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1208] = {
	 -- 层数
	floor =  1208,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {212000000,1060000,14133333,14133333,14133333,14133333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,177760},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389870,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1209] = {
	 -- 层数
	floor =  1209,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {213500000,1067500,14233333,14233333,14233333,14233333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,177890},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389880,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1210] = {
	 -- 层数
	floor =  1210,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {215000000,1075000,14333333,14333333,14333333,14333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,178020},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389890,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1211] = {
	 -- 层数
	floor =  1211,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {216500000,1082500,14433333,14433333,14433333,14433333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,178150},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389900,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1212] = {
	 -- 层数
	floor =  1212,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {218000000,1090000,14533333,14533333,14533333,14533333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,178280},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389910,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1213] = {
	 -- 层数
	floor =  1213,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {219500000,1097500,14633333,14633333,14633333,14633333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,178410},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389920,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1214] = {
	 -- 层数
	floor =  1214,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {221000000,1105000,14733333,14733333,14733333,14733333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,178540},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389930,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1215] = {
	 -- 层数
	floor =  1215,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {222500000,1112500,14833333,14833333,14833333,14833333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,178670},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389940,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1216] = {
	 -- 层数
	floor =  1216,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {224000000,1120000,14933333,14933333,14933333,14933333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,178800},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389950,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1217] = {
	 -- 层数
	floor =  1217,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {225500000,1127500,15033333,15033333,15033333,15033333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,178930},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389960,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1218] = {
	 -- 层数
	floor =  1218,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {227000000,1135000,15133333,15133333,15133333,15133333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,179060},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389970,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1219] = {
	 -- 层数
	floor =  1219,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {228500000,1142500,15233333,15233333,15233333,15233333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,179190},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389980,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1220] = {
	 -- 层数
	floor =  1220,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {230000000,1150000,15333333,15333333,15333333,15333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,179320},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  389990,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1221] = {
	 -- 层数
	floor =  1221,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {231500000,1157500,15433333,15433333,15433333,15433333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,179450},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390000,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1222] = {
	 -- 层数
	floor =  1222,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {233000000,1165000,15533333,15533333,15533333,15533333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,179580},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390010,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1223] = {
	 -- 层数
	floor =  1223,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {234500000,1172500,15633333,15633333,15633333,15633333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,179710},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390020,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1224] = {
	 -- 层数
	floor =  1224,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {236000000,1180000,15733333,15733333,15733333,15733333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,179840},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390030,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1225] = {
	 -- 层数
	floor =  1225,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {237500000,1187500,15833333,15833333,15833333,15833333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,179970},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390040,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1226] = {
	 -- 层数
	floor =  1226,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {239000000,1195000,15933333,15933333,15933333,15933333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,180100},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390050,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1227] = {
	 -- 层数
	floor =  1227,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {240500000,1202500,16033333,16033333,16033333,16033333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,180230},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390060,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1228] = {
	 -- 层数
	floor =  1228,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {242000000,1210000,16133333,16133333,16133333,16133333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,180360},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390070,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1229] = {
	 -- 层数
	floor =  1229,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {243500000,1217500,16233333,16233333,16233333,16233333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,180490},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390080,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1230] = {
	 -- 层数
	floor =  1230,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {245000000,1225000,16333333,16333333,16333333,16333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,180620},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390090,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1231] = {
	 -- 层数
	floor =  1231,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {246500000,1232500,16433333,16433333,16433333,16433333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,180750},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390100,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1232] = {
	 -- 层数
	floor =  1232,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {248000000,1240000,16533333,16533333,16533333,16533333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,180880},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390110,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1233] = {
	 -- 层数
	floor =  1233,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {249500000,1247500,16633333,16633333,16633333,16633333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,181010},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390120,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1234] = {
	 -- 层数
	floor =  1234,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {251000000,1255000,16733333,16733333,16733333,16733333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,181140},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390130,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1235] = {
	 -- 层数
	floor =  1235,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {252500000,1262500,16833333,16833333,16833333,16833333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,181270},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390140,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1236] = {
	 -- 层数
	floor =  1236,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {254000000,1270000,16933333,16933333,16933333,16933333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,181400},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390150,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1237] = {
	 -- 层数
	floor =  1237,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {255500000,1277500,17033333,17033333,17033333,17033333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,181530},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390160,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1238] = {
	 -- 层数
	floor =  1238,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {257000000,1285000,17133333,17133333,17133333,17133333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,181660},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390170,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1239] = {
	 -- 层数
	floor =  1239,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {258500000,1292500,17233333,17233333,17233333,17233333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,181790},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390180,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1240] = {
	 -- 层数
	floor =  1240,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {260000000,1300000,17333333,17333333,17333333,17333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,181920},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390190,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1241] = {
	 -- 层数
	floor =  1241,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {261500000,1307500,17433333,17433333,17433333,17433333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,182050},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390200,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1242] = {
	 -- 层数
	floor =  1242,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {263000000,1315000,17533333,17533333,17533333,17533333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,182180},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390210,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1243] = {
	 -- 层数
	floor =  1243,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {264500000,1322500,17633333,17633333,17633333,17633333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,182310},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390220,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1244] = {
	 -- 层数
	floor =  1244,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {266000000,1330000,17733333,17733333,17733333,17733333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,182440},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390230,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1245] = {
	 -- 层数
	floor =  1245,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {267500000,1337500,17833333,17833333,17833333,17833333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,182570},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390240,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1246] = {
	 -- 层数
	floor =  1246,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {269000000,1345000,17933333,17933333,17933333,17933333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,182700},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390250,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1247] = {
	 -- 层数
	floor =  1247,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {270500000,1352500,18033333,18033333,18033333,18033333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,182830},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390260,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1248] = {
	 -- 层数
	floor =  1248,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {272000000,1360000,18133333,18133333,18133333,18133333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,182960},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390270,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1249] = {
	 -- 层数
	floor =  1249,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {295400000,1477000,19693333,19693333,19693333,19693333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,183090},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390280,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1250] = {
	 -- 层数
	floor =  1250,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {275000000,1375000,18333333,18333333,18333333,18333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,183220},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390290,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1251] = {
	 -- 层数
	floor =  1251,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {276500000,1382500,18433333,18433333,18433333,18433333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,183350},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390300,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1252] = {
	 -- 层数
	floor =  1252,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {278000000,1390000,18533333,18533333,18533333,18533333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,183480},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390310,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1253] = {
	 -- 层数
	floor =  1253,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {279500000,1397500,18633333,18633333,18633333,18633333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,183610},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390320,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1254] = {
	 -- 层数
	floor =  1254,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {281000000,1405000,18733333,18733333,18733333,18733333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,183740},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390330,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1255] = {
	 -- 层数
	floor =  1255,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {282500000,1412500,18833333,18833333,18833333,18833333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,183870},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390340,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1256] = {
	 -- 层数
	floor =  1256,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {284000000,1420000,18933333,18933333,18933333,18933333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,184000},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390350,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1257] = {
	 -- 层数
	floor =  1257,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {285500000,1427500,19033333,19033333,19033333,19033333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,184130},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390360,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1258] = {
	 -- 层数
	floor =  1258,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {287000000,1435000,19133333,19133333,19133333,19133333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,184260},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390370,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1259] = {
	 -- 层数
	floor =  1259,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {288500000,1442500,19233333,19233333,19233333,19233333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,184390},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390380,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1260] = {
	 -- 层数
	floor =  1260,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {290000000,1450000,19333333,19333333,19333333,19333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,184520},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390390,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1261] = {
	 -- 层数
	floor =  1261,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {291500000,1457500,19433333,19433333,19433333,19433333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,184650},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390400,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1262] = {
	 -- 层数
	floor =  1262,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {293000000,1465000,19533333,19533333,19533333,19533333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,184780},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390410,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1263] = {
	 -- 层数
	floor =  1263,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {294500000,1472500,19633333,19633333,19633333,19633333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,184910},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390420,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1264] = {
	 -- 层数
	floor =  1264,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {296000000,1480000,19733333,19733333,19733333,19733333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,185040},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390430,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1265] = {
	 -- 层数
	floor =  1265,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {297500000,1487500,19833333,19833333,19833333,19833333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,185170},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390440,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1266] = {
	 -- 层数
	floor =  1266,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {299000000,1495000,19933333,19933333,19933333,19933333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,185300},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390450,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1267] = {
	 -- 层数
	floor =  1267,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {300500000,1502500,20033333,20033333,20033333,20033333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,185430},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390460,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1268] = {
	 -- 层数
	floor =  1268,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {302000000,1510000,20133333,20133333,20133333,20133333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,185560},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390470,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1269] = {
	 -- 层数
	floor =  1269,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {303500000,1517500,20233333,20233333,20233333,20233333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,185690},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390480,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1270] = {
	 -- 层数
	floor =  1270,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {305000000,1525000,20333333,20333333,20333333,20333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,185820},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390490,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1271] = {
	 -- 层数
	floor =  1271,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {306500000,1532500,20433333,20433333,20433333,20433333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,185960},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390500,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1272] = {
	 -- 层数
	floor =  1272,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {308000000,1540000,20533333,20533333,20533333,20533333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,186100},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390510,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1273] = {
	 -- 层数
	floor =  1273,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {309500000,1547500,20633333,20633333,20633333,20633333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,186240},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390520,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1274] = {
	 -- 层数
	floor =  1274,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {311000000,1555000,20733333,20733333,20733333,20733333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,186380},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390530,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1275] = {
	 -- 层数
	floor =  1275,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {312500000,1562500,20833333,20833333,20833333,20833333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,186520},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390540,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1276] = {
	 -- 层数
	floor =  1276,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {314000000,1570000,20933333,20933333,20933333,20933333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,186660},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390550,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1277] = {
	 -- 层数
	floor =  1277,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {315500000,1577500,21033333,21033333,21033333,21033333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,186800},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390560,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1278] = {
	 -- 层数
	floor =  1278,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {317000000,1585000,21133333,21133333,21133333,21133333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,186940},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390570,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1279] = {
	 -- 层数
	floor =  1279,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {318500000,1592500,21233333,21233333,21233333,21233333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,187080},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390580,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1280] = {
	 -- 层数
	floor =  1280,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {320000000,1600000,21333333,21333333,21333333,21333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,187220},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390590,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1281] = {
	 -- 层数
	floor =  1281,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {321500000,1607500,21433333,21433333,21433333,21433333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,187360},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390600,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1282] = {
	 -- 层数
	floor =  1282,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {323000000,1615000,21533333,21533333,21533333,21533333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,187500},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390610,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1283] = {
	 -- 层数
	floor =  1283,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {324500000,1622500,21633333,21633333,21633333,21633333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,187640},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390620,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1284] = {
	 -- 层数
	floor =  1284,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {326000000,1630000,21733333,21733333,21733333,21733333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,187780},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390630,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1285] = {
	 -- 层数
	floor =  1285,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {327500000,1637500,21833333,21833333,21833333,21833333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,187920},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390640,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1286] = {
	 -- 层数
	floor =  1286,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {329000000,1645000,21933333,21933333,21933333,21933333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,188060},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390650,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1287] = {
	 -- 层数
	floor =  1287,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {330500000,1652500,22033333,22033333,22033333,22033333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,188200},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390660,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1288] = {
	 -- 层数
	floor =  1288,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {332000000,1660000,22133333,22133333,22133333,22133333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,188340},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390670,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1289] = {
	 -- 层数
	floor =  1289,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {333500000,1667500,22233333,22233333,22233333,22233333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,188480},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390680,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1290] = {
	 -- 层数
	floor =  1290,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {335000000,1675000,22333333,22333333,22333333,22333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,188620},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390690,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1291] = {
	 -- 层数
	floor =  1291,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {336500000,1682500,22433333,22433333,22433333,22433333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,188760},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390700,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1292] = {
	 -- 层数
	floor =  1292,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {338000000,1690000,22533333,22533333,22533333,22533333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,188900},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390710,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1293] = {
	 -- 层数
	floor =  1293,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {339500000,1697500,22633333,22633333,22633333,22633333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,189040},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390720,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1294] = {
	 -- 层数
	floor =  1294,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {341000000,1705000,22733333,22733333,22733333,22733333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,189180},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390730,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1295] = {
	 -- 层数
	floor =  1295,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {342500000,1712500,22833333,22833333,22833333,22833333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,189320},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390740,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1296] = {
	 -- 层数
	floor =  1296,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {344000000,1720000,22933333,22933333,22933333,22933333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,189460},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390750,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1297] = {
	 -- 层数
	floor =  1297,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {345500000,1727500,23033333,23033333,23033333,23033333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,189600},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390760,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1298] = {
	 -- 层数
	floor =  1298,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {347000000,1735000,23133333,23133333,23133333,23133333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,189740},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390770,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1299] = {
	 -- 层数
	floor =  1299,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {390400000,1952000,26026667,26026667,26026667,26026667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,189880},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390780,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1300] = {
	 -- 层数
	floor =  1300,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {350000000,1750000,23333333,23333333,23333333,23333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,190020},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390790,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1301] = {
	 -- 层数
	floor =  1301,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {351500000,1757500,23433333,23433333,23433333,23433333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,190160},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390800,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1302] = {
	 -- 层数
	floor =  1302,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {353000000,1765000,23533333,23533333,23533333,23533333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,190300},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390810,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1303] = {
	 -- 层数
	floor =  1303,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {354500000,1772500,23633333,23633333,23633333,23633333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,190440},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390820,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1304] = {
	 -- 层数
	floor =  1304,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {356000000,1780000,23733333,23733333,23733333,23733333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,190580},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390830,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1305] = {
	 -- 层数
	floor =  1305,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {357500000,1787500,23833333,23833333,23833333,23833333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,190720},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390840,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1306] = {
	 -- 层数
	floor =  1306,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {359000000,1795000,23933333,23933333,23933333,23933333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,190860},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390850,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1307] = {
	 -- 层数
	floor =  1307,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {360500000,1802500,24033333,24033333,24033333,24033333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,191000},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390860,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1308] = {
	 -- 层数
	floor =  1308,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {362000000,1810000,24133333,24133333,24133333,24133333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,191140},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390870,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1309] = {
	 -- 层数
	floor =  1309,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {363500000,1817500,24233333,24233333,24233333,24233333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,191280},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390880,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1310] = {
	 -- 层数
	floor =  1310,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {365000000,1825000,24333333,24333333,24333333,24333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,191420},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390890,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1311] = {
	 -- 层数
	floor =  1311,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {366500000,1832500,24433333,24433333,24433333,24433333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,191560},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390900,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1312] = {
	 -- 层数
	floor =  1312,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {368000000,1840000,24533333,24533333,24533333,24533333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,191700},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390910,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1313] = {
	 -- 层数
	floor =  1313,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {369500000,1847500,24633333,24633333,24633333,24633333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,191840},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390920,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1314] = {
	 -- 层数
	floor =  1314,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {371000000,1855000,24733333,24733333,24733333,24733333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,191980},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390930,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1315] = {
	 -- 层数
	floor =  1315,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {372500000,1862500,24833333,24833333,24833333,24833333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,192120},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390940,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1316] = {
	 -- 层数
	floor =  1316,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {374000000,1870000,24933333,24933333,24933333,24933333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,192260},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390950,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1317] = {
	 -- 层数
	floor =  1317,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {375500000,1877500,25033333,25033333,25033333,25033333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,192400},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390960,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1318] = {
	 -- 层数
	floor =  1318,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {377000000,1885000,25133333,25133333,25133333,25133333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,192540},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390970,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1319] = {
	 -- 层数
	floor =  1319,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {378500000,1892500,25233333,25233333,25233333,25233333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,192680},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390980,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1320] = {
	 -- 层数
	floor =  1320,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {380000000,1900000,25333333,25333333,25333333,25333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,192820},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  390990,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1321] = {
	 -- 层数
	floor =  1321,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {381500000,1907500,25433333,25433333,25433333,25433333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,192960},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391000,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1322] = {
	 -- 层数
	floor =  1322,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {383000000,1915000,25533333,25533333,25533333,25533333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,193100},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391010,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1323] = {
	 -- 层数
	floor =  1323,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {384500000,1922500,25633333,25633333,25633333,25633333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,193240},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391020,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1324] = {
	 -- 层数
	floor =  1324,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {386000000,1930000,25733333,25733333,25733333,25733333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,193380},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391030,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1325] = {
	 -- 层数
	floor =  1325,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {387500000,1937500,25833333,25833333,25833333,25833333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,193520},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391040,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1326] = {
	 -- 层数
	floor =  1326,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {389000000,1945000,25933333,25933333,25933333,25933333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,193660},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391050,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1327] = {
	 -- 层数
	floor =  1327,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {390500000,1952500,26033333,26033333,26033333,26033333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,193800},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391060,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1328] = {
	 -- 层数
	floor =  1328,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {392000000,1960000,26133333,26133333,26133333,26133333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,193940},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391070,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1329] = {
	 -- 层数
	floor =  1329,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {393500000,1967500,26233333,26233333,26233333,26233333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,194080},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391080,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1330] = {
	 -- 层数
	floor =  1330,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {395000000,1975000,26333333,26333333,26333333,26333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,194220},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391090,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1331] = {
	 -- 层数
	floor =  1331,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {396500000,1982500,26433333,26433333,26433333,26433333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,194360},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391100,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1332] = {
	 -- 层数
	floor =  1332,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {398000000,1990000,26533333,26533333,26533333,26533333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,194500},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391110,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1333] = {
	 -- 层数
	floor =  1333,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {399500000,1997500,26633333,26633333,26633333,26633333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,194640},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391120,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1334] = {
	 -- 层数
	floor =  1334,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {401000000,2005000,26733333,26733333,26733333,26733333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,194780},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391130,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1335] = {
	 -- 层数
	floor =  1335,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {402500000,2012500,26833333,26833333,26833333,26833333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,194920},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391140,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1336] = {
	 -- 层数
	floor =  1336,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {404000000,2020000,26933333,26933333,26933333,26933333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,195060},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391150,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1337] = {
	 -- 层数
	floor =  1337,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {405500000,2027500,27033333,27033333,27033333,27033333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,195200},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391160,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1338] = {
	 -- 层数
	floor =  1338,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {407000000,2035000,27133333,27133333,27133333,27133333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,195340},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391170,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1339] = {
	 -- 层数
	floor =  1339,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {408500000,2042500,27233333,27233333,27233333,27233333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,195480},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391180,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1340] = {
	 -- 层数
	floor =  1340,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {410000000,2050000,27333333,27333333,27333333,27333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,195620},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391190,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1341] = {
	 -- 层数
	floor =  1341,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {411500000,2057500,27433333,27433333,27433333,27433333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,195760},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391200,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1342] = {
	 -- 层数
	floor =  1342,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {413000000,2065000,27533333,27533333,27533333,27533333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,195900},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391210,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1343] = {
	 -- 层数
	floor =  1343,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {414500000,2072500,27633333,27633333,27633333,27633333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,196040},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391220,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1344] = {
	 -- 层数
	floor =  1344,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {416000000,2080000,27733333,27733333,27733333,27733333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,196180},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391230,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1345] = {
	 -- 层数
	floor =  1345,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {417500000,2087500,27833333,27833333,27833333,27833333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,196320},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391240,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1346] = {
	 -- 层数
	floor =  1346,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {419000000,2095000,27933333,27933333,27933333,27933333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,196460},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391250,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1347] = {
	 -- 层数
	floor =  1347,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {420500000,2102500,28033333,28033333,28033333,28033333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,196600},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391260,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1348] = {
	 -- 层数
	floor =  1348,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {422000000,2110000,28133333,28133333,28133333,28133333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,196740},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391270,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1349] = {
	 -- 层数
	floor =  1349,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {444700000,2223500,29646667,29646667,29646667,29646667,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,196880},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391280,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1350] = {
	 -- 层数
	floor =  1350,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {425000000,2125000,28333333,28333333,28333333,28333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,197020},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391290,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1351] = {
	 -- 层数
	floor =  1351,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {426500000,2132500,28433333,28433333,28433333,28433333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,197160},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391300,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1352] = {
	 -- 层数
	floor =  1352,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {428000000,2140000,28533333,28533333,28533333,28533333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,197300},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391310,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1353] = {
	 -- 层数
	floor =  1353,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {429500000,2147500,28633333,28633333,28633333,28633333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,197440},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391320,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1354] = {
	 -- 层数
	floor =  1354,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {431000000,2155000,28733333,28733333,28733333,28733333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,197580},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391330,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1355] = {
	 -- 层数
	floor =  1355,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {432500000,2162500,28833333,28833333,28833333,28833333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,197720},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391340,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1356] = {
	 -- 层数
	floor =  1356,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {434000000,2170000,28933333,28933333,28933333,28933333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,197860},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391350,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1357] = {
	 -- 层数
	floor =  1357,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {435500000,2177500,29033333,29033333,29033333,29033333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,198000},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391360,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1358] = {
	 -- 层数
	floor =  1358,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {437000000,2185000,29133333,29133333,29133333,29133333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,198140},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391370,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1359] = {
	 -- 层数
	floor =  1359,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {438500000,2192500,29233333,29233333,29233333,29233333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,198280},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391380,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1360] = {
	 -- 层数
	floor =  1360,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {440000000,2200000,29333333,29333333,29333333,29333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,198420},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391390,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1361] = {
	 -- 层数
	floor =  1361,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {441500000,2207500,29433333,29433333,29433333,29433333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,198560},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391400,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1362] = {
	 -- 层数
	floor =  1362,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {443000000,2215000,29533333,29533333,29533333,29533333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,198700},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391410,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1363] = {
	 -- 层数
	floor =  1363,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {444500000,2222500,29633333,29633333,29633333,29633333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,198840},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391420,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1364] = {
	 -- 层数
	floor =  1364,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {446000000,2230000,29733333,29733333,29733333,29733333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,198980},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391430,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1365] = {
	 -- 层数
	floor =  1365,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {447500000,2237500,29833333,29833333,29833333,29833333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,199120},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391440,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1366] = {
	 -- 层数
	floor =  1366,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {449000000,2245000,29933333,29933333,29933333,29933333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,199260},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391450,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1367] = {
	 -- 层数
	floor =  1367,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {450500000,2252500,30033333,30033333,30033333,30033333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,199400},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391460,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1368] = {
	 -- 层数
	floor =  1368,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {452000000,2260000,30133333,30133333,30133333,30133333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,199540},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391470,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1369] = {
	 -- 层数
	floor =  1369,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {453500000,2267500,30233333,30233333,30233333,30233333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,199680},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391480,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1370] = {
	 -- 层数
	floor =  1370,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {455000000,2275000,30333333,30333333,30333333,30333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,199820},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391490,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1371] = {
	 -- 层数
	floor =  1371,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {456500000,2282500,30433333,30433333,30433333,30433333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,199960},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391500,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1372] = {
	 -- 层数
	floor =  1372,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {458000000,2290000,30533333,30533333,30533333,30533333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,200100},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391510,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1373] = {
	 -- 层数
	floor =  1373,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {459500000,2297500,30633333,30633333,30633333,30633333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,200250},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391520,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1374] = {
	 -- 层数
	floor =  1374,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {461000000,2305000,30733333,30733333,30733333,30733333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,200400},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391530,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1375] = {
	 -- 层数
	floor =  1375,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {462500000,2312500,30833333,30833333,30833333,30833333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,200550},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391540,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1376] = {
	 -- 层数
	floor =  1376,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {464000000,2320000,30933333,30933333,30933333,30933333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,200700},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391550,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1377] = {
	 -- 层数
	floor =  1377,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {465500000,2327500,31033333,31033333,31033333,31033333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,200850},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391560,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1378] = {
	 -- 层数
	floor =  1378,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {467000000,2335000,31133333,31133333,31133333,31133333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,201000},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391570,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1379] = {
	 -- 层数
	floor =  1379,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {468500000,2342500,31233333,31233333,31233333,31233333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,201150},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391580,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1380] = {
	 -- 层数
	floor =  1380,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {470000000,2350000,31333333,31333333,31333333,31333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,201300},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391590,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1381] = {
	 -- 层数
	floor =  1381,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {471500000,2357500,31433333,31433333,31433333,31433333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,201450},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391600,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1382] = {
	 -- 层数
	floor =  1382,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {473000000,2365000,31533333,31533333,31533333,31533333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,201600},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391610,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1383] = {
	 -- 层数
	floor =  1383,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {474500000,2372500,31633333,31633333,31633333,31633333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,201750},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391620,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1384] = {
	 -- 层数
	floor =  1384,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {476000000,2380000,31733333,31733333,31733333,31733333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,201900},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391630,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1385] = {
	 -- 层数
	floor =  1385,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {477500000,2387500,31833333,31833333,31833333,31833333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,202050},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391640,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1386] = {
	 -- 层数
	floor =  1386,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {479000000,2395000,31933333,31933333,31933333,31933333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,202200},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391650,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1387] = {
	 -- 层数
	floor =  1387,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {480500000,2402500,32033333,32033333,32033333,32033333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,202350},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391660,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1388] = {
	 -- 层数
	floor =  1388,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {482000000,2410000,32133333,32133333,32133333,32133333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,202500},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391670,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1389] = {
	 -- 层数
	floor =  1389,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {483500000,2417500,32233333,32233333,32233333,32233333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,202650},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391680,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1390] = {
	 -- 层数
	floor =  1390,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {485000000,2425000,32333333,32333333,32333333,32333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,202800},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391690,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1391] = {
	 -- 层数
	floor =  1391,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {486500000,2432500,32433333,32433333,32433333,32433333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,202950},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391700,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1392] = {
	 -- 层数
	floor =  1392,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {488000000,2440000,32533333,32533333,32533333,32533333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,203100},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391710,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1393] = {
	 -- 层数
	floor =  1393,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {489500000,2447500,32633333,32633333,32633333,32633333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,203250},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391720,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1394] = {
	 -- 层数
	floor =  1394,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {491000000,2455000,32733333,32733333,32733333,32733333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,203400},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391730,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1395] = {
	 -- 层数
	floor =  1395,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {492500000,2462500,32833333,32833333,32833333,32833333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,203550},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391740,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1396] = {
	 -- 层数
	floor =  1396,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {494000000,2470000,32933333,32933333,32933333,32933333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,203700},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391750,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1397] = {
	 -- 层数
	floor =  1397,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {495500000,2477500,33033333,33033333,33033333,33033333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,203850},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391760,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1398] = {
	 -- 层数
	floor =  1398,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {497000000,2485000,33133333,33133333,33133333,33133333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,204000},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391770,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1399] = {
	 -- 层数
	floor =  1399,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {573300000,2866500,38220000,38220000,38220000,38220000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,204150},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391780,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1400] = {
	 -- 层数
	floor =  1400,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {500000000,2500000,33333333,33333333,33333333,33333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,204300},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391790,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1401] = {
	 -- 层数
	floor =  1401,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {515000000,2575000,34333333,34333333,34333333,34333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,204450},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391800,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1402] = {
	 -- 层数
	floor =  1402,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {530000000,2650000,35333333,35333333,35333333,35333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,204600},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391810,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1403] = {
	 -- 层数
	floor =  1403,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {545000000,2725000,36333333,36333333,36333333,36333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,204750},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391820,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1404] = {
	 -- 层数
	floor =  1404,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {560000000,2800000,37333333,37333333,37333333,37333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,204900},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391830,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1405] = {
	 -- 层数
	floor =  1405,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {575000000,2875000,38333333,38333333,38333333,38333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,205050},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391840,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1406] = {
	 -- 层数
	floor =  1406,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {590000000,2950000,39333333,39333333,39333333,39333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,205200},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391850,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1407] = {
	 -- 层数
	floor =  1407,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {605000000,3025000,40333333,40333333,40333333,40333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,205350},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391860,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1408] = {
	 -- 层数
	floor =  1408,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {620000000,3100000,41333333,41333333,41333333,41333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,205500},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391870,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1409] = {
	 -- 层数
	floor =  1409,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {635000000,3175000,42333333,42333333,42333333,42333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,205650},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391880,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1410] = {
	 -- 层数
	floor =  1410,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {650000000,3250000,43333333,43333333,43333333,43333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,205800},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391890,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1411] = {
	 -- 层数
	floor =  1411,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {665000000,3325000,44333333,44333333,44333333,44333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,205950},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391900,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1412] = {
	 -- 层数
	floor =  1412,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {680000000,3400000,45333333,45333333,45333333,45333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,206100},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391910,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1413] = {
	 -- 层数
	floor =  1413,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {695000000,3475000,46333333,46333333,46333333,46333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,206250},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391920,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1414] = {
	 -- 层数
	floor =  1414,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {710000000,3550000,47333333,47333333,47333333,47333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,206400},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391930,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1415] = {
	 -- 层数
	floor =  1415,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {725000000,3625000,48333333,48333333,48333333,48333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,206550},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391940,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1416] = {
	 -- 层数
	floor =  1416,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {740000000,3700000,49333333,49333333,49333333,49333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,206700},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391950,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1417] = {
	 -- 层数
	floor =  1417,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {755000000,3775000,50333333,50333333,50333333,50333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,206850},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391960,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1418] = {
	 -- 层数
	floor =  1418,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {770000000,3850000,51333333,51333333,51333333,51333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,207000},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391970,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1419] = {
	 -- 层数
	floor =  1419,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {785000000,3925000,52333333,52333333,52333333,52333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,207150},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391980,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1420] = {
	 -- 层数
	floor =  1420,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {800000000,4000000,53333333,53333333,53333333,53333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,207300},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  391990,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1421] = {
	 -- 层数
	floor =  1421,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {815000000,4075000,54333333,54333333,54333333,54333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,207450},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392000,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1422] = {
	 -- 层数
	floor =  1422,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {830000000,4150000,55333333,55333333,55333333,55333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,207600},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392010,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1423] = {
	 -- 层数
	floor =  1423,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {845000000,4225000,56333333,56333333,56333333,56333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,207750},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392020,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1424] = {
	 -- 层数
	floor =  1424,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {860000000,4300000,57333333,57333333,57333333,57333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,207900},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392030,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1425] = {
	 -- 层数
	floor =  1425,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {875000000,4375000,58333333,58333333,58333333,58333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,208050},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392040,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1426] = {
	 -- 层数
	floor =  1426,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {890000000,4450000,59333333,59333333,59333333,59333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,208200},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392050,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1427] = {
	 -- 层数
	floor =  1427,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {905000000,4525000,60333333,60333333,60333333,60333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,208350},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392060,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1428] = {
	 -- 层数
	floor =  1428,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {920000000,4600000,61333333,61333333,61333333,61333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,208500},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392070,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1429] = {
	 -- 层数
	floor =  1429,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {935000000,4675000,62333333,62333333,62333333,62333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,208650},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392080,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1430] = {
	 -- 层数
	floor =  1430,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {950000000,4750000,63333333,63333333,63333333,63333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,208800},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392090,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1431] = {
	 -- 层数
	floor =  1431,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {965000000,4825000,64333333,64333333,64333333,64333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,208950},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392100,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1432] = {
	 -- 层数
	floor =  1432,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {980000000,4900000,65333333,65333333,65333333,65333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,209100},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392110,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1433] = {
	 -- 层数
	floor =  1433,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {995000000,4975000,66333333,66333333,66333333,66333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,209250},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392120,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1434] = {
	 -- 层数
	floor =  1434,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1010000000,5050000,67333333,67333333,67333333,67333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,209400},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392130,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1435] = {
	 -- 层数
	floor =  1435,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {1025000000,5125000,68333333,68333333,68333333,68333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,209550},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392140,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1436] = {
	 -- 层数
	floor =  1436,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1040000000,5200000,69333333,69333333,69333333,69333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,209700},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392150,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1437] = {
	 -- 层数
	floor =  1437,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1055000000,5275000,70333333,70333333,70333333,70333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,209850},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392160,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1438] = {
	 -- 层数
	floor =  1438,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1070000000,5350000,71333333,71333333,71333333,71333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,210000},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392170,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1439] = {
	 -- 层数
	floor =  1439,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1085000000,5425000,72333333,72333333,72333333,72333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,210150},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392180,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1440] = {
	 -- 层数
	floor =  1440,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {1100000000,5500000,73333333,73333333,73333333,73333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,210300},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392190,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1441] = {
	 -- 层数
	floor =  1441,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1115000000,5575000,74333333,74333333,74333333,74333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,210450},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392200,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1442] = {
	 -- 层数
	floor =  1442,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1130000000,5650000,75333333,75333333,75333333,75333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,210600},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392210,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1443] = {
	 -- 层数
	floor =  1443,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1145000000,5725000,76333333,76333333,76333333,76333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,210750},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392220,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1444] = {
	 -- 层数
	floor =  1444,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1160000000,5800000,77333333,77333333,77333333,77333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,210900},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392230,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1445] = {
	 -- 层数
	floor =  1445,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {1175000000,5875000,78333333,78333333,78333333,78333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,211050},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392240,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1446] = {
	 -- 层数
	floor =  1446,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1190000000,5950000,79333333,79333333,79333333,79333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,211200},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392250,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1447] = {
	 -- 层数
	floor =  1447,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1205000000,6025000,80333333,80333333,80333333,80333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,211350},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392260,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1448] = {
	 -- 层数
	floor =  1448,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1220000000,6100000,81333333,81333333,81333333,81333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,211500},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392270,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1449] = {
	 -- 层数
	floor =  1449,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1395600000,6978000,93040000,93040000,93040000,93040000,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,211650},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392280,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1450] = {
	 -- 层数
	floor =  1450,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {1250000000,6250000,83333333,83333333,83333333,83333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,211800},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392290,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1451] = {
	 -- 层数
	floor =  1451,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1265000000,6325000,84333333,84333333,84333333,84333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,211950},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392300,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1452] = {
	 -- 层数
	floor =  1452,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1280000000,6400000,85333333,85333333,85333333,85333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,212100},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392310,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1453] = {
	 -- 层数
	floor =  1453,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1295000000,6475000,86333333,86333333,86333333,86333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,212250},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392320,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1454] = {
	 -- 层数
	floor =  1454,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1310000000,6550000,87333333,87333333,87333333,87333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,212400},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392330,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1455] = {
	 -- 层数
	floor =  1455,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {1325000000,6625000,88333333,88333333,88333333,88333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,212550},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392340,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1456] = {
	 -- 层数
	floor =  1456,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1340000000,6700000,89333333,89333333,89333333,89333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,212700},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392350,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1457] = {
	 -- 层数
	floor =  1457,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1355000000,6775000,90333333,90333333,90333333,90333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,212850},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392360,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1458] = {
	 -- 层数
	floor =  1458,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1370000000,6850000,91333333,91333333,91333333,91333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,213000},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392370,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1459] = {
	 -- 层数
	floor =  1459,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1385000000,6925000,92333333,92333333,92333333,92333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,213150},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392380,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1460] = {
	 -- 层数
	floor =  1460,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {1400000000,7000000,93333333,93333333,93333333,93333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,213300},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392390,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1461] = {
	 -- 层数
	floor =  1461,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1415000000,7075000,94333333,94333333,94333333,94333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,213450},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392400,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1462] = {
	 -- 层数
	floor =  1462,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1430000000,7150000,95333333,95333333,95333333,95333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,213600},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392410,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1463] = {
	 -- 层数
	floor =  1463,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1445000000,7225000,96333333,96333333,96333333,96333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,213750},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392420,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1464] = {
	 -- 层数
	floor =  1464,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1460000000,7300000,97333333,97333333,97333333,97333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,213900},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392430,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1465] = {
	 -- 层数
	floor =  1465,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {1475000000,7375000,98333333,98333333,98333333,98333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,214050},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392440,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1466] = {
	 -- 层数
	floor =  1466,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1490000000,7450000,99333333,99333333,99333333,99333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,214200},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392450,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1467] = {
	 -- 层数
	floor =  1467,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1505000000,7525000,100333333,100333333,100333333,100333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,214350},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392460,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1468] = {
	 -- 层数
	floor =  1468,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1520000000,7600000,101333333,101333333,101333333,101333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,214510},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392470,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1469] = {
	 -- 层数
	floor =  1469,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1535000000,7675000,102333333,102333333,102333333,102333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,214670},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392480,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1470] = {
	 -- 层数
	floor =  1470,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {1550000000,7750000,103333333,103333333,103333333,103333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,214830},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392490,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1471] = {
	 -- 层数
	floor =  1471,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1565000000,7825000,104333333,104333333,104333333,104333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,214990},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392500,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1472] = {
	 -- 层数
	floor =  1472,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1580000000,7900000,105333333,105333333,105333333,105333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,215150},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392510,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1473] = {
	 -- 层数
	floor =  1473,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1595000000,7975000,106333333,106333333,106333333,106333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,215310},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392520,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1474] = {
	 -- 层数
	floor =  1474,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1610000000,8050000,107333333,107333333,107333333,107333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,215470},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392530,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1475] = {
	 -- 层数
	floor =  1475,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {1625000000,8125000,108333333,108333333,108333333,108333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,215630},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392540,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1476] = {
	 -- 层数
	floor =  1476,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1640000000,8200000,109333333,109333333,109333333,109333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,215790},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392550,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1477] = {
	 -- 层数
	floor =  1477,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1655000000,8275000,110333333,110333333,110333333,110333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,215950},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392560,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1478] = {
	 -- 层数
	floor =  1478,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1670000000,8350000,111333333,111333333,111333333,111333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,216110},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392570,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1479] = {
	 -- 层数
	floor =  1479,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1685000000,8425000,112333333,112333333,112333333,112333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,216270},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392580,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1480] = {
	 -- 层数
	floor =  1480,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {1700000000,8500000,113333333,113333333,113333333,113333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,216430},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392590,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1481] = {
	 -- 层数
	floor =  1481,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1715000000,8575000,114333333,114333333,114333333,114333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,216590},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392600,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1482] = {
	 -- 层数
	floor =  1482,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1730000000,8650000,115333333,115333333,115333333,115333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,216750},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392610,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1483] = {
	 -- 层数
	floor =  1483,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1745000000,8725000,116333333,116333333,116333333,116333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,216910},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392620,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1484] = {
	 -- 层数
	floor =  1484,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1760000000,8800000,117333333,117333333,117333333,117333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,217070},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392630,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1485] = {
	 -- 层数
	floor =  1485,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {1775000000,8875000,118333333,118333333,118333333,118333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,217230},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392640,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1486] = {
	 -- 层数
	floor =  1486,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1790000000,8950000,119333333,119333333,119333333,119333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,217390},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392650,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1487] = {
	 -- 层数
	floor =  1487,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1805000000,9025000,120333333,120333333,120333333,120333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,217550},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392660,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1488] = {
	 -- 层数
	floor =  1488,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1820000000,9100000,121333333,121333333,121333333,121333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,217710},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392670,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1489] = {
	 -- 层数
	floor =  1489,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1835000000,9175000,122333333,122333333,122333333,122333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,217870},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392680,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1490] = {
	 -- 层数
	floor =  1490,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {1850000000,9250000,123333333,123333333,123333333,123333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,218030},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392690,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1491] = {
	 -- 层数
	floor =  1491,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1865000000,9325000,124333333,124333333,124333333,124333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,218190},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392700,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1492] = {
	 -- 层数
	floor =  1492,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1880000000,9400000,125333333,125333333,125333333,125333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,218350},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392710,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1493] = {
	 -- 层数
	floor =  1493,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1895000000,9475000,126333333,126333333,126333333,126333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,218510},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392720,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1494] = {
	 -- 层数
	floor =  1494,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1910000000,9550000,127333333,127333333,127333333,127333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,218670},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392730,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1495] = {
	 -- 层数
	floor =  1495,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {1925000000,9625000,128333333,128333333,128333333,128333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,218830},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392740,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1496] = {
	 -- 层数
	floor =  1496,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1940000000,9700000,129333333,129333333,129333333,129333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,218990},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392750,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1497] = {
	 -- 层数
	floor =  1497,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1955000000,9775000,130333333,130333333,130333333,130333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,219150},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392760,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1498] = {
	 -- 层数
	floor =  1498,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1970000000,9850000,131333333,131333333,131333333,131333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,219310},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392770,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1499] = {
	 -- 层数
	floor =  1499,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {1985000000,9925000,132333333,132333333,132333333,132333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,219470},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392780,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1500] = {
	 -- 层数
	floor =  1500,
	 -- 区域效果数量
	effectNum =  3,
	 -- 怪物主要属性
	mainAttribute =  {2000000000,10000000,133333333,133333333,133333333,133333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,219630},{1,401,20},{1,601,5}},
	 -- 挂机收益（小时）
	waitRewardBall =  392790,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

gTower[1501] = {
	 -- 层数
	floor =  1501,
	 -- 区域效果数量
	effectNum =  2,
	 -- 怪物主要属性
	mainAttribute =  {2000000000,10000000,133333333,133333333,133333333,133333333,1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 祝福效果
	blessEffect =  {},
	 -- 奖励
	reward =  {{1,201,100},{1,401,0},{1,601,0}},
	 -- 挂机收益（小时）
	waitRewardBall =  392800,
	 -- 挂机卷轴（小时）
	waitRewardScroll =  2
};

return gTower
