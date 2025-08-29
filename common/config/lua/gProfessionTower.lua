
-- gProfessionTower.xlsx 职业塔表
local gProfessionTower = {};

-- 数量
gProfessionTower.count = 400;

-- key数组
gProfessionTower.keys = {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99,100,101,102,103,104,105,106,107,108,109,110,111,112,113,114,115,116,117,118,119,120,121,122,123,124,125,126,127,128,129,130,131,132,133,134,135,136,137,138,139,140,141,142,143,144,145,146,147,148,149,150,151,152,153,154,155,156,157,158,159,160,161,162,163,164,165,166,167,168,169,170,171,172,173,174,175,176,177,178,179,180,181,182,183,184,185,186,187,188,189,190,191,192,193,194,195,196,197,198,199,200,201,202,203,204,205,206,207,208,209,210,211,212,213,214,215,216,217,218,219,220,221,222,223,224,225,226,227,228,229,230,231,232,233,234,235,236,237,238,239,240,241,242,243,244,245,246,247,248,249,250,251,252,253,254,255,256,257,258,259,260,261,262,263,264,265,266,267,268,269,270,271,272,273,274,275,276,277,278,279,280,281,282,283,284,285,286,287,288,289,290,291,292,293,294,295,296,297,298,299,300,301,302,303,304,305,306,307,308,309,310,311,312,313,314,315,316,317,318,319,320,321,322,323,324,325,326,327,328,329,330,331,332,333,334,335,336,337,338,339,340,341,342,343,344,345,346,347,348,349,350,351,352,353,354,355,356,357,358,359,360,361,362,363,364,365,366,367,368,369,370,371,372,373,374,375,376,377,378,379,380,381,382,383,384,385,386,387,388,389,390,391,392,393,394,395,396,397,398,399,400};




gProfessionTower[1] = {
	 -- 层数
	id =  1,
	 -- 描述
	describe =  "1-1",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {10000,50,400,400,400,400},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128043,129034},{129034,130043},{130043,131051},{131051,128043},{128043,130043}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  1
};

gProfessionTower[2] = {
	 -- 层数
	id =  2,
	 -- 描述
	describe =  "1-2",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {15000,75,600,600,600,600},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128043,129034},{129034,130043},{130043,131051},{131051,128043},{128043,130043}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[3] = {
	 -- 层数
	id =  3,
	 -- 描述
	describe =  "1-3",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {19000,95,760,760,760,760},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128043,129034},{129034,130043},{130043,131051},{131051,128043},{128043,130043}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[4] = {
	 -- 层数
	id =  4,
	 -- 描述
	describe =  "1-4",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {24000,120,960,960,960,960},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128043,129034},{129034,130043},{130043,131051},{131051,128043},{128043,130043}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[5] = {
	 -- 层数
	id =  5,
	 -- 描述
	describe =  "1-5",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {28000,140,1120,1120,1120,1120},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128043,129034},{129034,130043},{130043,131051},{131051,128043},{128043,130043}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[6] = {
	 -- 层数
	id =  6,
	 -- 描述
	describe =  "1-6",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {33000,165,1320,1320,1320,1320},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128043,129034},{129034,130043},{130043,131051},{131051,128043},{128043,130043}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[7] = {
	 -- 层数
	id =  7,
	 -- 描述
	describe =  "1-7",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {37000,185,1480,1480,1480,1480},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128043,129034},{129034,130043},{130043,131051},{131051,128043},{128043,130043}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[8] = {
	 -- 层数
	id =  8,
	 -- 描述
	describe =  "1-8",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {42000,210,1680,1680,1680,1680},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128043,129034},{129034,130043},{130043,131051},{131051,128043},{128043,130043}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[9] = {
	 -- 层数
	id =  9,
	 -- 描述
	describe =  "1-9",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {46000,230,1840,1840,1840,1840},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128043,129034},{129034,130043},{130043,131051},{131051,128043},{128043,130043}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[10] = {
	 -- 层数
	id =  10,
	 -- 描述
	describe =  "1-10",
	 -- 是否为首领
	isBoss =  1,
	 -- 怪物主要属性
	mainAttribute =  {50000,250,2000,2000,2000,2000},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128043,129034},{129034,130043},{130043,131051},{131051,128043},{128043,130043}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  50,
	 -- 首通奖励钥匙数量
	firstRewardKey =  30,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  2,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[11] = {
	 -- 层数
	id =  11,
	 -- 描述
	describe =  "2-1",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {55000,275,2200,2200,2200,2200},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128043,129034},{129034,130043},{130043,131051},{131051,128043},{128043,130043}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  1
};

gProfessionTower[12] = {
	 -- 层数
	id =  12,
	 -- 描述
	describe =  "2-2",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {60000,300,2400,2400,2400,2400},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128043,129034},{129034,130043},{130043,131051},{131051,128043},{128043,130043}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[13] = {
	 -- 层数
	id =  13,
	 -- 描述
	describe =  "2-3",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {65000,325,2600,2600,2600,2600},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128043,129034},{129034,130043},{130043,131051},{131051,128043},{128043,130043}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[14] = {
	 -- 层数
	id =  14,
	 -- 描述
	describe =  "2-4",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {70000,350,2800,2800,2800,2800},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128043,129034},{129034,130043},{130043,131051},{131051,128043},{128043,130043}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[15] = {
	 -- 层数
	id =  15,
	 -- 描述
	describe =  "2-5",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {75000,375,3000,3000,3000,3000},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128043,129034},{129034,130043},{130043,131051},{131051,128043},{128043,130043}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[16] = {
	 -- 层数
	id =  16,
	 -- 描述
	describe =  "2-6",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {80000,400,3200,3200,3200,3200},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128043,129034},{129034,130043},{130043,131051},{131051,128043},{128043,130043}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[17] = {
	 -- 层数
	id =  17,
	 -- 描述
	describe =  "2-7",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {85000,425,3400,3400,3400,3400},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128043,129034},{129034,130043},{130043,131051},{131051,128043},{128043,130043}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[18] = {
	 -- 层数
	id =  18,
	 -- 描述
	describe =  "2-8",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {90000,450,3600,3600,3600,3600},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128043,129034},{129034,130043},{130043,131051},{131051,128043},{128043,130043}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[19] = {
	 -- 层数
	id =  19,
	 -- 描述
	describe =  "2-9",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {95000,475,3800,3800,3800,3800},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128043,129034},{129034,130043},{130043,131051},{131051,128043},{128043,130043}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[20] = {
	 -- 层数
	id =  20,
	 -- 描述
	describe =  "2-10",
	 -- 是否为首领
	isBoss =  1,
	 -- 怪物主要属性
	mainAttribute =  {100000,500,4000,4000,4000,4000},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128043,129034},{129034,130043},{130043,131051},{131051,128043},{128043,130043}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  50,
	 -- 首通奖励钥匙数量
	firstRewardKey =  30,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  2,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[21] = {
	 -- 层数
	id =  21,
	 -- 描述
	describe =  "3-1",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {115000,575,4600,4600,4600,4600},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  1
};

gProfessionTower[22] = {
	 -- 层数
	id =  22,
	 -- 描述
	describe =  "3-2",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {129000,645,5160,5160,5160,5160},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[23] = {
	 -- 层数
	id =  23,
	 -- 描述
	describe =  "3-3",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {143000,715,5720,5720,5720,5720},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[24] = {
	 -- 层数
	id =  24,
	 -- 描述
	describe =  "3-4",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {158000,790,6320,6320,6320,6320},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[25] = {
	 -- 层数
	id =  25,
	 -- 描述
	describe =  "3-5",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {172000,860,6880,6880,6880,6880},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[26] = {
	 -- 层数
	id =  26,
	 -- 描述
	describe =  "3-6",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {186000,930,7440,7440,7440,7440},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[27] = {
	 -- 层数
	id =  27,
	 -- 描述
	describe =  "3-7",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {200000,1000,8000,8000,8000,8000},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[28] = {
	 -- 层数
	id =  28,
	 -- 描述
	describe =  "3-8",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {231000,1155,9240,9240,9240,9240},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[29] = {
	 -- 层数
	id =  29,
	 -- 描述
	describe =  "3-9",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {261000,1305,10440,10440,10440,10440},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[30] = {
	 -- 层数
	id =  30,
	 -- 描述
	describe =  "3-10",
	 -- 是否为首领
	isBoss =  1,
	 -- 怪物主要属性
	mainAttribute =  {291000,1455,11640,11640,11640,11640},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  50,
	 -- 首通奖励钥匙数量
	firstRewardKey =  30,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  2,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[31] = {
	 -- 层数
	id =  31,
	 -- 描述
	describe =  "4-1",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {321000,1605,12840,12840,12840,12840},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  1
};

gProfessionTower[32] = {
	 -- 层数
	id =  32,
	 -- 描述
	describe =  "4-2",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {352000,1760,14080,14080,14080,14080},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[33] = {
	 -- 层数
	id =  33,
	 -- 描述
	describe =  "4-3",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {382000,1910,15280,15280,15280,15280},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[34] = {
	 -- 层数
	id =  34,
	 -- 描述
	describe =  "4-4",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {412000,2060,16480,16480,16480,16480},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[35] = {
	 -- 层数
	id =  35,
	 -- 描述
	describe =  "4-5",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {442000,2210,17680,17680,17680,17680},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[36] = {
	 -- 层数
	id =  36,
	 -- 描述
	describe =  "4-6",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {477000,2385,19080,19080,19080,19080},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[37] = {
	 -- 层数
	id =  37,
	 -- 描述
	describe =  "4-7",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {512000,2560,20480,20480,20480,20480},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[38] = {
	 -- 层数
	id =  38,
	 -- 描述
	describe =  "4-8",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {546000,2730,21840,21840,21840,21840},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[39] = {
	 -- 层数
	id =  39,
	 -- 描述
	describe =  "4-9",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {581000,2905,23240,23240,23240,23240},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[40] = {
	 -- 层数
	id =  40,
	 -- 描述
	describe =  "4-10",
	 -- 是否为首领
	isBoss =  1,
	 -- 怪物主要属性
	mainAttribute =  {615000,3075,24600,24600,24600,24600},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  50,
	 -- 首通奖励钥匙数量
	firstRewardKey =  30,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  2,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[41] = {
	 -- 层数
	id =  41,
	 -- 描述
	describe =  "5-1",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {650000,3250,26000,26000,26000,26000},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  1
};

gProfessionTower[42] = {
	 -- 层数
	id =  42,
	 -- 描述
	describe =  "5-2",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {685000,3425,27400,27400,27400,27400},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[43] = {
	 -- 层数
	id =  43,
	 -- 描述
	describe =  "5-3",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {719000,3595,28760,28760,28760,28760},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[44] = {
	 -- 层数
	id =  44,
	 -- 描述
	describe =  "5-4",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {754000,3770,30160,30160,30160,30160},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[45] = {
	 -- 层数
	id =  45,
	 -- 描述
	describe =  "5-5",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {788000,3940,31520,31520,31520,31520},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[46] = {
	 -- 层数
	id =  46,
	 -- 描述
	describe =  "5-6",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {823000,4115,32920,32920,32920,32920},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[47] = {
	 -- 层数
	id =  47,
	 -- 描述
	describe =  "5-7",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {858000,4290,34320,34320,34320,34320},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[48] = {
	 -- 层数
	id =  48,
	 -- 描述
	describe =  "5-8",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {892000,4460,35680,35680,35680,35680},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[49] = {
	 -- 层数
	id =  49,
	 -- 描述
	describe =  "5-9",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {927000,4635,37080,37080,37080,37080},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[50] = {
	 -- 层数
	id =  50,
	 -- 描述
	describe =  "5-10",
	 -- 是否为首领
	isBoss =  1,
	 -- 怪物主要属性
	mainAttribute =  {961000,4805,38440,38440,38440,38440},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  50,
	 -- 首通奖励钥匙数量
	firstRewardKey =  30,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  2,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[51] = {
	 -- 层数
	id =  51,
	 -- 描述
	describe =  "6-1",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {996000,4980,39840,39840,39840,39840},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  1
};

gProfessionTower[52] = {
	 -- 层数
	id =  52,
	 -- 描述
	describe =  "6-2",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {1031000,5155,41240,41240,41240,41240},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[53] = {
	 -- 层数
	id =  53,
	 -- 描述
	describe =  "6-3",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {1065000,5325,42600,42600,42600,42600},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[54] = {
	 -- 层数
	id =  54,
	 -- 描述
	describe =  "6-4",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {1100000,5500,44000,44000,44000,44000},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[55] = {
	 -- 层数
	id =  55,
	 -- 描述
	describe =  "6-5",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {1134000,5670,45360,45360,45360,45360},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[56] = {
	 -- 层数
	id =  56,
	 -- 描述
	describe =  "6-6",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {1169000,5845,46760,46760,46760,46760},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[57] = {
	 -- 层数
	id =  57,
	 -- 描述
	describe =  "6-7",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {1204000,6020,48160,48160,48160,48160},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[58] = {
	 -- 层数
	id =  58,
	 -- 描述
	describe =  "6-8",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {1238000,6190,49520,49520,49520,49520},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[59] = {
	 -- 层数
	id =  59,
	 -- 描述
	describe =  "6-9",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {1273000,6365,50920,50920,50920,50920},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[60] = {
	 -- 层数
	id =  60,
	 -- 描述
	describe =  "6-10",
	 -- 是否为首领
	isBoss =  1,
	 -- 怪物主要属性
	mainAttribute =  {1307000,6535,52280,52280,52280,52280},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  50,
	 -- 首通奖励钥匙数量
	firstRewardKey =  30,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  2,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[61] = {
	 -- 层数
	id =  61,
	 -- 描述
	describe =  "7-1",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {1342000,6710,53680,53680,53680,53680},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  1
};

gProfessionTower[62] = {
	 -- 层数
	id =  62,
	 -- 描述
	describe =  "7-2",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {1377000,6885,55080,55080,55080,55080},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[63] = {
	 -- 层数
	id =  63,
	 -- 描述
	describe =  "7-3",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {1411000,7055,56440,56440,56440,56440},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[64] = {
	 -- 层数
	id =  64,
	 -- 描述
	describe =  "7-4",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {1446000,7230,57840,57840,57840,57840},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[65] = {
	 -- 层数
	id =  65,
	 -- 描述
	describe =  "7-5",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {1480000,7400,59200,59200,59200,59200},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[66] = {
	 -- 层数
	id =  66,
	 -- 描述
	describe =  "7-6",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {1515000,7575,60600,60600,60600,60600},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[67] = {
	 -- 层数
	id =  67,
	 -- 描述
	describe =  "7-7",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {1550000,7750,62000,62000,62000,62000},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[68] = {
	 -- 层数
	id =  68,
	 -- 描述
	describe =  "7-8",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {1584000,7920,63360,63360,63360,63360},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[69] = {
	 -- 层数
	id =  69,
	 -- 描述
	describe =  "7-9",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {1619000,8095,64760,64760,64760,64760},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[70] = {
	 -- 层数
	id =  70,
	 -- 描述
	describe =  "7-10",
	 -- 是否为首领
	isBoss =  1,
	 -- 怪物主要属性
	mainAttribute =  {1653000,8265,66120,66120,66120,66120},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  50,
	 -- 首通奖励钥匙数量
	firstRewardKey =  30,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  2,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[71] = {
	 -- 层数
	id =  71,
	 -- 描述
	describe =  "8-1",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {1697000,8485,67880,67880,67880,67880},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  1
};

gProfessionTower[72] = {
	 -- 层数
	id =  72,
	 -- 描述
	describe =  "8-2",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {1741000,8705,69640,69640,69640,69640},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[73] = {
	 -- 层数
	id =  73,
	 -- 描述
	describe =  "8-3",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {1784000,8920,71360,71360,71360,71360},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[74] = {
	 -- 层数
	id =  74,
	 -- 描述
	describe =  "8-4",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {1828000,9140,73120,73120,73120,73120},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[75] = {
	 -- 层数
	id =  75,
	 -- 描述
	describe =  "8-5",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {1872000,9360,74880,74880,74880,74880},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[76] = {
	 -- 层数
	id =  76,
	 -- 描述
	describe =  "8-6",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {1915000,9575,76600,76600,76600,76600},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[77] = {
	 -- 层数
	id =  77,
	 -- 描述
	describe =  "8-7",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {1959000,9795,78360,78360,78360,78360},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[78] = {
	 -- 层数
	id =  78,
	 -- 描述
	describe =  "8-8",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {2003000,10015,80120,80120,80120,80120},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[79] = {
	 -- 层数
	id =  79,
	 -- 描述
	describe =  "8-9",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {2046000,10230,81840,81840,81840,81840},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[80] = {
	 -- 层数
	id =  80,
	 -- 描述
	describe =  "8-10",
	 -- 是否为首领
	isBoss =  1,
	 -- 怪物主要属性
	mainAttribute =  {2090000,10450,83600,83600,83600,83600},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  50,
	 -- 首通奖励钥匙数量
	firstRewardKey =  30,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  2,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[81] = {
	 -- 层数
	id =  81,
	 -- 描述
	describe =  "9-1",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {2134000,10670,85360,85360,85360,85360},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  1
};

gProfessionTower[82] = {
	 -- 层数
	id =  82,
	 -- 描述
	describe =  "9-2",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {2177000,10885,87080,87080,87080,87080},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[83] = {
	 -- 层数
	id =  83,
	 -- 描述
	describe =  "9-3",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {2221000,11105,88840,88840,88840,88840},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[84] = {
	 -- 层数
	id =  84,
	 -- 描述
	describe =  "9-4",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {2265000,11325,90600,90600,90600,90600},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[85] = {
	 -- 层数
	id =  85,
	 -- 描述
	describe =  "9-5",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {2308000,11540,92320,92320,92320,92320},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[86] = {
	 -- 层数
	id =  86,
	 -- 描述
	describe =  "9-6",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {2352000,11760,94080,94080,94080,94080},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[87] = {
	 -- 层数
	id =  87,
	 -- 描述
	describe =  "9-7",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {2396000,11980,95840,95840,95840,95840},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[88] = {
	 -- 层数
	id =  88,
	 -- 描述
	describe =  "9-8",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {2439000,12195,97560,97560,97560,97560},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[89] = {
	 -- 层数
	id =  89,
	 -- 描述
	describe =  "9-9",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {2483000,12415,99320,99320,99320,99320},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[90] = {
	 -- 层数
	id =  90,
	 -- 描述
	describe =  "9-10",
	 -- 是否为首领
	isBoss =  1,
	 -- 怪物主要属性
	mainAttribute =  {2527000,12635,101080,101080,101080,101080},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  50,
	 -- 首通奖励钥匙数量
	firstRewardKey =  30,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  2,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[91] = {
	 -- 层数
	id =  91,
	 -- 描述
	describe =  "10-1",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {2570000,12850,102800,102800,102800,102800},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  1
};

gProfessionTower[92] = {
	 -- 层数
	id =  92,
	 -- 描述
	describe =  "10-2",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {2614000,13070,104560,104560,104560,104560},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[93] = {
	 -- 层数
	id =  93,
	 -- 描述
	describe =  "10-3",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {2658000,13290,106320,106320,106320,106320},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[94] = {
	 -- 层数
	id =  94,
	 -- 描述
	describe =  "10-4",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {2701000,13505,108040,108040,108040,108040},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[95] = {
	 -- 层数
	id =  95,
	 -- 描述
	describe =  "10-5",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {2745000,13725,109800,109800,109800,109800},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[96] = {
	 -- 层数
	id =  96,
	 -- 描述
	describe =  "10-6",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {2789000,13945,111560,111560,111560,111560},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[97] = {
	 -- 层数
	id =  97,
	 -- 描述
	describe =  "10-7",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {2832000,14160,113280,113280,113280,113280},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[98] = {
	 -- 层数
	id =  98,
	 -- 描述
	describe =  "10-8",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {2876000,14380,115040,115040,115040,115040},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[99] = {
	 -- 层数
	id =  99,
	 -- 描述
	describe =  "10-9",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {2920000,14600,116800,116800,116800,116800},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[100] = {
	 -- 层数
	id =  100,
	 -- 描述
	describe =  "10-10",
	 -- 是否为首领
	isBoss =  1,
	 -- 怪物主要属性
	mainAttribute =  {2963000,14815,118520,118520,118520,118520},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128044,129035},{129035,130044},{130044,131052},{131052,128044},{128044,130044}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  50,
	 -- 首通奖励钥匙数量
	firstRewardKey =  30,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  2,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[101] = {
	 -- 层数
	id =  101,
	 -- 描述
	describe =  "11-1",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {3007000,15035,120280,120280,120280,120280},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  1
};

gProfessionTower[102] = {
	 -- 层数
	id =  102,
	 -- 描述
	describe =  "11-2",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {3051000,15255,122040,122040,122040,122040},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[103] = {
	 -- 层数
	id =  103,
	 -- 描述
	describe =  "11-3",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {3094000,15470,123760,123760,123760,123760},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[104] = {
	 -- 层数
	id =  104,
	 -- 描述
	describe =  "11-4",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {3138000,15690,125520,125520,125520,125520},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[105] = {
	 -- 层数
	id =  105,
	 -- 描述
	describe =  "11-5",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {3182000,15910,127280,127280,127280,127280},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[106] = {
	 -- 层数
	id =  106,
	 -- 描述
	describe =  "11-6",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {3295000,16475,131800,131800,131800,131800},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[107] = {
	 -- 层数
	id =  107,
	 -- 描述
	describe =  "11-7",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {3409000,17045,136360,136360,136360,136360},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[108] = {
	 -- 层数
	id =  108,
	 -- 描述
	describe =  "11-8",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {3523000,17615,140920,140920,140920,140920},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[109] = {
	 -- 层数
	id =  109,
	 -- 描述
	describe =  "11-9",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {3637000,18185,145480,145480,145480,145480},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[110] = {
	 -- 层数
	id =  110,
	 -- 描述
	describe =  "11-10",
	 -- 是否为首领
	isBoss =  1,
	 -- 怪物主要属性
	mainAttribute =  {3750000,18750,150000,150000,150000,150000},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  50,
	 -- 首通奖励钥匙数量
	firstRewardKey =  30,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  2,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[111] = {
	 -- 层数
	id =  111,
	 -- 描述
	describe =  "12-1",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {3864000,19320,154560,154560,154560,154560},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  1
};

gProfessionTower[112] = {
	 -- 层数
	id =  112,
	 -- 描述
	describe =  "12-2",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {3978000,19890,159120,159120,159120,159120},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[113] = {
	 -- 层数
	id =  113,
	 -- 描述
	describe =  "12-3",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {4092000,20460,163680,163680,163680,163680},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[114] = {
	 -- 层数
	id =  114,
	 -- 描述
	describe =  "12-4",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {4206000,21030,168240,168240,168240,168240},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[115] = {
	 -- 层数
	id =  115,
	 -- 描述
	describe =  "12-5",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {4319000,21595,172760,172760,172760,172760},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[116] = {
	 -- 层数
	id =  116,
	 -- 描述
	describe =  "12-6",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {4433000,22165,177320,177320,177320,177320},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[117] = {
	 -- 层数
	id =  117,
	 -- 描述
	describe =  "12-7",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {4547000,22735,181880,181880,181880,181880},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[118] = {
	 -- 层数
	id =  118,
	 -- 描述
	describe =  "12-8",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {4661000,23305,186440,186440,186440,186440},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[119] = {
	 -- 层数
	id =  119,
	 -- 描述
	describe =  "12-9",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {4774000,23870,190960,190960,190960,190960},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[120] = {
	 -- 层数
	id =  120,
	 -- 描述
	describe =  "12-10",
	 -- 是否为首领
	isBoss =  1,
	 -- 怪物主要属性
	mainAttribute =  {4888000,24440,195520,195520,195520,195520},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  50,
	 -- 首通奖励钥匙数量
	firstRewardKey =  30,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  2,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[121] = {
	 -- 层数
	id =  121,
	 -- 描述
	describe =  "13-1",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {5002000,25010,200080,200080,200080,200080},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  1
};

gProfessionTower[122] = {
	 -- 层数
	id =  122,
	 -- 描述
	describe =  "13-2",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {5116000,25580,204640,204640,204640,204640},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[123] = {
	 -- 层数
	id =  123,
	 -- 描述
	describe =  "13-3",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {5230000,26150,209200,209200,209200,209200},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[124] = {
	 -- 层数
	id =  124,
	 -- 描述
	describe =  "13-4",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {5343000,26715,213720,213720,213720,213720},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[125] = {
	 -- 层数
	id =  125,
	 -- 描述
	describe =  "13-5",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {5457000,27285,218280,218280,218280,218280},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[126] = {
	 -- 层数
	id =  126,
	 -- 描述
	describe =  "13-6",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {5571000,27855,222840,222840,222840,222840},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[127] = {
	 -- 层数
	id =  127,
	 -- 描述
	describe =  "13-7",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {5685000,28425,227400,227400,227400,227400},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[128] = {
	 -- 层数
	id =  128,
	 -- 描述
	describe =  "13-8",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {5798000,28990,231920,231920,231920,231920},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[129] = {
	 -- 层数
	id =  129,
	 -- 描述
	describe =  "13-9",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {5912000,29560,236480,236480,236480,236480},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[130] = {
	 -- 层数
	id =  130,
	 -- 描述
	describe =  "13-10",
	 -- 是否为首领
	isBoss =  1,
	 -- 怪物主要属性
	mainAttribute =  {6026000,30130,241040,241040,241040,241040},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  50,
	 -- 首通奖励钥匙数量
	firstRewardKey =  30,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  2,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[131] = {
	 -- 层数
	id =  131,
	 -- 描述
	describe =  "14-1",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {6140000,30700,245600,245600,245600,245600},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  1
};

gProfessionTower[132] = {
	 -- 层数
	id =  132,
	 -- 描述
	describe =  "14-2",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {6254000,31270,250160,250160,250160,250160},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[133] = {
	 -- 层数
	id =  133,
	 -- 描述
	describe =  "14-3",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {6367000,31835,254680,254680,254680,254680},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[134] = {
	 -- 层数
	id =  134,
	 -- 描述
	describe =  "14-4",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {6481000,32405,259240,259240,259240,259240},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[135] = {
	 -- 层数
	id =  135,
	 -- 描述
	describe =  "14-5",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {6595000,32975,263800,263800,263800,263800},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[136] = {
	 -- 层数
	id =  136,
	 -- 描述
	describe =  "14-6",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {6709000,33545,268360,268360,268360,268360},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[137] = {
	 -- 层数
	id =  137,
	 -- 描述
	describe =  "14-7",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {6822000,34110,272880,272880,272880,272880},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[138] = {
	 -- 层数
	id =  138,
	 -- 描述
	describe =  "14-8",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {6936000,34680,277440,277440,277440,277440},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[139] = {
	 -- 层数
	id =  139,
	 -- 描述
	describe =  "14-9",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {7050000,35250,282000,282000,282000,282000},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[140] = {
	 -- 层数
	id =  140,
	 -- 描述
	describe =  "14-10",
	 -- 是否为首领
	isBoss =  1,
	 -- 怪物主要属性
	mainAttribute =  {7164000,35820,286560,286560,286560,286560},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  50,
	 -- 首通奖励钥匙数量
	firstRewardKey =  30,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  2,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[141] = {
	 -- 层数
	id =  141,
	 -- 描述
	describe =  "15-1",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {7553000,37765,302120,302120,302120,302120},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  1
};

gProfessionTower[142] = {
	 -- 层数
	id =  142,
	 -- 描述
	describe =  "15-2",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {7943000,39715,317720,317720,317720,317720},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[143] = {
	 -- 层数
	id =  143,
	 -- 描述
	describe =  "15-3",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {8333000,41665,333320,333320,333320,333320},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[144] = {
	 -- 层数
	id =  144,
	 -- 描述
	describe =  "15-4",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {8723000,43615,348920,348920,348920,348920},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[145] = {
	 -- 层数
	id =  145,
	 -- 描述
	describe =  "15-5",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {9112000,45560,364480,364480,364480,364480},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[146] = {
	 -- 层数
	id =  146,
	 -- 描述
	describe =  "15-6",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {9502000,47510,380080,380080,380080,380080},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[147] = {
	 -- 层数
	id =  147,
	 -- 描述
	describe =  "15-7",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {9892000,49460,395680,395680,395680,395680},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[148] = {
	 -- 层数
	id =  148,
	 -- 描述
	describe =  "15-8",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {10281000,51405,411240,411240,411240,411240},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[149] = {
	 -- 层数
	id =  149,
	 -- 描述
	describe =  "15-9",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {10671000,53355,426840,426840,426840,426840},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[150] = {
	 -- 层数
	id =  150,
	 -- 描述
	describe =  "15-10",
	 -- 是否为首领
	isBoss =  1,
	 -- 怪物主要属性
	mainAttribute =  {11061000,55305,442440,442440,442440,442440},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  50,
	 -- 首通奖励钥匙数量
	firstRewardKey =  30,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  2,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[151] = {
	 -- 层数
	id =  151,
	 -- 描述
	describe =  "16-1",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {11451000,57255,458040,458040,458040,458040},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  1
};

gProfessionTower[152] = {
	 -- 层数
	id =  152,
	 -- 描述
	describe =  "16-2",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {11840000,59200,473600,473600,473600,473600},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[153] = {
	 -- 层数
	id =  153,
	 -- 描述
	describe =  "16-3",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {12230000,61150,489200,489200,489200,489200},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[154] = {
	 -- 层数
	id =  154,
	 -- 描述
	describe =  "16-4",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {12620000,63100,504800,504800,504800,504800},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[155] = {
	 -- 层数
	id =  155,
	 -- 描述
	describe =  "16-5",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {13009000,65045,520360,520360,520360,520360},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[156] = {
	 -- 层数
	id =  156,
	 -- 描述
	describe =  "16-6",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {13399000,66995,535960,535960,535960,535960},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[157] = {
	 -- 层数
	id =  157,
	 -- 描述
	describe =  "16-7",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {13789000,68945,551560,551560,551560,551560},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[158] = {
	 -- 层数
	id =  158,
	 -- 描述
	describe =  "16-8",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {14179000,70895,567160,567160,567160,567160},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[159] = {
	 -- 层数
	id =  159,
	 -- 描述
	describe =  "16-9",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {14568000,72840,582720,582720,582720,582720},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[160] = {
	 -- 层数
	id =  160,
	 -- 描述
	describe =  "16-10",
	 -- 是否为首领
	isBoss =  1,
	 -- 怪物主要属性
	mainAttribute =  {14958000,74790,598320,598320,598320,598320},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  50,
	 -- 首通奖励钥匙数量
	firstRewardKey =  30,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  2,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[161] = {
	 -- 层数
	id =  161,
	 -- 描述
	describe =  "17-1",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {15348000,76740,613920,613920,613920,613920},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  1
};

gProfessionTower[162] = {
	 -- 层数
	id =  162,
	 -- 描述
	describe =  "17-2",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {15737000,78685,629480,629480,629480,629480},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[163] = {
	 -- 层数
	id =  163,
	 -- 描述
	describe =  "17-3",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {16127000,80635,645080,645080,645080,645080},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[164] = {
	 -- 层数
	id =  164,
	 -- 描述
	describe =  "17-4",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {16517000,82585,660680,660680,660680,660680},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[165] = {
	 -- 层数
	id =  165,
	 -- 描述
	describe =  "17-5",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {16907000,84535,676280,676280,676280,676280},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[166] = {
	 -- 层数
	id =  166,
	 -- 描述
	describe =  "17-6",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {17296000,86480,691840,691840,691840,691840},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[167] = {
	 -- 层数
	id =  167,
	 -- 描述
	describe =  "17-7",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {17686000,88430,707440,707440,707440,707440},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[168] = {
	 -- 层数
	id =  168,
	 -- 描述
	describe =  "17-8",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {18076000,90380,723040,723040,723040,723040},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[169] = {
	 -- 层数
	id =  169,
	 -- 描述
	describe =  "17-9",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {18465000,92325,738600,738600,738600,738600},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[170] = {
	 -- 层数
	id =  170,
	 -- 描述
	describe =  "17-10",
	 -- 是否为首领
	isBoss =  1,
	 -- 怪物主要属性
	mainAttribute =  {18855000,94275,754200,754200,754200,754200},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  50,
	 -- 首通奖励钥匙数量
	firstRewardKey =  30,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  2,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[171] = {
	 -- 层数
	id =  171,
	 -- 描述
	describe =  "18-1",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {19245000,96225,769800,769800,769800,769800},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  1
};

gProfessionTower[172] = {
	 -- 层数
	id =  172,
	 -- 描述
	describe =  "18-2",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {19635000,98175,785400,785400,785400,785400},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[173] = {
	 -- 层数
	id =  173,
	 -- 描述
	describe =  "18-3",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {20024000,100120,800960,800960,800960,800960},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[174] = {
	 -- 层数
	id =  174,
	 -- 描述
	describe =  "18-4",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {20414000,102070,816560,816560,816560,816560},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[175] = {
	 -- 层数
	id =  175,
	 -- 描述
	describe =  "18-5",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {20804000,104020,832160,832160,832160,832160},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[176] = {
	 -- 层数
	id =  176,
	 -- 描述
	describe =  "18-6",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {23644000,118220,945760,945760,945760,945760},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[177] = {
	 -- 层数
	id =  177,
	 -- 描述
	describe =  "18-7",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {26483000,132415,1059320,1059320,1059320,1059320},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[178] = {
	 -- 层数
	id =  178,
	 -- 描述
	describe =  "18-8",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {29323000,146615,1172920,1172920,1172920,1172920},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[179] = {
	 -- 层数
	id =  179,
	 -- 描述
	describe =  "18-9",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {32163000,160815,1286520,1286520,1286520,1286520},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[180] = {
	 -- 层数
	id =  180,
	 -- 描述
	describe =  "18-10",
	 -- 是否为首领
	isBoss =  1,
	 -- 怪物主要属性
	mainAttribute =  {35003000,175015,1400120,1400120,1400120,1400120},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  50,
	 -- 首通奖励钥匙数量
	firstRewardKey =  30,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  2,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[181] = {
	 -- 层数
	id =  181,
	 -- 描述
	describe =  "19-1",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {37843000,189215,1513720,1513720,1513720,1513720},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  1
};

gProfessionTower[182] = {
	 -- 层数
	id =  182,
	 -- 描述
	describe =  "19-2",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {40683000,203415,1627320,1627320,1627320,1627320},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[183] = {
	 -- 层数
	id =  183,
	 -- 描述
	describe =  "19-3",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {43523000,217615,1740920,1740920,1740920,1740920},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[184] = {
	 -- 层数
	id =  184,
	 -- 描述
	describe =  "19-4",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {46362000,231810,1854480,1854480,1854480,1854480},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[185] = {
	 -- 层数
	id =  185,
	 -- 描述
	describe =  "19-5",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {49202000,246010,1968080,1968080,1968080,1968080},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[186] = {
	 -- 层数
	id =  186,
	 -- 描述
	describe =  "19-6",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {52042000,260210,2081680,2081680,2081680,2081680},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[187] = {
	 -- 层数
	id =  187,
	 -- 描述
	describe =  "19-7",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {54882000,274410,2195280,2195280,2195280,2195280},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[188] = {
	 -- 层数
	id =  188,
	 -- 描述
	describe =  "19-8",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {57722000,288610,2308880,2308880,2308880,2308880},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[189] = {
	 -- 层数
	id =  189,
	 -- 描述
	describe =  "19-9",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {60562000,302810,2422480,2422480,2422480,2422480},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[190] = {
	 -- 层数
	id =  190,
	 -- 描述
	describe =  "19-10",
	 -- 是否为首领
	isBoss =  1,
	 -- 怪物主要属性
	mainAttribute =  {63402000,317010,2536080,2536080,2536080,2536080},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  50,
	 -- 首通奖励钥匙数量
	firstRewardKey =  30,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  2,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[191] = {
	 -- 层数
	id =  191,
	 -- 描述
	describe =  "20-1",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {66241000,331205,2649640,2649640,2649640,2649640},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  1
};

gProfessionTower[192] = {
	 -- 层数
	id =  192,
	 -- 描述
	describe =  "20-2",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {69081000,345405,2763240,2763240,2763240,2763240},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[193] = {
	 -- 层数
	id =  193,
	 -- 描述
	describe =  "20-3",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {71921000,359605,2876840,2876840,2876840,2876840},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[194] = {
	 -- 层数
	id =  194,
	 -- 描述
	describe =  "20-4",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {74761000,373805,2990440,2990440,2990440,2990440},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[195] = {
	 -- 层数
	id =  195,
	 -- 描述
	describe =  "20-5",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {77601000,388005,3104040,3104040,3104040,3104040},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[196] = {
	 -- 层数
	id =  196,
	 -- 描述
	describe =  "20-6",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {80441000,402205,3217640,3217640,3217640,3217640},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[197] = {
	 -- 层数
	id =  197,
	 -- 描述
	describe =  "20-7",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {83281000,416405,3331240,3331240,3331240,3331240},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[198] = {
	 -- 层数
	id =  198,
	 -- 描述
	describe =  "20-8",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {86120000,430600,3444800,3444800,3444800,3444800},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[199] = {
	 -- 层数
	id =  199,
	 -- 描述
	describe =  "20-9",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {88960000,444800,3558400,3558400,3558400,3558400},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[200] = {
	 -- 层数
	id =  200,
	 -- 描述
	describe =  "20-10",
	 -- 是否为首领
	isBoss =  1,
	 -- 怪物主要属性
	mainAttribute =  {91800000,459000,3672000,3672000,3672000,3672000},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128045,129036},{129036,130045},{130045,131053},{131053,128045},{128045,130045}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  50,
	 -- 首通奖励钥匙数量
	firstRewardKey =  30,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  2,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[201] = {
	 -- 层数
	id =  201,
	 -- 描述
	describe =  "21-1",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {94640000,473200,3785600,3785600,3785600,3785600},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  1
};

gProfessionTower[202] = {
	 -- 层数
	id =  202,
	 -- 描述
	describe =  "21-2",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {97480000,487400,3899200,3899200,3899200,3899200},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[203] = {
	 -- 层数
	id =  203,
	 -- 描述
	describe =  "21-3",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {100320000,501600,4012800,4012800,4012800,4012800},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[204] = {
	 -- 层数
	id =  204,
	 -- 描述
	describe =  "21-4",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {103160000,515800,4126400,4126400,4126400,4126400},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[205] = {
	 -- 层数
	id =  205,
	 -- 描述
	describe =  "21-5",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {105999000,529995,4239960,4239960,4239960,4239960},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[206] = {
	 -- 层数
	id =  206,
	 -- 描述
	describe =  "21-6",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {108839000,544195,4353560,4353560,4353560,4353560},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[207] = {
	 -- 层数
	id =  207,
	 -- 描述
	describe =  "21-7",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {111679000,558395,4467160,4467160,4467160,4467160},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[208] = {
	 -- 层数
	id =  208,
	 -- 描述
	describe =  "21-8",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {114519000,572595,4580760,4580760,4580760,4580760},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[209] = {
	 -- 层数
	id =  209,
	 -- 描述
	describe =  "21-9",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {117359000,586795,4694360,4694360,4694360,4694360},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[210] = {
	 -- 层数
	id =  210,
	 -- 描述
	describe =  "21-10",
	 -- 是否为首领
	isBoss =  1,
	 -- 怪物主要属性
	mainAttribute =  {120199000,600995,4807960,4807960,4807960,4807960},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  50,
	 -- 首通奖励钥匙数量
	firstRewardKey =  30,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  2,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[211] = {
	 -- 层数
	id =  211,
	 -- 描述
	describe =  "22-1",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {132283000,661415,5291320,5291320,5291320,5291320},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  1
};

gProfessionTower[212] = {
	 -- 层数
	id =  212,
	 -- 描述
	describe =  "22-2",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {144367000,721835,5774680,5774680,5774680,5774680},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[213] = {
	 -- 层数
	id =  213,
	 -- 描述
	describe =  "22-3",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {156451000,782255,6258040,6258040,6258040,6258040},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[214] = {
	 -- 层数
	id =  214,
	 -- 描述
	describe =  "22-4",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {168535000,842675,6741400,6741400,6741400,6741400},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[215] = {
	 -- 层数
	id =  215,
	 -- 描述
	describe =  "22-5",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {180619000,903095,7224760,7224760,7224760,7224760},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[216] = {
	 -- 层数
	id =  216,
	 -- 描述
	describe =  "22-6",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {192703000,963515,7708120,7708120,7708120,7708120},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[217] = {
	 -- 层数
	id =  217,
	 -- 描述
	describe =  "22-7",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {204787000,1023935,8191480,8191480,8191480,8191480},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[218] = {
	 -- 层数
	id =  218,
	 -- 描述
	describe =  "22-8",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {216871000,1084355,8674840,8674840,8674840,8674840},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[219] = {
	 -- 层数
	id =  219,
	 -- 描述
	describe =  "22-9",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {228955000,1144775,9158200,9158200,9158200,9158200},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[220] = {
	 -- 层数
	id =  220,
	 -- 描述
	describe =  "22-10",
	 -- 是否为首领
	isBoss =  1,
	 -- 怪物主要属性
	mainAttribute =  {241039000,1205195,9641560,9641560,9641560,9641560},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  50,
	 -- 首通奖励钥匙数量
	firstRewardKey =  30,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  2,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[221] = {
	 -- 层数
	id =  221,
	 -- 描述
	describe =  "23-1",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {253123000,1265615,10124920,10124920,10124920,10124920},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  1
};

gProfessionTower[222] = {
	 -- 层数
	id =  222,
	 -- 描述
	describe =  "23-2",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {265207000,1326035,10608280,10608280,10608280,10608280},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[223] = {
	 -- 层数
	id =  223,
	 -- 描述
	describe =  "23-3",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {277291000,1386455,11091640,11091640,11091640,11091640},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[224] = {
	 -- 层数
	id =  224,
	 -- 描述
	describe =  "23-4",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {289375000,1446875,11575000,11575000,11575000,11575000},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[225] = {
	 -- 层数
	id =  225,
	 -- 描述
	describe =  "23-5",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {301459000,1507295,12058360,12058360,12058360,12058360},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[226] = {
	 -- 层数
	id =  226,
	 -- 描述
	describe =  "23-6",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {313543000,1567715,12541720,12541720,12541720,12541720},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[227] = {
	 -- 层数
	id =  227,
	 -- 描述
	describe =  "23-7",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {325628000,1628140,13025120,13025120,13025120,13025120},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[228] = {
	 -- 层数
	id =  228,
	 -- 描述
	describe =  "23-8",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {337712000,1688560,13508480,13508480,13508480,13508480},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[229] = {
	 -- 层数
	id =  229,
	 -- 描述
	describe =  "23-9",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {349796000,1748980,13991840,13991840,13991840,13991840},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[230] = {
	 -- 层数
	id =  230,
	 -- 描述
	describe =  "23-10",
	 -- 是否为首领
	isBoss =  1,
	 -- 怪物主要属性
	mainAttribute =  {361880000,1809400,14475200,14475200,14475200,14475200},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  50,
	 -- 首通奖励钥匙数量
	firstRewardKey =  30,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  2,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[231] = {
	 -- 层数
	id =  231,
	 -- 描述
	describe =  "24-1",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {373964000,1869820,14958560,14958560,14958560,14958560},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  1
};

gProfessionTower[232] = {
	 -- 层数
	id =  232,
	 -- 描述
	describe =  "24-2",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {386048000,1930240,15441920,15441920,15441920,15441920},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[233] = {
	 -- 层数
	id =  233,
	 -- 描述
	describe =  "24-3",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {398132000,1990660,15925280,15925280,15925280,15925280},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[234] = {
	 -- 层数
	id =  234,
	 -- 描述
	describe =  "24-4",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {410216000,2051080,16408640,16408640,16408640,16408640},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[235] = {
	 -- 层数
	id =  235,
	 -- 描述
	describe =  "24-5",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {422300000,2111500,16892000,16892000,16892000,16892000},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[236] = {
	 -- 层数
	id =  236,
	 -- 描述
	describe =  "24-6",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {434384000,2171920,17375360,17375360,17375360,17375360},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[237] = {
	 -- 层数
	id =  237,
	 -- 描述
	describe =  "24-7",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {446468000,2232340,17858720,17858720,17858720,17858720},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[238] = {
	 -- 层数
	id =  238,
	 -- 描述
	describe =  "24-8",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {458552000,2292760,18342080,18342080,18342080,18342080},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[239] = {
	 -- 层数
	id =  239,
	 -- 描述
	describe =  "24-9",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {470636000,2353180,18825440,18825440,18825440,18825440},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[240] = {
	 -- 层数
	id =  240,
	 -- 描述
	describe =  "24-10",
	 -- 是否为首领
	isBoss =  1,
	 -- 怪物主要属性
	mainAttribute =  {482720000,2413600,19308800,19308800,19308800,19308800},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  50,
	 -- 首通奖励钥匙数量
	firstRewardKey =  30,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  2,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[241] = {
	 -- 层数
	id =  241,
	 -- 描述
	describe =  "25-1",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {494804000,2474020,19792160,19792160,19792160,19792160},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  1
};

gProfessionTower[242] = {
	 -- 层数
	id =  242,
	 -- 描述
	describe =  "25-2",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {506888000,2534440,20275520,20275520,20275520,20275520},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[243] = {
	 -- 层数
	id =  243,
	 -- 描述
	describe =  "25-3",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {518972000,2594860,20758880,20758880,20758880,20758880},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[244] = {
	 -- 层数
	id =  244,
	 -- 描述
	describe =  "25-4",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {531056000,2655280,21242240,21242240,21242240,21242240},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[245] = {
	 -- 层数
	id =  245,
	 -- 描述
	describe =  "25-5",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {543140000,2715700,21725600,21725600,21725600,21725600},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[246] = {
	 -- 层数
	id =  246,
	 -- 描述
	describe =  "25-6",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {555224000,2776120,22208960,22208960,22208960,22208960},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[247] = {
	 -- 层数
	id =  247,
	 -- 描述
	describe =  "25-7",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {567308000,2836540,22692320,22692320,22692320,22692320},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[248] = {
	 -- 层数
	id =  248,
	 -- 描述
	describe =  "25-8",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {579393000,2896965,23175720,23175720,23175720,23175720},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[249] = {
	 -- 层数
	id =  249,
	 -- 描述
	describe =  "25-9",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {591477000,2957385,23659080,23659080,23659080,23659080},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[250] = {
	 -- 层数
	id =  250,
	 -- 描述
	describe =  "25-10",
	 -- 是否为首领
	isBoss =  1,
	 -- 怪物主要属性
	mainAttribute =  {603561000,3017805,24142440,24142440,24142440,24142440},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  50,
	 -- 首通奖励钥匙数量
	firstRewardKey =  30,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  2,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[251] = {
	 -- 层数
	id =  251,
	 -- 描述
	describe =  "26-1",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {615645000,3078225,24625800,24625800,24625800,24625800},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  1
};

gProfessionTower[252] = {
	 -- 层数
	id =  252,
	 -- 描述
	describe =  "26-2",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {627729000,3138645,25109160,25109160,25109160,25109160},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[253] = {
	 -- 层数
	id =  253,
	 -- 描述
	describe =  "26-3",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {639813000,3199065,25592520,25592520,25592520,25592520},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[254] = {
	 -- 层数
	id =  254,
	 -- 描述
	describe =  "26-4",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {651897000,3259485,26075880,26075880,26075880,26075880},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[255] = {
	 -- 层数
	id =  255,
	 -- 描述
	describe =  "26-5",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {663981000,3319905,26559240,26559240,26559240,26559240},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[256] = {
	 -- 层数
	id =  256,
	 -- 描述
	describe =  "26-6",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {676065000,3380325,27042600,27042600,27042600,27042600},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[257] = {
	 -- 层数
	id =  257,
	 -- 描述
	describe =  "26-7",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {688149000,3440745,27525960,27525960,27525960,27525960},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[258] = {
	 -- 层数
	id =  258,
	 -- 描述
	describe =  "26-8",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {700233000,3501165,28009320,28009320,28009320,28009320},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[259] = {
	 -- 层数
	id =  259,
	 -- 描述
	describe =  "26-9",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {712317000,3561585,28492680,28492680,28492680,28492680},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[260] = {
	 -- 层数
	id =  260,
	 -- 描述
	describe =  "26-10",
	 -- 是否为首领
	isBoss =  1,
	 -- 怪物主要属性
	mainAttribute =  {724401000,3622005,28976040,28976040,28976040,28976040},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  50,
	 -- 首通奖励钥匙数量
	firstRewardKey =  30,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  2,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[261] = {
	 -- 层数
	id =  261,
	 -- 描述
	describe =  "27-1",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {736485000,3682425,29459400,29459400,29459400,29459400},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  1
};

gProfessionTower[262] = {
	 -- 层数
	id =  262,
	 -- 描述
	describe =  "27-2",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {748569000,3742845,29942760,29942760,29942760,29942760},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[263] = {
	 -- 层数
	id =  263,
	 -- 描述
	describe =  "27-3",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {760653000,3803265,30426120,30426120,30426120,30426120},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[264] = {
	 -- 层数
	id =  264,
	 -- 描述
	describe =  "27-4",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {772737000,3863685,30909480,30909480,30909480,30909480},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[265] = {
	 -- 层数
	id =  265,
	 -- 描述
	describe =  "27-5",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {784821000,3924105,31392840,31392840,31392840,31392840},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[266] = {
	 -- 层数
	id =  266,
	 -- 描述
	describe =  "27-6",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {796905000,3984525,31876200,31876200,31876200,31876200},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[267] = {
	 -- 层数
	id =  267,
	 -- 描述
	describe =  "27-7",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {808989000,4044945,32359560,32359560,32359560,32359560},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[268] = {
	 -- 层数
	id =  268,
	 -- 描述
	describe =  "27-8",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {821074000,4105370,32842960,32842960,32842960,32842960},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[269] = {
	 -- 层数
	id =  269,
	 -- 描述
	describe =  "27-9",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {833158000,4165790,33326320,33326320,33326320,33326320},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[270] = {
	 -- 层数
	id =  270,
	 -- 描述
	describe =  "27-10",
	 -- 是否为首领
	isBoss =  1,
	 -- 怪物主要属性
	mainAttribute =  {845242000,4226210,33809680,33809680,33809680,33809680},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  50,
	 -- 首通奖励钥匙数量
	firstRewardKey =  30,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  2,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[271] = {
	 -- 层数
	id =  271,
	 -- 描述
	describe =  "28-1",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {857326000,4286630,34293040,34293040,34293040,34293040},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  1
};

gProfessionTower[272] = {
	 -- 层数
	id =  272,
	 -- 描述
	describe =  "28-2",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {869410000,4347050,34776400,34776400,34776400,34776400},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[273] = {
	 -- 层数
	id =  273,
	 -- 描述
	describe =  "28-3",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {881494000,4407470,35259760,35259760,35259760,35259760},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[274] = {
	 -- 层数
	id =  274,
	 -- 描述
	describe =  "28-4",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {893578000,4467890,35743120,35743120,35743120,35743120},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[275] = {
	 -- 层数
	id =  275,
	 -- 描述
	describe =  "28-5",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {905662000,4528310,36226480,36226480,36226480,36226480},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[276] = {
	 -- 层数
	id =  276,
	 -- 描述
	describe =  "28-6",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {917746000,4588730,36709840,36709840,36709840,36709840},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[277] = {
	 -- 层数
	id =  277,
	 -- 描述
	describe =  "28-7",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {929830000,4649150,37193200,37193200,37193200,37193200},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[278] = {
	 -- 层数
	id =  278,
	 -- 描述
	describe =  "28-8",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {941914000,4709570,37676560,37676560,37676560,37676560},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[279] = {
	 -- 层数
	id =  279,
	 -- 描述
	describe =  "28-9",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {953998000,4769990,38159920,38159920,38159920,38159920},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[280] = {
	 -- 层数
	id =  280,
	 -- 描述
	describe =  "28-10",
	 -- 是否为首领
	isBoss =  1,
	 -- 怪物主要属性
	mainAttribute =  {966082000,4830410,38643280,38643280,38643280,38643280},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  50,
	 -- 首通奖励钥匙数量
	firstRewardKey =  30,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  2,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[281] = {
	 -- 层数
	id =  281,
	 -- 描述
	describe =  "29-1",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {1014386000,5071930,40575440,40575440,40575440,40575440},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  1
};

gProfessionTower[282] = {
	 -- 层数
	id =  282,
	 -- 描述
	describe =  "29-2",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {1062690000,5313450,42507600,42507600,42507600,42507600},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[283] = {
	 -- 层数
	id =  283,
	 -- 描述
	describe =  "29-3",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {1110994000,5554970,44439760,44439760,44439760,44439760},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[284] = {
	 -- 层数
	id =  284,
	 -- 描述
	describe =  "29-4",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {1159298000,5796490,46371920,46371920,46371920,46371920},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[285] = {
	 -- 层数
	id =  285,
	 -- 描述
	describe =  "29-5",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {1207602000,6038010,48304080,48304080,48304080,48304080},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[286] = {
	 -- 层数
	id =  286,
	 -- 描述
	describe =  "29-6",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {1255907000,6279535,50236280,50236280,50236280,50236280},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[287] = {
	 -- 层数
	id =  287,
	 -- 描述
	describe =  "29-7",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {1304211000,6521055,52168440,52168440,52168440,52168440},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[288] = {
	 -- 层数
	id =  288,
	 -- 描述
	describe =  "29-8",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {1352515000,6762575,54100600,54100600,54100600,54100600},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[289] = {
	 -- 层数
	id =  289,
	 -- 描述
	describe =  "29-9",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {1400819000,7004095,56032760,56032760,56032760,56032760},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[290] = {
	 -- 层数
	id =  290,
	 -- 描述
	describe =  "29-10",
	 -- 是否为首领
	isBoss =  1,
	 -- 怪物主要属性
	mainAttribute =  {1449123000,7245615,57964920,57964920,57964920,57964920},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  50,
	 -- 首通奖励钥匙数量
	firstRewardKey =  30,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  2,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[291] = {
	 -- 层数
	id =  291,
	 -- 描述
	describe =  "30-1",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {1497427000,7487135,59897080,59897080,59897080,59897080},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  1
};

gProfessionTower[292] = {
	 -- 层数
	id =  292,
	 -- 描述
	describe =  "30-2",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {1545731000,7728655,61829240,61829240,61829240,61829240},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[293] = {
	 -- 层数
	id =  293,
	 -- 描述
	describe =  "30-3",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {1594035000,7970175,63761400,63761400,63761400,63761400},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[294] = {
	 -- 层数
	id =  294,
	 -- 描述
	describe =  "30-4",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {1642339000,8211695,65693560,65693560,65693560,65693560},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[295] = {
	 -- 层数
	id =  295,
	 -- 描述
	describe =  "30-5",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {1690643000,8453215,67625720,67625720,67625720,67625720},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[296] = {
	 -- 层数
	id =  296,
	 -- 描述
	describe =  "30-6",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {1738947000,8694735,69557880,69557880,69557880,69557880},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[297] = {
	 -- 层数
	id =  297,
	 -- 描述
	describe =  "30-7",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {1787251000,8936255,71490040,71490040,71490040,71490040},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[298] = {
	 -- 层数
	id =  298,
	 -- 描述
	describe =  "30-8",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {1835556000,9177780,73422240,73422240,73422240,73422240},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[299] = {
	 -- 层数
	id =  299,
	 -- 描述
	describe =  "30-9",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {1883860000,9419300,75354400,75354400,75354400,75354400},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[300] = {
	 -- 层数
	id =  300,
	 -- 描述
	describe =  "30-10",
	 -- 是否为首领
	isBoss =  1,
	 -- 怪物主要属性
	mainAttribute =  {1932164000,9660820,77286560,77286560,77286560,77286560},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  50,
	 -- 首通奖励钥匙数量
	firstRewardKey =  30,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  2,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[301] = {
	 -- 层数
	id =  301,
	 -- 描述
	describe =  "31-1",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {2028772000,10143860,81150880,81150880,81150880,81150880},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  1
};

gProfessionTower[302] = {
	 -- 层数
	id =  302,
	 -- 描述
	describe =  "31-2",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {2125380000,10626900,85015200,85015200,85015200,85015200},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[303] = {
	 -- 层数
	id =  303,
	 -- 描述
	describe =  "31-3",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {2221988000,11109940,88879520,88879520,88879520,88879520},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[304] = {
	 -- 层数
	id =  304,
	 -- 描述
	describe =  "31-4",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {2318596000,11592980,92743840,92743840,92743840,92743840},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[305] = {
	 -- 层数
	id =  305,
	 -- 描述
	describe =  "31-5",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {2415204000,12076020,96608160,96608160,96608160,96608160},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[306] = {
	 -- 层数
	id =  306,
	 -- 描述
	describe =  "31-6",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {2511813000,12559065,100472520,100472520,100472520,100472520},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[307] = {
	 -- 层数
	id =  307,
	 -- 描述
	describe =  "31-7",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {2608421000,13042105,104336840,104336840,104336840,104336840},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[308] = {
	 -- 层数
	id =  308,
	 -- 描述
	describe =  "31-8",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {2705029000,13525145,108201160,108201160,108201160,108201160},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[309] = {
	 -- 层数
	id =  309,
	 -- 描述
	describe =  "31-9",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {2801637000,14008185,112065480,112065480,112065480,112065480},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[310] = {
	 -- 层数
	id =  310,
	 -- 描述
	describe =  "31-10",
	 -- 是否为首领
	isBoss =  1,
	 -- 怪物主要属性
	mainAttribute =  {2898245000,14491225,115929800,115929800,115929800,115929800},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  50,
	 -- 首通奖励钥匙数量
	firstRewardKey =  30,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  2,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[311] = {
	 -- 层数
	id =  311,
	 -- 描述
	describe =  "32-1",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {2994853000,14974265,119794120,119794120,119794120,119794120},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  1
};

gProfessionTower[312] = {
	 -- 层数
	id =  312,
	 -- 描述
	describe =  "32-2",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {3091462000,15457310,123658480,123658480,123658480,123658480},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[313] = {
	 -- 层数
	id =  313,
	 -- 描述
	describe =  "32-3",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {3188070000,15940350,127522800,127522800,127522800,127522800},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[314] = {
	 -- 层数
	id =  314,
	 -- 描述
	describe =  "32-4",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {3284678000,16423390,131387120,131387120,131387120,131387120},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[315] = {
	 -- 层数
	id =  315,
	 -- 描述
	describe =  "32-5",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {3381286000,16906430,135251440,135251440,135251440,135251440},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[316] = {
	 -- 层数
	id =  316,
	 -- 描述
	describe =  "32-6",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {3477894000,17389470,139115760,139115760,139115760,139115760},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[317] = {
	 -- 层数
	id =  317,
	 -- 描述
	describe =  "32-7",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {3574502000,17872510,142980080,142980080,142980080,142980080},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[318] = {
	 -- 层数
	id =  318,
	 -- 描述
	describe =  "32-8",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {3671111000,18355555,146844440,146844440,146844440,146844440},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[319] = {
	 -- 层数
	id =  319,
	 -- 描述
	describe =  "32-9",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {3767719000,18838595,150708760,150708760,150708760,150708760},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[320] = {
	 -- 层数
	id =  320,
	 -- 描述
	describe =  "32-10",
	 -- 是否为首领
	isBoss =  1,
	 -- 怪物主要属性
	mainAttribute =  {3864327000,19321635,154573080,154573080,154573080,154573080},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  50,
	 -- 首通奖励钥匙数量
	firstRewardKey =  30,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  2,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[321] = {
	 -- 层数
	id =  321,
	 -- 描述
	describe =  "33-1",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {4057543000,20287715,162301720,162301720,162301720,162301720},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  1
};

gProfessionTower[322] = {
	 -- 层数
	id =  322,
	 -- 描述
	describe =  "33-2",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {4250760000,21253800,170030400,170030400,170030400,170030400},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[323] = {
	 -- 层数
	id =  323,
	 -- 描述
	describe =  "33-3",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {4443976000,22219880,177759040,177759040,177759040,177759040},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[324] = {
	 -- 层数
	id =  324,
	 -- 描述
	describe =  "33-4",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {4637192000,23185960,185487680,185487680,185487680,185487680},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[325] = {
	 -- 层数
	id =  325,
	 -- 描述
	describe =  "33-5",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {4830408000,24152040,193216320,193216320,193216320,193216320},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[326] = {
	 -- 层数
	id =  326,
	 -- 描述
	describe =  "33-6",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {5023625000,25118125,200945000,200945000,200945000,200945000},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[327] = {
	 -- 层数
	id =  327,
	 -- 描述
	describe =  "33-7",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {5216841000,26084205,208673640,208673640,208673640,208673640},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[328] = {
	 -- 层数
	id =  328,
	 -- 描述
	describe =  "33-8",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {5410057000,27050285,216402280,216402280,216402280,216402280},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[329] = {
	 -- 层数
	id =  329,
	 -- 描述
	describe =  "33-9",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {5603274000,28016370,224130960,224130960,224130960,224130960},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[330] = {
	 -- 层数
	id =  330,
	 -- 描述
	describe =  "33-10",
	 -- 是否为首领
	isBoss =  1,
	 -- 怪物主要属性
	mainAttribute =  {5796490000,28982450,231859600,231859600,231859600,231859600},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  50,
	 -- 首通奖励钥匙数量
	firstRewardKey =  30,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  2,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[331] = {
	 -- 层数
	id =  331,
	 -- 描述
	describe =  "34-1",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {5989706000,29948530,239588240,239588240,239588240,239588240},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  1
};

gProfessionTower[332] = {
	 -- 层数
	id =  332,
	 -- 描述
	describe =  "34-2",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {6182923000,30914615,247316920,247316920,247316920,247316920},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[333] = {
	 -- 层数
	id =  333,
	 -- 描述
	describe =  "34-3",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {6376139000,31880695,255045560,255045560,255045560,255045560},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[334] = {
	 -- 层数
	id =  334,
	 -- 描述
	describe =  "34-4",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {6569355000,32846775,262774200,262774200,262774200,262774200},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[335] = {
	 -- 层数
	id =  335,
	 -- 描述
	describe =  "34-5",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {6762572000,33812860,270502880,270502880,270502880,270502880},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[336] = {
	 -- 层数
	id =  336,
	 -- 描述
	describe =  "34-6",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {6955788000,34778940,278231520,278231520,278231520,278231520},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[337] = {
	 -- 层数
	id =  337,
	 -- 描述
	describe =  "34-7",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {7149004000,35745020,285960160,285960160,285960160,285960160},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[338] = {
	 -- 层数
	id =  338,
	 -- 描述
	describe =  "34-8",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {7342221000,36711105,293688840,293688840,293688840,293688840},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[339] = {
	 -- 层数
	id =  339,
	 -- 描述
	describe =  "34-9",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {7535437000,37677185,301417480,301417480,301417480,301417480},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[340] = {
	 -- 层数
	id =  340,
	 -- 描述
	describe =  "34-10",
	 -- 是否为首领
	isBoss =  1,
	 -- 怪物主要属性
	mainAttribute =  {7728653000,38643265,309146120,309146120,309146120,309146120},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  50,
	 -- 首通奖励钥匙数量
	firstRewardKey =  30,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  2,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[341] = {
	 -- 层数
	id =  341,
	 -- 描述
	describe =  "35-1",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {8115086000,40575430,324603440,324603440,324603440,324603440},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  1
};

gProfessionTower[342] = {
	 -- 层数
	id =  342,
	 -- 描述
	describe =  "35-2",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {8501519000,42507595,340060760,340060760,340060760,340060760},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[343] = {
	 -- 层数
	id =  343,
	 -- 描述
	describe =  "35-3",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {8887951000,44439755,355518040,355518040,355518040,355518040},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[344] = {
	 -- 层数
	id =  344,
	 -- 描述
	describe =  "35-4",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {9274384000,46371920,370975360,370975360,370975360,370975360},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[345] = {
	 -- 层数
	id =  345,
	 -- 描述
	describe =  "35-5",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {9660816000,48304080,386432640,386432640,386432640,386432640},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[346] = {
	 -- 层数
	id =  346,
	 -- 描述
	describe =  "35-6",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {10047249000,50236245,401889960,401889960,401889960,401889960},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[347] = {
	 -- 层数
	id =  347,
	 -- 描述
	describe =  "35-7",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {10433682000,52168410,417347280,417347280,417347280,417347280},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[348] = {
	 -- 层数
	id =  348,
	 -- 描述
	describe =  "35-8",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {10820114000,54100570,432804560,432804560,432804560,432804560},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[349] = {
	 -- 层数
	id =  349,
	 -- 描述
	describe =  "35-9",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {11206547000,56032735,448261880,448261880,448261880,448261880},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[350] = {
	 -- 层数
	id =  350,
	 -- 描述
	describe =  "35-10",
	 -- 是否为首领
	isBoss =  1,
	 -- 怪物主要属性
	mainAttribute =  {11592980000,57964900,463719200,463719200,463719200,463719200},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  50,
	 -- 首通奖励钥匙数量
	firstRewardKey =  30,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  2,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[351] = {
	 -- 层数
	id =  351,
	 -- 描述
	describe =  "36-1",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {11979412000,59897060,479176480,479176480,479176480,479176480},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  1
};

gProfessionTower[352] = {
	 -- 层数
	id =  352,
	 -- 描述
	describe =  "36-2",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {12365845000,61829225,494633800,494633800,494633800,494633800},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[353] = {
	 -- 层数
	id =  353,
	 -- 描述
	describe =  "36-3",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {12752278000,63761390,510091120,510091120,510091120,510091120},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[354] = {
	 -- 层数
	id =  354,
	 -- 描述
	describe =  "36-4",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {13138710000,65693550,525548400,525548400,525548400,525548400},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[355] = {
	 -- 层数
	id =  355,
	 -- 描述
	describe =  "36-5",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {13525143000,67625715,541005720,541005720,541005720,541005720},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[356] = {
	 -- 层数
	id =  356,
	 -- 描述
	describe =  "36-6",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {13911576000,69557880,556463040,556463040,556463040,556463040},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[357] = {
	 -- 层数
	id =  357,
	 -- 描述
	describe =  "36-7",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {14298008000,71490040,571920320,571920320,571920320,571920320},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[358] = {
	 -- 层数
	id =  358,
	 -- 描述
	describe =  "36-8",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {14684441000,73422205,587377640,587377640,587377640,587377640},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[359] = {
	 -- 层数
	id =  359,
	 -- 描述
	describe =  "36-9",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {15070873000,75354365,602834920,602834920,602834920,602834920},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[360] = {
	 -- 层数
	id =  360,
	 -- 描述
	describe =  "36-10",
	 -- 是否为首领
	isBoss =  1,
	 -- 怪物主要属性
	mainAttribute =  {15457306000,77286530,618292240,618292240,618292240,618292240},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  50,
	 -- 首通奖励钥匙数量
	firstRewardKey =  30,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  2,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[361] = {
	 -- 层数
	id =  361,
	 -- 描述
	describe =  "37-1",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {15843739000,79218695,633749560,633749560,633749560,633749560},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  1
};

gProfessionTower[362] = {
	 -- 层数
	id =  362,
	 -- 描述
	describe =  "37-2",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {16230171000,81150855,649206840,649206840,649206840,649206840},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[363] = {
	 -- 层数
	id =  363,
	 -- 描述
	describe =  "37-3",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {16616604000,83083020,664664160,664664160,664664160,664664160},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[364] = {
	 -- 层数
	id =  364,
	 -- 描述
	describe =  "37-4",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {17003037000,85015185,680121480,680121480,680121480,680121480},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[365] = {
	 -- 层数
	id =  365,
	 -- 描述
	describe =  "37-5",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {17389469000,86947345,695578760,695578760,695578760,695578760},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[366] = {
	 -- 层数
	id =  366,
	 -- 描述
	describe =  "37-6",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {17775902000,88879510,711036080,711036080,711036080,711036080},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[367] = {
	 -- 层数
	id =  367,
	 -- 描述
	describe =  "37-7",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {18162335000,90811675,726493400,726493400,726493400,726493400},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[368] = {
	 -- 层数
	id =  368,
	 -- 描述
	describe =  "37-8",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {18548767000,92743835,741950680,741950680,741950680,741950680},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[369] = {
	 -- 层数
	id =  369,
	 -- 描述
	describe =  "37-9",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {18935200000,94676000,757408000,757408000,757408000,757408000},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[370] = {
	 -- 层数
	id =  370,
	 -- 描述
	describe =  "37-10",
	 -- 是否为首领
	isBoss =  1,
	 -- 怪物主要属性
	mainAttribute =  {19321632000,96608160,772865280,772865280,772865280,772865280},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  50,
	 -- 首通奖励钥匙数量
	firstRewardKey =  30,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  2,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[371] = {
	 -- 层数
	id =  371,
	 -- 描述
	describe =  "38-1",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {19708065000,98540325,788322600,788322600,788322600,788322600},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  1
};

gProfessionTower[372] = {
	 -- 层数
	id =  372,
	 -- 描述
	describe =  "38-2",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {20094498000,100472490,803779920,803779920,803779920,803779920},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[373] = {
	 -- 层数
	id =  373,
	 -- 描述
	describe =  "38-3",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {20480930000,102404650,819237200,819237200,819237200,819237200},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[374] = {
	 -- 层数
	id =  374,
	 -- 描述
	describe =  "38-4",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {20867363000,104336815,834694520,834694520,834694520,834694520},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[375] = {
	 -- 层数
	id =  375,
	 -- 描述
	describe =  "38-5",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {21253796000,106268980,850151840,850151840,850151840,850151840},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[376] = {
	 -- 层数
	id =  376,
	 -- 描述
	describe =  "38-6",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {21640228000,108201140,865609120,865609120,865609120,865609120},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[377] = {
	 -- 层数
	id =  377,
	 -- 描述
	describe =  "38-7",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {22026661000,110133305,881066440,881066440,881066440,881066440},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[378] = {
	 -- 层数
	id =  378,
	 -- 描述
	describe =  "38-8",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {22413094000,112065470,896523760,896523760,896523760,896523760},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[379] = {
	 -- 层数
	id =  379,
	 -- 描述
	describe =  "38-9",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {22799526000,113997630,911981040,911981040,911981040,911981040},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[380] = {
	 -- 层数
	id =  380,
	 -- 描述
	describe =  "38-10",
	 -- 是否为首领
	isBoss =  1,
	 -- 怪物主要属性
	mainAttribute =  {23185959000,115929795,927438360,927438360,927438360,927438360},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  50,
	 -- 首通奖励钥匙数量
	firstRewardKey =  30,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  2,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[381] = {
	 -- 层数
	id =  381,
	 -- 描述
	describe =  "39-1",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {23572392000,117861960,942895680,942895680,942895680,942895680},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  1
};

gProfessionTower[382] = {
	 -- 层数
	id =  382,
	 -- 描述
	describe =  "39-2",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {23958824000,119794120,958352960,958352960,958352960,958352960},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[383] = {
	 -- 层数
	id =  383,
	 -- 描述
	describe =  "39-3",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {24345257000,121726285,973810280,973810280,973810280,973810280},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[384] = {
	 -- 层数
	id =  384,
	 -- 描述
	describe =  "39-4",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {24731689000,123658445,989267560,989267560,989267560,989267560},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[385] = {
	 -- 层数
	id =  385,
	 -- 描述
	describe =  "39-5",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {25118122000,125590610,1004724880,1004724880,1004724880,1004724880},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[386] = {
	 -- 层数
	id =  386,
	 -- 描述
	describe =  "39-6",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {25504555000,127522775,1020182200,1020182200,1020182200,1020182200},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[387] = {
	 -- 层数
	id =  387,
	 -- 描述
	describe =  "39-7",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {25890987000,129454935,1035639480,1035639480,1035639480,1035639480},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[388] = {
	 -- 层数
	id =  388,
	 -- 描述
	describe =  "39-8",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {26277420000,131387100,1051096800,1051096800,1051096800,1051096800},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[389] = {
	 -- 层数
	id =  389,
	 -- 描述
	describe =  "39-9",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {26663853000,133319265,1066554120,1066554120,1066554120,1066554120},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[390] = {
	 -- 层数
	id =  390,
	 -- 描述
	describe =  "39-10",
	 -- 是否为首领
	isBoss =  1,
	 -- 怪物主要属性
	mainAttribute =  {27050285000,135251425,1082011400,1082011400,1082011400,1082011400},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  50,
	 -- 首通奖励钥匙数量
	firstRewardKey =  30,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  2,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[391] = {
	 -- 层数
	id =  391,
	 -- 描述
	describe =  "40-1",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {27436718000,137183590,1097468720,1097468720,1097468720,1097468720},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  1
};

gProfessionTower[392] = {
	 -- 层数
	id =  392,
	 -- 描述
	describe =  "40-2",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {27823151000,139115755,1112926040,1112926040,1112926040,1112926040},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[393] = {
	 -- 层数
	id =  393,
	 -- 描述
	describe =  "40-3",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {28209583000,141047915,1128383320,1128383320,1128383320,1128383320},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[394] = {
	 -- 层数
	id =  394,
	 -- 描述
	describe =  "40-4",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {28596016000,142980080,1143840640,1143840640,1143840640,1143840640},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[395] = {
	 -- 层数
	id =  395,
	 -- 描述
	describe =  "40-5",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {28982448000,144912240,1159297920,1159297920,1159297920,1159297920},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[396] = {
	 -- 层数
	id =  396,
	 -- 描述
	describe =  "40-6",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {29368881000,146844405,1174755240,1174755240,1174755240,1174755240},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[397] = {
	 -- 层数
	id =  397,
	 -- 描述
	describe =  "40-7",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {29755314000,148776570,1190212560,1190212560,1190212560,1190212560},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[398] = {
	 -- 层数
	id =  398,
	 -- 描述
	describe =  "40-8",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {30141746000,150708730,1205669840,1205669840,1205669840,1205669840},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[399] = {
	 -- 层数
	id =  399,
	 -- 描述
	describe =  "40-9",
	 -- 是否为首领
	isBoss =  0,
	 -- 怪物主要属性
	mainAttribute =  {30528179000,152640895,1221127160,1221127160,1221127160,1221127160},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  10,
	 -- 首通奖励钥匙数量
	firstRewardKey =  8,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  1,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

gProfessionTower[400] = {
	 -- 层数
	id =  400,
	 -- 描述
	describe =  "40-10",
	 -- 是否为首领
	isBoss =  1,
	 -- 怪物主要属性
	mainAttribute =  {30914612000,154573060,1236584480,1236584480,1236584480,1236584480},
	 -- 怪物攻击间隔
	attackInterval =  {1.5},
	 -- 怪物次要属性比例
	minorAttributeRate =  1.5,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 路线buff
	routeBuff =  {{128046,129037},{129037,130046},{130046,131054},{131054,128046},{128046,130046}},
	 -- 首通奖励钻石数量
	firstRewardDiamond =  50,
	 -- 首通奖励钥匙数量
	firstRewardKey =  30,
	 -- 扫荡奖励钥匙数量
	quickRewardKey =  2,
	 -- 是否需要弹二次确认
	isConfirm =  0
};

return gProfessionTower
