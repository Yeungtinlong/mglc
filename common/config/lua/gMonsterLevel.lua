
-- gMonsterLevel.xlsx 怪物等级表
local gMonsterLevel = {};

-- 数量
gMonsterLevel.count = 600;

-- key数组
gMonsterLevel.keys = {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99,100,101,102,103,104,105,106,107,108,109,110,111,112,113,114,115,116,117,118,119,120,121,122,123,124,125,126,127,128,129,130,131,132,133,134,135,136,137,138,139,140,141,142,143,144,145,146,147,148,149,150,151,152,153,154,155,156,157,158,159,160,161,162,163,164,165,166,167,168,169,170,171,172,173,174,175,176,177,178,179,180,181,182,183,184,185,186,187,188,189,190,191,192,193,194,195,196,197,198,199,200,201,202,203,204,205,206,207,208,209,210,211,212,213,214,215,216,217,218,219,220,221,222,223,224,225,226,227,228,229,230,231,232,233,234,235,236,237,238,239,240,241,242,243,244,245,246,247,248,249,250,251,252,253,254,255,256,257,258,259,260,261,262,263,264,265,266,267,268,269,270,271,272,273,274,275,276,277,278,279,280,281,282,283,284,285,286,287,288,289,290,291,292,293,294,295,296,297,298,299,300,301,302,303,304,305,306,307,308,309,310,311,312,313,314,315,316,317,318,319,320,321,322,323,324,325,326,327,328,329,330,331,332,333,334,335,336,337,338,339,340,341,342,343,344,345,346,347,348,349,350,351,352,353,354,355,356,357,358,359,360,361,362,363,364,365,366,367,368,369,370,371,372,373,374,375,376,377,378,379,380,381,382,383,384,385,386,387,388,389,390,391,392,393,394,395,396,397,398,399,400,401,402,403,404,405,406,407,408,409,410,411,412,413,414,415,416,417,418,419,420,421,422,423,424,425,426,427,428,429,430,431,432,433,434,435,436,437,438,439,440,441,442,443,444,445,446,447,448,449,450,451,452,453,454,455,456,457,458,459,460,461,462,463,464,465,466,467,468,469,470,471,472,473,474,475,476,477,478,479,480,481,482,483,484,485,486,487,488,489,490,491,492,493,494,495,496,497,498,499,500,501,502,503,504,505,506,507,508,509,510,511,512,513,514,515,516,517,518,519,520,521,522,523,524,525,526,527,528,529,530,531,532,533,534,535,536,537,538,539,540,541,542,543,544,545,546,547,548,549,550,551,552,553,554,555,556,557,558,559,560,561,562,563,564,565,566,567,568,569,570,571,572,573,574,575,576,577,578,579,580,581,582,583,584,585,586,587,588,589,590,591,592,593,594,595,596,597,598,599,600};




gMonsterLevel[1] = {
	 -- 等级
	level =  1,
	 -- 小怪经验
	exp =  140,
	 -- boss经验
	expBoss =  140,
	 -- 怪物冒险经验
	advExp =  14,
	 -- 修正金币
	gold =  190,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,100}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,100}},
	 -- 主要属性
	mainAttribute =  {200,1,20,20,20,20,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.4
};

gMonsterLevel[2] = {
	 -- 等级
	level =  2,
	 -- 小怪经验
	exp =  200,
	 -- boss经验
	expBoss =  200,
	 -- 怪物冒险经验
	advExp =  20,
	 -- 修正金币
	gold =  195,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,100}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,100}},
	 -- 主要属性
	mainAttribute =  {250,1,28,28,28,28,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.4
};

gMonsterLevel[3] = {
	 -- 等级
	level =  3,
	 -- 小怪经验
	exp =  160,
	 -- boss经验
	expBoss =  160,
	 -- 怪物冒险经验
	advExp =  16,
	 -- 修正金币
	gold =  200,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,100}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,100}},
	 -- 主要属性
	mainAttribute =  {330,2,34,34,34,34,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.5
};

gMonsterLevel[4] = {
	 -- 等级
	level =  4,
	 -- 小怪经验
	exp =  160,
	 -- boss经验
	expBoss =  160,
	 -- 怪物冒险经验
	advExp =  16,
	 -- 修正金币
	gold =  205,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,100}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,100}},
	 -- 主要属性
	mainAttribute =  {400,2,40,40,40,40,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.5
};

gMonsterLevel[5] = {
	 -- 等级
	level =  5,
	 -- 小怪经验
	exp =  160,
	 -- boss经验
	expBoss =  160,
	 -- 怪物冒险经验
	advExp =  16,
	 -- 修正金币
	gold =  210,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,100}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,100}},
	 -- 主要属性
	mainAttribute =  {450,2,45,45,45,45,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.5
};

gMonsterLevel[6] = {
	 -- 等级
	level =  6,
	 -- 小怪经验
	exp =  160,
	 -- boss经验
	expBoss =  160,
	 -- 怪物冒险经验
	advExp =  16,
	 -- 修正金币
	gold =  210,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,100}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,100}},
	 -- 主要属性
	mainAttribute =  {450,2,45,45,45,45,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.5
};

gMonsterLevel[7] = {
	 -- 等级
	level =  7,
	 -- 小怪经验
	exp =  160,
	 -- boss经验
	expBoss =  160,
	 -- 怪物冒险经验
	advExp =  16,
	 -- 修正金币
	gold =  210,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,100}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,100}},
	 -- 主要属性
	mainAttribute =  {450,2,45,45,45,45,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.5
};

gMonsterLevel[8] = {
	 -- 等级
	level =  8,
	 -- 小怪经验
	exp =  160,
	 -- boss经验
	expBoss =  160,
	 -- 怪物冒险经验
	advExp =  16,
	 -- 修正金币
	gold =  210,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,100}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,100}},
	 -- 主要属性
	mainAttribute =  {450,2,45,45,45,45,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.5
};

gMonsterLevel[9] = {
	 -- 等级
	level =  9,
	 -- 小怪经验
	exp =  160,
	 -- boss经验
	expBoss =  160,
	 -- 怪物冒险经验
	advExp =  16,
	 -- 修正金币
	gold =  210,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,100}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,100}},
	 -- 主要属性
	mainAttribute =  {450,2,45,45,45,45,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.5
};

gMonsterLevel[10] = {
	 -- 等级
	level =  10,
	 -- 小怪经验
	exp =  160,
	 -- boss经验
	expBoss =  160,
	 -- 怪物冒险经验
	advExp =  16,
	 -- 修正金币
	gold =  210,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,100}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,100}},
	 -- 主要属性
	mainAttribute =  {450,2,45,45,45,45,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.5
};

gMonsterLevel[11] = {
	 -- 等级
	level =  11,
	 -- 小怪经验
	exp =  120,
	 -- boss经验
	expBoss =  120,
	 -- 怪物冒险经验
	advExp =  12,
	 -- 修正金币
	gold =  278,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {400,2,45,45,45,45,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.5
};

gMonsterLevel[12] = {
	 -- 等级
	level =  12,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  285,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {600,3,50,50,50,50,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.5
};

gMonsterLevel[13] = {
	 -- 等级
	level =  13,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  293,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {800,4,60,60,60,60,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.6
};

gMonsterLevel[14] = {
	 -- 等级
	level =  14,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  300,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {900,5,70,70,70,70,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.6
};

gMonsterLevel[15] = {
	 -- 等级
	level =  15,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  308,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1000,5,80,80,80,80,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.6
};

gMonsterLevel[16] = {
	 -- 等级
	level =  16,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  315,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1100,6,90,90,90,90,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.7
};

gMonsterLevel[17] = {
	 -- 等级
	level =  17,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  323,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1200,6,110,110,110,110,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.7
};

gMonsterLevel[18] = {
	 -- 等级
	level =  18,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  323,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1200,6,110,110,110,110,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.7
};

gMonsterLevel[19] = {
	 -- 等级
	level =  19,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  323,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1200,6,110,110,110,110,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.7
};

gMonsterLevel[20] = {
	 -- 等级
	level =  20,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  323,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1200,6,110,110,110,110,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.7
};

gMonsterLevel[21] = {
	 -- 等级
	level =  21,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  555,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1200,6,110,110,110,110,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.7
};

gMonsterLevel[22] = {
	 -- 等级
	level =  22,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  570,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1400,7,120,120,120,120,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.7
};

gMonsterLevel[23] = {
	 -- 等级
	level =  23,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  585,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1600,8,130,130,130,130,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.7
};

gMonsterLevel[24] = {
	 -- 等级
	level =  24,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  600,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1650,8,135,135,135,135,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.7
};

gMonsterLevel[25] = {
	 -- 等级
	level =  25,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  606,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1800,9,140,140,140,140,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.7
};

gMonsterLevel[26] = {
	 -- 等级
	level =  26,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  615,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1900,10,145,145,145,145,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.7
};

gMonsterLevel[27] = {
	 -- 等级
	level =  27,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  630,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {2100,11,155,155,155,155,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.7
};

gMonsterLevel[28] = {
	 -- 等级
	level =  28,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  645,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {2400,12,170,170,170,170,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.7
};

gMonsterLevel[29] = {
	 -- 等级
	level =  29,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  645,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {2400,12,170,170,170,170,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.7
};

gMonsterLevel[30] = {
	 -- 等级
	level =  30,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  645,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {2400,12,170,170,170,170,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.7
};

gMonsterLevel[31] = {
	 -- 等级
	level =  31,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  1128,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {2300,12,170,170,170,170,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.7
};

gMonsterLevel[32] = {
	 -- 等级
	level =  32,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  1146,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {2500,13,180,180,180,180,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.7
};

gMonsterLevel[33] = {
	 -- 等级
	level =  33,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  1164,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {2900,15,200,200,200,200,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.7
};

gMonsterLevel[34] = {
	 -- 等级
	level =  34,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  1182,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {2900,15,210,210,210,210,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.7
};

gMonsterLevel[35] = {
	 -- 等级
	level =  35,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  1200,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {3000,15,215,215,215,215,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.7
};

gMonsterLevel[36] = {
	 -- 等级
	level =  36,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  1212,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {3300,17,230,230,230,230,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.8
};

gMonsterLevel[37] = {
	 -- 等级
	level =  37,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  1218,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {3400,17,245,245,245,245,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.8
};

gMonsterLevel[38] = {
	 -- 等级
	level =  38,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  1236,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {3500,18,255,255,255,255,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.8
};

gMonsterLevel[39] = {
	 -- 等级
	level =  39,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  1254,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {3700,19,270,270,270,270,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.8
};

gMonsterLevel[40] = {
	 -- 等级
	level =  40,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  1272,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {3900,20,290,290,290,290,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.8
};

gMonsterLevel[41] = {
	 -- 等级
	level =  41,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  1504,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {3800,19,280,280,280,280,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.8
};

gMonsterLevel[42] = {
	 -- 等级
	level =  42,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  1528,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {3900,20,290,290,290,290,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.8
};

gMonsterLevel[43] = {
	 -- 等级
	level =  43,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  1552,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {4320,22,300,300,300,300,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.8
};

gMonsterLevel[44] = {
	 -- 等级
	level =  44,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  1576,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {5000,25,330,330,330,330,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.8
};

gMonsterLevel[45] = {
	 -- 等级
	level =  45,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  1600,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {5200,26,345,345,345,345,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.8
};

gMonsterLevel[46] = {
	 -- 等级
	level =  46,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  1616,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {5400,27,360,360,360,360,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.9
};

gMonsterLevel[47] = {
	 -- 等级
	level =  47,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  1624,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {6000,30,400,400,400,400,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.9
};

gMonsterLevel[48] = {
	 -- 等级
	level =  48,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  1648,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {6200,31,413,413,413,413,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.9
};

gMonsterLevel[49] = {
	 -- 等级
	level =  49,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  1672,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {6400,32,427,427,427,427,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.9
};

gMonsterLevel[50] = {
	 -- 等级
	level =  50,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  1696,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {6900,35,460,460,460,460,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.9
};

gMonsterLevel[51] = {
	 -- 等级
	level =  51,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  1701,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {6700,34,447,447,447,447,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.9
};

gMonsterLevel[52] = {
	 -- 等级
	level =  52,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  1719,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {7000,35,467,467,467,467,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.9
};

gMonsterLevel[53] = {
	 -- 等级
	level =  53,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  1746,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {7800,39,520,520,520,520,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.9
};

gMonsterLevel[54] = {
	 -- 等级
	level =  54,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  1773,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {8000,40,533,533,533,533,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.9
};

gMonsterLevel[55] = {
	 -- 等级
	level =  55,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  1800,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {8200,41,547,547,547,547,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.9
};

gMonsterLevel[56] = {
	 -- 等级
	level =  56,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  1818,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {8700,44,580,580,580,580,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.9
};

gMonsterLevel[57] = {
	 -- 等级
	level =  57,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  1827,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {8800,44,587,587,587,587,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.9
};

gMonsterLevel[58] = {
	 -- 等级
	level =  58,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  1854,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {9000,45,600,600,600,600,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.9
};

gMonsterLevel[59] = {
	 -- 等级
	level =  59,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  1881,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {9200,46,613,613,613,613,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.9
};

gMonsterLevel[60] = {
	 -- 等级
	level =  60,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  1908,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {9800,49,653,653,653,653,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.9
};

gMonsterLevel[61] = {
	 -- 等级
	level =  61,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  2528,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {9200,46,613,613,613,613,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.9
};

gMonsterLevel[62] = {
	 -- 等级
	level =  62,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  2559,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {9400,47,627,627,627,627,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.9
};

gMonsterLevel[63] = {
	 -- 等级
	level =  63,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  2588,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {9600,48,640,640,640,640,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.9
};

gMonsterLevel[64] = {
	 -- 等级
	level =  64,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  2618,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {10000,50,667,667,667,667,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.9
};

gMonsterLevel[65] = {
	 -- 等级
	level =  65,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  2647,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {10100,51,673,673,673,673,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.9
};

gMonsterLevel[66] = {
	 -- 等级
	level =  66,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  2662,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {10200,51,680,680,680,680,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.9
};

gMonsterLevel[67] = {
	 -- 等级
	level =  67,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  2665,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {10600,53,707,707,707,707,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.9
};

gMonsterLevel[68] = {
	 -- 等级
	level =  68,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  2693,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {10800,54,720,720,720,720,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.9
};

gMonsterLevel[69] = {
	 -- 等级
	level =  69,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  2722,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {11200,56,747,747,747,747,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.9
};

gMonsterLevel[70] = {
	 -- 等级
	level =  70,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  2749,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {11800,59,787,787,787,787,1.5},
	 -- 次要属性比例
	minorAttributeRate =  0.9
};

gMonsterLevel[71] = {
	 -- 等级
	level =  71,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  3642,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {11700,59,780,780,780,780,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1
};

gMonsterLevel[72] = {
	 -- 等级
	level =  72,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  3685,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {12120,61,808,808,808,808,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1
};

gMonsterLevel[73] = {
	 -- 等级
	level =  73,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  3727,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {12840,64,856,856,856,856,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1
};

gMonsterLevel[74] = {
	 -- 等级
	level =  74,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  3769,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {13860,69,924,924,924,924,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1
};

gMonsterLevel[75] = {
	 -- 等级
	level =  75,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  3810,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {14280,71,952,952,952,952,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1
};

gMonsterLevel[76] = {
	 -- 等级
	level =  76,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  3833,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {15000,75,1000,1000,1000,1000,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1
};

gMonsterLevel[77] = {
	 -- 等级
	level =  77,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  3835,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {16020,80,1068,1068,1068,1068,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1
};

gMonsterLevel[78] = {
	 -- 等级
	level =  78,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  3876,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {16440,82,1096,1096,1096,1096,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1
};

gMonsterLevel[79] = {
	 -- 等级
	level =  79,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  3915,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {17160,86,1144,1144,1144,1144,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1
};

gMonsterLevel[80] = {
	 -- 等级
	level =  80,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  3954,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {18500,93,1233,1233,1233,1233,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1
};

gMonsterLevel[81] = {
	 -- 等级
	level =  81,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  4189,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {18400,92,1227,1227,1227,1227,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.1
};

gMonsterLevel[82] = {
	 -- 等级
	level =  82,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  4238,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {19000,95,1267,1267,1267,1267,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.1
};

gMonsterLevel[83] = {
	 -- 等级
	level =  83,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  4286,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {20200,101,1347,1347,1347,1347,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.1
};

gMonsterLevel[84] = {
	 -- 等级
	level =  84,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  4333,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {21000,105,1400,1400,1400,1400,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.1
};

gMonsterLevel[85] = {
	 -- 等级
	level =  85,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  4380,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {21900,110,1460,1460,1460,1460,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.1
};

gMonsterLevel[86] = {
	 -- 等级
	level =  86,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  4405,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {23200,116,1547,1547,1547,1547,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.1
};

gMonsterLevel[87] = {
	 -- 等级
	level =  87,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  4407,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {23800,119,1587,1587,1587,1587,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.1
};

gMonsterLevel[88] = {
	 -- 等级
	level =  88,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  4453,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {24300,122,1620,1620,1620,1620,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.1
};

gMonsterLevel[89] = {
	 -- 等级
	level =  89,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  4498,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {25000,125,1667,1667,1667,1667,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.1
};

gMonsterLevel[90] = {
	 -- 等级
	level =  90,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  4542,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {26600,133,1773,1773,1773,1773,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.1
};

gMonsterLevel[91] = {
	 -- 等级
	level =  91,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  4811,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {26400,132,1760,1760,1760,1760,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[92] = {
	 -- 等级
	level =  92,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  4866,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {28000,140,1867,1867,1867,1867,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[93] = {
	 -- 等级
	level =  93,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  4920,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {30200,151,2013,2013,2013,2013,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[94] = {
	 -- 等级
	level =  94,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  4974,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {32900,165,2193,2193,2193,2193,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[95] = {
	 -- 等级
	level =  95,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  5026,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {34800,174,2320,2320,2320,2320,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[96] = {
	 -- 等级
	level =  96,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  5053,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {36500,183,2433,2433,2433,2433,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[97] = {
	 -- 等级
	level =  97,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  5055,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {39100,196,2607,2607,2607,2607,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[98] = {
	 -- 等级
	level =  98,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  5106,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {40960,205,2731,2731,2731,2731,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[99] = {
	 -- 等级
	level =  99,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  5156,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {42800,214,2853,2853,2853,2853,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[100] = {
	 -- 等级
	level =  100,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  5206,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {45000,225,3000,3000,3000,3000,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[101] = {
	 -- 等级
	level =  101,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  5513,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {43200,216,2880,2880,2880,2880,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[102] = {
	 -- 等级
	level =  102,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  5575,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {43960,220,2931,2931,2931,2931,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[103] = {
	 -- 等级
	level =  103,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  5636,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {45710,229,3047,3047,3047,3047,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[104] = {
	 -- 等级
	level =  104,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  5696,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {47470,237,3165,3165,3165,3165,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[105] = {
	 -- 等级
	level =  105,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  5755,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {49220,246,3281,3281,3281,3281,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[106] = {
	 -- 等级
	level =  106,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  5773,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {52250,261,3483,3483,3483,3483,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[107] = {
	 -- 等级
	level =  107,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  5785,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {52950,265,3530,3530,3530,3530,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[108] = {
	 -- 等级
	level =  108,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  5842,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {54480,272,3632,3632,3632,3632,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[109] = {
	 -- 等级
	level =  109,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  5899,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {56240,281,3749,3749,3749,3749,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[110] = {
	 -- 等级
	level =  110,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  5954,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {58100,291,3873,3873,3873,3873,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[111] = {
	 -- 等级
	level =  111,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  6305,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {57200,286,3813,3813,3813,3813,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[112] = {
	 -- 等级
	level =  112,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  6374,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {58140,291,3876,3876,3876,3876,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[113] = {
	 -- 等级
	level =  113,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  6442,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {63680,318,4245,4245,4245,4245,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[114] = {
	 -- 等级
	level =  114,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  6509,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {66720,334,4448,4448,4448,4448,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[115] = {
	 -- 等级
	level =  115,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  6575,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {69760,349,4651,4651,4651,4651,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[116] = {
	 -- 等级
	level =  116,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  6594,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {75130,376,5009,5009,5009,5009,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[117] = {
	 -- 等级
	level =  117,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  6606,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {78250,391,5217,5217,5217,5217,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[118] = {
	 -- 等级
	level =  118,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  6670,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {81380,407,5425,5425,5425,5425,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[119] = {
	 -- 等级
	level =  119,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  6732,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {84500,423,5633,5633,5633,5633,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[120] = {
	 -- 等级
	level =  120,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  6794,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {89220,446,5948,5948,5948,5948,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[121] = {
	 -- 等级
	level =  121,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  7192,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {88260,441,5884,5884,5884,5884,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[122] = {
	 -- 等级
	level =  122,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  7269,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {88950,445,5930,5930,5930,5930,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[123] = {
	 -- 等级
	level =  123,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  7344,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {93490,467,6233,6233,6233,6233,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[124] = {
	 -- 等级
	level =  124,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  7419,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {95950,480,6397,6397,6397,6397,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[125] = {
	 -- 等级
	level =  125,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  7492,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {98370,492,6558,6558,6558,6558,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[126] = {
	 -- 等级
	level =  126,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  7512,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {101510,508,6767,6767,6767,6767,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[127] = {
	 -- 等级
	level =  127,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  7524,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {107000,535,7133,7133,7133,7133,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[128] = {
	 -- 等级
	level =  128,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  7594,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {109400,547,7293,7293,7293,7293,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[129] = {
	 -- 等级
	level =  129,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  7663,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {111760,559,7451,7451,7451,7451,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[130] = {
	 -- 等级
	level =  130,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  7730,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,100}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,100}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {117060,585,7804,7804,7804,7804,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[131] = {
	 -- 等级
	level =  131,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  8182,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {116060,580,7737,7737,7737,7737,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[132] = {
	 -- 等级
	level =  132,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  8267,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {116580,583,7772,7772,7772,7772,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[133] = {
	 -- 等级
	level =  133,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  8350,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {120430,602,8029,8029,8029,8029,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[134] = {
	 -- 等级
	level =  134,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  8432,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {126120,631,8408,8408,8408,8408,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[135] = {
	 -- 等级
	level =  135,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  8513,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {128130,641,8542,8542,8542,8542,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[136] = {
	 -- 等级
	level =  136,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  8533,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {131010,655,8734,8734,8734,8734,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[137] = {
	 -- 等级
	level =  137,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  8544,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {136830,684,9122,9122,9122,9122,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[138] = {
	 -- 等级
	level =  138,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  8621,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {139680,698,9312,9312,9312,9312,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[139] = {
	 -- 等级
	level =  139,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  8696,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {142480,712,9499,9499,9499,9499,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[140] = {
	 -- 等级
	level =  140,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  8771,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {149800,749,9987,9987,9987,9987,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[141] = {
	 -- 等级
	level =  141,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  9279,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {148220,741,9881,9881,9881,9881,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[142] = {
	 -- 等级
	level =  142,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  9373,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {149100,746,9940,9940,9940,9940,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[143] = {
	 -- 等级
	level =  143,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  9465,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {155750,779,10383,10383,10383,10383,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[144] = {
	 -- 等级
	level =  144,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  9554,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {157860,789,10524,10524,10524,10524,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[145] = {
	 -- 等级
	level =  145,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  9643,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {161050,805,10737,10737,10737,10737,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[146] = {
	 -- 等级
	level =  146,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  9662,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {167820,839,11188,11188,11188,11188,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[147] = {
	 -- 等级
	level =  147,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  9671,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {169750,849,11317,11317,11317,11317,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[148] = {
	 -- 等级
	level =  148,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  9755,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {173600,868,11573,11573,11573,11573,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[149] = {
	 -- 等级
	level =  149,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  9837,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {177450,887,11830,11830,11830,11830,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[150] = {
	 -- 等级
	level =  150,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  9918,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {185520,928,12368,12368,12368,12368,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[151] = {
	 -- 等级
	level =  151,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  10489,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {184680,923,12312,12312,12312,12312,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[152] = {
	 -- 等级
	level =  152,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  10591,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {185560,928,12371,12371,12371,12371,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[153] = {
	 -- 等级
	level =  153,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  10691,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {189520,948,12635,12635,12635,12635,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[154] = {
	 -- 等级
	level =  154,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  10788,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {196770,984,13118,13118,13118,13118,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[155] = {
	 -- 等级
	level =  155,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  10884,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {199670,998,13311,13311,13311,13311,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[156] = {
	 -- 等级
	level =  156,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  10902,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {202410,1012,13494,13494,13494,13494,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[157] = {
	 -- 等级
	level =  157,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  10907,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {211230,1056,14082,14082,14082,14082,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[158] = {
	 -- 等级
	level =  158,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  10998,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {213810,1069,14254,14254,14254,14254,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[159] = {
	 -- 等级
	level =  159,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  11086,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {217870,1089,14525,14525,14525,14525,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[160] = {
	 -- 等级
	level =  160,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  11173,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {228940,1145,15263,15263,15263,15263,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[161] = {
	 -- 等级
	level =  161,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  11812,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {228280,1141,15219,15219,15219,15219,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[162] = {
	 -- 等级
	level =  162,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  11922,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {228500,1143,15233,15233,15233,15233,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[163] = {
	 -- 等级
	level =  163,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  12029,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {237760,1189,15851,15851,15851,15851,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[164] = {
	 -- 等级
	level =  164,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  12134,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {243570,1218,16238,16238,16238,16238,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[165] = {
	 -- 等级
	level =  165,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  12236,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {247550,1238,16503,16503,16503,16503,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[166] = {
	 -- 等级
	level =  166,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  12250,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {257080,1285,17139,17139,17139,17139,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[167] = {
	 -- 等级
	level =  167,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  12252,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {261020,1305,17401,17401,17401,17401,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[168] = {
	 -- 等级
	level =  168,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  12348,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {264880,1324,17659,17659,17659,17659,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[169] = {
	 -- 等级
	level =  169,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  12441,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {270660,1353,18044,18044,18044,18044,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[170] = {
	 -- 等级
	level =  170,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  12533,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {280900,1405,18727,18727,18727,18727,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[171] = {
	 -- 等级
	level =  171,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  13244,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {279940,1400,18663,18663,18663,18663,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[172] = {
	 -- 等级
	level =  172,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  13360,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {280670,1403,18711,18711,18711,18711,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[173] = {
	 -- 等级
	level =  173,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  13474,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {286270,1431,19085,19085,19085,19085,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[174] = {
	 -- 等级
	level =  174,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  13585,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {296100,1481,19740,19740,19740,19740,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[175] = {
	 -- 等级
	level =  175,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  13693,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {301590,1508,20106,20106,20106,20106,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[176] = {
	 -- 等级
	level =  176,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  13696,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {306980,1535,20465,20465,20465,20465,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[177] = {
	 -- 等级
	level =  177,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  13698,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {319250,1596,21283,21283,21283,21283,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[178] = {
	 -- 等级
	level =  178,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  13798,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {324570,1623,21638,21638,21638,21638,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[179] = {
	 -- 等级
	level =  179,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  13896,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {332230,1661,22149,22149,22149,22149,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[180] = {
	 -- 等级
	level =  180,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  13990,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {342300,1712,22820,22820,22820,22820,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[181] = {
	 -- 等级
	level =  181,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  14776,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {341510,1708,22767,22767,22767,22767,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[182] = {
	 -- 等级
	level =  182,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  14898,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {342920,1715,22861,22861,22861,22861,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[183] = {
	 -- 等级
	level =  183,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  15017,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {349100,1746,23273,23273,23273,23273,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[184] = {
	 -- 等级
	level =  184,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  15132,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {355050,1775,23670,23670,23670,23670,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[185] = {
	 -- 等级
	level =  185,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  15244,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {367790,1839,24519,24519,24519,24519,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[186] = {
	 -- 等级
	level =  186,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  15276,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {374190,1871,24946,24946,24946,24946,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[187] = {
	 -- 等级
	level =  187,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  15307,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {380480,1902,25365,25365,25365,25365,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[188] = {
	 -- 等级
	level =  188,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  15334,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {386650,1933,25777,25777,25777,25777,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[189] = {
	 -- 等级
	level =  189,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  15433,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {392720,1964,26181,26181,26181,26181,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[190] = {
	 -- 等级
	level =  190,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  15529,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {409450,2047,27297,27297,27297,27297,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[191] = {
	 -- 等级
	level =  191,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  16391,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {409190,2046,27279,27279,27279,27279,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[192] = {
	 -- 等级
	level =  192,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  16517,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {417550,2088,27837,27837,27837,27837,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[193] = {
	 -- 等级
	level =  193,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  16638,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {425990,2130,28399,28399,28399,28399,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[194] = {
	 -- 等级
	level =  194,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  16755,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {438490,2192,29233,29233,29233,29233,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[195] = {
	 -- 等级
	level =  195,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  16867,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {446800,2234,29787,29787,29787,29787,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[196] = {
	 -- 等级
	level =  196,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  16892,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {454970,2275,30331,30331,30331,30331,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[197] = {
	 -- 等级
	level =  197,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  16914,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {470910,2355,31394,31394,31394,31394,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[198] = {
	 -- 等级
	level =  198,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  16933,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {479010,2395,31934,31934,31934,31934,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[199] = {
	 -- 等级
	level =  199,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  17030,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {487910,2440,32527,32527,32527,32527,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[200] = {
	 -- 等级
	level =  200,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  17124,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {502800,2514,33520,33520,33520,33520,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[201] = {
	 -- 等级
	level =  201,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  18061,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {501210,2506,33414,33414,33414,33414,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[202] = {
	 -- 等级
	level =  202,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  18186,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {509850,2549,33990,33990,33990,33990,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[203] = {
	 -- 等级
	level =  203,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  18306,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {521910,2610,34794,34794,34794,34794,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[204] = {
	 -- 等级
	level =  204,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  18421,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {530360,2652,35357,35357,35357,35357,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[205] = {
	 -- 等级
	level =  205,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  18530,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {538680,2693,35912,35912,35912,35912,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[206] = {
	 -- 等级
	level =  206,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  18543,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {546870,2734,36458,36458,36458,36458,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[207] = {
	 -- 等级
	level =  207,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  18552,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {558750,2794,37250,37250,37250,37250,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[208] = {
	 -- 等级
	level =  208,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  18558,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {566750,2834,37783,37783,37783,37783,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[209] = {
	 -- 等级
	level =  209,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  18649,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {575070,2875,38338,38338,38338,38338,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[210] = {
	 -- 等级
	level =  210,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  18735,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {587800,2939,39187,39187,39187,39187,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[211] = {
	 -- 等级
	level =  211,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  19745,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {584940,2925,38996,38996,38996,38996,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[212] = {
	 -- 等级
	level =  212,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  19864,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {585010,2925,39001,39001,39001,39001,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[213] = {
	 -- 等级
	level =  213,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  19976,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {594880,2974,39659,39659,39659,39659,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[214] = {
	 -- 等级
	level =  214,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  20083,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {604600,3023,40307,40307,40307,40307,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[215] = {
	 -- 等级
	level =  215,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  20184,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {622860,3114,41524,41524,41524,41524,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[216] = {
	 -- 等级
	level =  216,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  20198,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {632500,3163,42167,42167,42167,42167,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[217] = {
	 -- 等级
	level =  217,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  20208,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {642000,3210,42800,42800,42800,42800,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[218] = {
	 -- 等级
	level =  218,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  20214,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {649900,3250,43327,43327,43327,43327,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[219] = {
	 -- 等级
	level =  219,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  20234,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {659020,3295,43935,43935,43935,43935,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[220] = {
	 -- 等级
	level =  220,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  20307,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {685000,3425,45667,45667,45667,45667,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[221] = {
	 -- 等级
	level =  221,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  21378,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {679660,3398,45311,45311,45311,45311,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[222] = {
	 -- 等级
	level =  222,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  21484,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {688310,3442,45887,45887,45887,45887,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[223] = {
	 -- 等级
	level =  223,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  21582,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {699310,3497,46621,46621,46621,46621,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[224] = {
	 -- 等级
	level =  224,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  21673,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {710930,3555,47395,47395,47395,47395,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[225] = {
	 -- 等级
	level =  225,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  21757,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {733440,3667,48896,48896,48896,48896,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[226] = {
	 -- 等级
	level =  226,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  21769,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {745170,3726,49678,49678,49678,49678,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[227] = {
	 -- 等级
	level =  227,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  21775,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {756710,3784,50447,50447,50447,50447,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[228] = {
	 -- 等级
	level =  228,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  21796,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {768070,3840,51205,51205,51205,51205,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[229] = {
	 -- 等级
	level =  229,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  21811,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {779240,3896,51949,51949,51949,51949,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[230] = {
	 -- 等级
	level =  230,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  21819,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {803200,4016,53547,53547,53547,53547,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[231] = {
	 -- 等级
	level =  231,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  22875,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {798280,3991,53219,53219,53219,53219,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[232] = {
	 -- 等级
	level =  232,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  22958,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {813000,4065,54200,54200,54200,54200,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[233] = {
	 -- 等级
	level =  233,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  23032,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {827990,4140,55199,55199,55199,55199,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[234] = {
	 -- 等级
	level =  234,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  23097,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {842400,4212,56160,56160,56160,56160,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[235] = {
	 -- 等级
	level =  235,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  23153,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {867630,4338,57842,57842,57842,57842,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[236] = {
	 -- 等级
	level =  236,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  23155,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {882040,4410,58803,58803,58803,58803,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[237] = {
	 -- 等级
	level =  237,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  23171,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {896150,4481,59743,59743,59743,59743,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[238] = {
	 -- 等级
	level =  238,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  23179,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {912930,4565,60862,60862,60862,60862,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[239] = {
	 -- 等级
	level =  239,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  23201,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {929500,4648,61967,61967,61967,61967,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[240] = {
	 -- 等级
	level =  240,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  23236,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {958000,4790,63867,63867,63867,63867,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[241] = {
	 -- 等级
	level =  241,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  24116,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {945600,4728,63040,63040,63040,63040,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[242] = {
	 -- 等级
	level =  242,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  24162,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {963670,4818,64245,64245,64245,64245,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[243] = {
	 -- 等级
	level =  243,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  24198,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {981940,4910,65463,65463,65463,65463,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[244] = {
	 -- 等级
	level =  244,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  24223,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1000210,5001,66681,66681,66681,66681,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[245] = {
	 -- 等级
	level =  245,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  24237,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1024480,5122,68299,68299,68299,68299,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[246] = {
	 -- 等级
	level =  246,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  24241,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1044750,5224,69650,69650,69650,69650,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[247] = {
	 -- 等级
	level =  247,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  24257,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1065020,5325,71001,71001,71001,71001,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[248] = {
	 -- 等级
	level =  248,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  24262,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1085290,5426,72353,72353,72353,72353,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[249] = {
	 -- 等级
	level =  249,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  24278,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1105560,5528,73704,73704,73704,73704,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[250] = {
	 -- 等级
	level =  250,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  24306,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1132800,5664,75520,75520,75520,75520,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[251] = {
	 -- 等级
	level =  251,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  25339,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1120560,5603,74704,74704,74704,74704,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[252] = {
	 -- 等级
	level =  252,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  25743,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1145260,5726,76351,76351,76351,76351,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[253] = {
	 -- 等级
	level =  253,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  26148,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1169960,5850,77997,77997,77997,77997,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[254] = {
	 -- 等级
	level =  254,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  26552,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1194660,5973,79644,79644,79644,79644,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[255] = {
	 -- 等级
	level =  255,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  26956,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1227360,6137,81824,81824,81824,81824,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[256] = {
	 -- 等级
	level =  256,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  27226,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1252060,6260,83471,83471,83471,83471,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[257] = {
	 -- 等级
	level =  257,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  27361,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1276760,6384,85117,85117,85117,85117,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[258] = {
	 -- 等级
	level =  258,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  27765,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1301460,6507,86764,86764,86764,86764,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[259] = {
	 -- 等级
	level =  259,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  28169,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1326160,6631,88411,88411,88411,88411,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[260] = {
	 -- 等级
	level =  260,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  28574,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1358800,6794,90587,90587,90587,90587,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[261] = {
	 -- 等级
	level =  261,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  30407,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1346160,6731,89744,89744,89744,89744,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[262] = {
	 -- 等级
	level =  262,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  30892,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1375120,6876,91675,91675,91675,91675,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[263] = {
	 -- 等级
	level =  263,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  31377,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1404080,7020,93605,93605,93605,93605,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[264] = {
	 -- 等级
	level =  264,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  31862,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1433040,7165,95536,95536,95536,95536,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[265] = {
	 -- 等级
	level =  265,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  32347,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1470000,7350,98000,98000,98000,98000,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[266] = {
	 -- 等级
	level =  266,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  32671,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1502960,7515,100197,100197,100197,100197,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[267] = {
	 -- 等级
	level =  267,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  32833,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1535920,7680,102395,102395,102395,102395,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[268] = {
	 -- 等级
	level =  268,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  33318,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1568880,7844,104592,104592,104592,104592,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[269] = {
	 -- 等级
	level =  269,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  33803,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1601840,8009,106789,106789,106789,106789,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[270] = {
	 -- 等级
	level =  270,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  34288,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1651800,8259,110120,110120,110120,110120,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[271] = {
	 -- 等级
	level =  271,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  36488,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1636840,8184,109123,109123,109123,109123,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[272] = {
	 -- 等级
	level =  272,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  37070,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1718510,8593,114567,114567,114567,114567,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[273] = {
	 -- 等级
	level =  273,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  37652,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1800180,9001,120012,120012,120012,120012,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[274] = {
	 -- 等级
	level =  274,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  38235,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1881850,9409,125457,125457,125457,125457,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[275] = {
	 -- 等级
	level =  275,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  38817,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1983520,9918,132235,132235,132235,132235,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[276] = {
	 -- 等级
	level =  276,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  39205,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {2065190,10326,137679,137679,137679,137679,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[277] = {
	 -- 等级
	level =  277,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  39399,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {2146860,10734,143124,143124,143124,143124,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[278] = {
	 -- 等级
	level =  278,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  39981,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {2228530,11143,148569,148569,148569,148569,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[279] = {
	 -- 等级
	level =  279,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  40564,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {2310200,11551,154013,154013,154013,154013,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[280] = {
	 -- 等级
	level =  280,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  41146,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {2411800,12059,160787,160787,160787,160787,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[281] = {
	 -- 等级
	level =  281,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  43785,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {2350200,11751,156680,156680,156680,156680,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[282] = {
	 -- 等级
	level =  282,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  44484,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {2459830,12299,163989,163989,163989,163989,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[283] = {
	 -- 等级
	level =  283,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  45183,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {2569460,12847,171297,171297,171297,171297,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[284] = {
	 -- 等级
	level =  284,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  45882,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {2679090,13395,178606,178606,178606,178606,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[285] = {
	 -- 等级
	level =  285,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  46580,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {2803720,14019,186915,186915,186915,186915,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[286] = {
	 -- 等级
	level =  286,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  47046,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {2913350,14567,194223,194223,194223,194223,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[287] = {
	 -- 等级
	level =  287,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  47279,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {3022980,15115,201532,201532,201532,201532,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[288] = {
	 -- 等级
	level =  288,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  47978,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {3132610,15663,208841,208841,208841,208841,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[289] = {
	 -- 等级
	level =  289,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  48676,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {3242240,16211,216149,216149,216149,216149,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[290] = {
	 -- 等级
	level =  290,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  49375,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {3371800,16859,224787,224787,224787,224787,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[291] = {
	 -- 等级
	level =  291,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  52543,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {3287240,16436,219149,219149,219149,219149,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[292] = {
	 -- 等级
	level =  292,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  53381,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {3443860,17219,229591,229591,229591,229591,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[293] = {
	 -- 等级
	level =  293,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  54219,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {3600480,18002,240032,240032,240032,240032,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[294] = {
	 -- 等级
	level =  294,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  55058,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {3757100,18786,250473,250473,250473,250473,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[295] = {
	 -- 等级
	level =  295,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  55896,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {3928720,19644,261915,261915,261915,261915,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[296] = {
	 -- 等级
	level =  296,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  56455,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {4085340,20427,272356,272356,272356,272356,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[297] = {
	 -- 等级
	level =  297,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  56735,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {4241960,21210,282797,282797,282797,282797,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[298] = {
	 -- 等级
	level =  298,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  57573,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {4398580,21993,293239,293239,293239,293239,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[299] = {
	 -- 等级
	level =  299,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  58412,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {4555200,22776,303680,303680,303680,303680,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[300] = {
	 -- 等级
	level =  300,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  59250,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {4731800,23659,315453,315453,315453,315453,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[301] = {
	 -- 等级
	level =  301,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  63051,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {4600200,23001,306680,306680,306680,306680,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[302] = {
	 -- 等级
	level =  302,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  64057,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {4750940,23755,316729,316729,316729,316729,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[303] = {
	 -- 等级
	level =  303,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  65063,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {4901680,24508,326779,326779,326779,326779,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[304] = {
	 -- 等级
	level =  304,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  66069,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {5052420,25262,336828,336828,336828,336828,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[305] = {
	 -- 等级
	level =  305,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  67076,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {5218160,26091,347877,347877,347877,347877,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[306] = {
	 -- 等级
	level =  306,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  67746,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {5368900,26845,357927,357927,357927,357927,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[307] = {
	 -- 等级
	level =  307,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  68082,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {5519640,27598,367976,367976,367976,367976,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[308] = {
	 -- 等级
	level =  308,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  69088,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {5670380,28352,378025,378025,378025,378025,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[309] = {
	 -- 等级
	level =  309,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  70094,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {5821120,29106,388075,388075,388075,388075,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[310] = {
	 -- 等级
	level =  310,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  71100,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {5991800,29959,399453,399453,399453,399453,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[311] = {
	 -- 等级
	level =  311,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  75661,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {5866120,29331,391075,391075,391075,391075,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[312] = {
	 -- 等级
	level =  312,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  76869,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {6127310,30637,408487,408487,408487,408487,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[313] = {
	 -- 等级
	level =  313,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  78076,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {6388500,31943,425900,425900,425900,425900,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[314] = {
	 -- 等级
	level =  314,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  79283,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {6649690,33248,443313,443313,443313,443313,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[315] = {
	 -- 等级
	level =  315,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  80491,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {6925880,34629,461725,461725,461725,461725,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[316] = {
	 -- 等级
	level =  316,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  81296,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {7187070,35935,479138,479138,479138,479138,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[317] = {
	 -- 等级
	level =  317,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  81698,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {7448260,37241,496551,496551,496551,496551,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[318] = {
	 -- 等级
	level =  318,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  82905,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {7709450,38547,513963,513963,513963,513963,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[319] = {
	 -- 等级
	level =  319,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  84113,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {7970640,39853,531376,531376,531376,531376,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[320] = {
	 -- 等级
	level =  320,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  85320,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {8251800,41259,550120,550120,550120,550120,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[321] = {
	 -- 等级
	level =  321,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  90793,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {8015640,40078,534376,534376,534376,534376,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[322] = {
	 -- 等级
	level =  322,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  92242,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {8400220,42001,560015,560015,560015,560015,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[323] = {
	 -- 等级
	level =  323,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  93691,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {8784800,43924,585653,585653,585653,585653,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[324] = {
	 -- 等级
	level =  324,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  95140,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {9169380,45847,611292,611292,611292,611292,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[325] = {
	 -- 等级
	level =  325,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  96589,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {9568960,47845,637931,637931,637931,637931,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[326] = {
	 -- 等级
	level =  326,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  97555,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {9953540,49768,663569,663569,663569,663569,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[327] = {
	 -- 等级
	level =  327,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  98038,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {10338120,51691,689208,689208,689208,689208,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[328] = {
	 -- 等级
	level =  328,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  99486,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {10722700,53614,714847,714847,714847,714847,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[329] = {
	 -- 等级
	level =  329,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  100935,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {11107280,55536,740485,740485,740485,740485,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[330] = {
	 -- 等级
	level =  330,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  102384,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {11511800,57559,767453,767453,767453,767453,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[331] = {
	 -- 等级
	level =  331,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  108952,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {11152280,55761,743485,743485,743485,743485,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[332] = {
	 -- 等级
	level =  332,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  110691,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {11614450,58072,774297,774297,774297,774297,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[333] = {
	 -- 等级
	level =  333,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  112429,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {12076620,60383,805108,805108,805108,805108,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[334] = {
	 -- 等级
	level =  334,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  114168,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {12538790,62694,835919,835919,835919,835919,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[335] = {
	 -- 等级
	level =  335,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  115907,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {13200960,66005,880064,880064,880064,880064,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[336] = {
	 -- 等级
	level =  336,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  117066,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {13663130,68316,910875,910875,910875,910875,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[337] = {
	 -- 等级
	level =  337,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  117645,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {14125300,70627,941687,941687,941687,941687,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[338] = {
	 -- 等级
	level =  338,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  119384,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {14587470,72937,972498,972498,972498,972498,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[339] = {
	 -- 等级
	level =  339,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  121122,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {15049640,75248,1003309,1003309,1003309,1003309,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[340] = {
	 -- 等级
	level =  340,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  122861,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {15711800,78559,1047453,1047453,1047453,1047453,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[341] = {
	 -- 等级
	level =  341,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  130743,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {15149640,75748,1009976,1009976,1009976,1009976,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[342] = {
	 -- 等级
	level =  342,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  132829,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {15667660,78338,1044511,1044511,1044511,1044511,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[343] = {
	 -- 等级
	level =  343,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  134915,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {16185680,80928,1079045,1079045,1079045,1079045,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[344] = {
	 -- 等级
	level =  344,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  137001,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {16703700,83519,1113580,1113580,1113580,1113580,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[345] = {
	 -- 等级
	level =  345,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  139088,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {17421720,87109,1161448,1161448,1161448,1161448,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[346] = {
	 -- 等级
	level =  346,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  140479,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {17939740,89699,1195983,1195983,1195983,1195983,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[347] = {
	 -- 等级
	level =  347,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  141174,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {18457760,92289,1230517,1230517,1230517,1230517,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[348] = {
	 -- 等级
	level =  348,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  143260,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {18975780,94879,1265052,1265052,1265052,1265052,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[349] = {
	 -- 等级
	level =  349,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  145347,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {19493800,97469,1299587,1299587,1299587,1299587,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[350] = {
	 -- 等级
	level =  350,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  147433,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {20211800,101059,1347453,1347453,1347453,1347453,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[351] = {
	 -- 等级
	level =  351,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  156891,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {19596280,97981,1306419,1306419,1306419,1306419,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[352] = {
	 -- 等级
	level =  352,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  159395,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {20342450,101712,1356163,1356163,1356163,1356163,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[353] = {
	 -- 等级
	level =  353,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  161898,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {21088620,105443,1405908,1405908,1405908,1405908,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[354] = {
	 -- 等级
	level =  354,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  164402,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {21834790,109174,1455653,1455653,1455653,1455653,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[355] = {
	 -- 等级
	level =  355,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  166905,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {22780960,113905,1518731,1518731,1518731,1518731,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[356] = {
	 -- 等级
	level =  356,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  168574,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {23527130,117636,1568475,1568475,1568475,1568475,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[357] = {
	 -- 等级
	level =  357,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  169409,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {24273300,121367,1618220,1618220,1618220,1618220,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[358] = {
	 -- 等级
	level =  358,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  171913,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {25019470,125097,1667965,1667965,1667965,1667965,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[359] = {
	 -- 等级
	level =  359,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  174416,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {25765640,128828,1717709,1717709,1717709,1717709,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[360] = {
	 -- 等级
	level =  360,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  176920,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {26811800,134059,1787453,1787453,1787453,1787453,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[361] = {
	 -- 等级
	level =  361,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  188269,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {25965640,129828,1731043,1731043,1731043,1731043,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[362] = {
	 -- 等级
	level =  362,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  191274,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {26904110,134521,1793607,1793607,1793607,1793607,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[363] = {
	 -- 等级
	level =  363,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  194278,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {27842580,139213,1856172,1856172,1856172,1856172,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[364] = {
	 -- 等级
	level =  364,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  197282,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {28781050,143905,1918737,1918737,1918737,1918737,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[365] = {
	 -- 等级
	level =  365,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  200286,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {30019520,150098,2001301,2001301,2001301,2001301,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[366] = {
	 -- 等级
	level =  366,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  202289,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {30957990,154790,2063866,2063866,2063866,2063866,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[367] = {
	 -- 等级
	level =  367,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  203291,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {31896460,159482,2126431,2126431,2126431,2126431,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[368] = {
	 -- 等级
	level =  368,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  206295,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {32834930,164175,2188995,2188995,2188995,2188995,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[369] = {
	 -- 等级
	level =  369,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  209299,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {33773400,168867,2251560,2251560,2251560,2251560,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[370] = {
	 -- 等级
	level =  370,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  212304,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {35011800,175059,2334120,2334120,2334120,2334120,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[371] = {
	 -- 等级
	level =  371,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  225923,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {33973400,169867,2264893,2264893,2264893,2264893,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[372] = {
	 -- 等级
	level =  372,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  229528,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {34933230,174666,2328882,2328882,2328882,2328882,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[373] = {
	 -- 等级
	level =  373,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  233133,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {35893060,179465,2392871,2392871,2392871,2392871,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[374] = {
	 -- 等级
	level =  374,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  236738,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {36852890,184264,2456859,2456859,2456859,2456859,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[375] = {
	 -- 等级
	level =  375,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  240344,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {38112720,190564,2540848,2540848,2540848,2540848,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[376] = {
	 -- 等级
	level =  376,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  242747,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {39072550,195363,2604837,2604837,2604837,2604837,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[377] = {
	 -- 等级
	level =  377,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  243949,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {40032380,200162,2668825,2668825,2668825,2668825,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[378] = {
	 -- 等级
	level =  378,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  247554,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {40992210,204961,2732814,2732814,2732814,2732814,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[379] = {
	 -- 等级
	level =  379,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  251159,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {41952040,209760,2796803,2796803,2796803,2796803,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[380] = {
	 -- 等级
	level =  380,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  254764,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {43211800,216059,2880787,2880787,2880787,2880787,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[381] = {
	 -- 等级
	level =  381,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  271108,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {42352040,211760,2823469,2823469,2823469,2823469,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[382] = {
	 -- 等级
	level =  382,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  275434,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {43480910,217405,2898727,2898727,2898727,2898727,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[383] = {
	 -- 等级
	level =  383,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  279760,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {44609780,223049,2973985,2973985,2973985,2973985,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[384] = {
	 -- 等级
	level =  384,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  284086,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {45738650,228693,3049243,3049243,3049243,3049243,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[385] = {
	 -- 等级
	level =  385,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  288412,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {47167520,235838,3144501,3144501,3144501,3144501,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[386] = {
	 -- 等级
	level =  386,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  291296,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {48296390,241482,3219759,3219759,3219759,3219759,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[387] = {
	 -- 等级
	level =  387,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  292739,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {49425260,247126,3295017,3295017,3295017,3295017,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[388] = {
	 -- 等级
	level =  388,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  297065,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {50554130,252771,3370275,3370275,3370275,3370275,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[389] = {
	 -- 等级
	level =  389,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  301391,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {51683000,258415,3445533,3445533,3445533,3445533,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[390] = {
	 -- 等级
	level =  390,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  305717,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {53111800,265559,3540787,3540787,3540787,3540787,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[391] = {
	 -- 等级
	level =  391,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  305742,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {52083000,260415,3472200,3472200,3472200,3472200,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[392] = {
	 -- 等级
	level =  392,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  305767,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {53452870,267264,3563525,3563525,3563525,3563525,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[393] = {
	 -- 等级
	level =  393,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  305792,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {54822740,274114,3654849,3654849,3654849,3654849,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[394] = {
	 -- 等级
	level =  394,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  305817,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {56192610,280963,3746174,3746174,3746174,3746174,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[395] = {
	 -- 等级
	level =  395,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  305842,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {57862480,289312,3857499,3857499,3857499,3857499,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[396] = {
	 -- 等级
	level =  396,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  305867,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {59232350,296162,3948823,3948823,3948823,3948823,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[397] = {
	 -- 等级
	level =  397,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  305892,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {60602220,303011,4040148,4040148,4040148,4040148,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[398] = {
	 -- 等级
	level =  398,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  305917,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {61972090,309860,4131473,4131473,4131473,4131473,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[399] = {
	 -- 等级
	level =  399,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  305942,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {63341960,316710,4222797,4222797,4222797,4222797,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[400] = {
	 -- 等级
	level =  400,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  305967,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {65011800,325059,4334120,4334120,4334120,4334120,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[401] = {
	 -- 等级
	level =  401,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  305992,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {63530160,317651,4235344,4235344,4235344,4235344,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[402] = {
	 -- 等级
	level =  402,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  306017,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {64915700,324579,4327713,4327713,4327713,4327713,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[403] = {
	 -- 等级
	level =  403,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  306042,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {66301240,331506,4420083,4420083,4420083,4420083,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[404] = {
	 -- 等级
	level =  404,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  306067,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {67686780,338434,4512452,4512452,4512452,4512452,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[405] = {
	 -- 等级
	level =  405,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  306092,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {69072320,345362,4604821,4604821,4604821,4604821,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[406] = {
	 -- 等级
	level =  406,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  306117,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {70457860,352289,4697191,4697191,4697191,4697191,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[407] = {
	 -- 等级
	level =  407,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  306142,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {71843400,359217,4789560,4789560,4789560,4789560,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[408] = {
	 -- 等级
	level =  408,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  306167,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {73228940,366145,4881929,4881929,4881929,4881929,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[409] = {
	 -- 等级
	level =  409,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  306192,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {74614480,373072,4974299,4974299,4974299,4974299,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[410] = {
	 -- 等级
	level =  410,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  306217,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {76000000,380000,5066667,5066667,5066667,5066667,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[411] = {
	 -- 等级
	level =  411,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  306242,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {74614480,373072,4974299,4974299,4974299,4974299,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[412] = {
	 -- 等级
	level =  412,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  306267,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {76212880,381064,5080859,5080859,5080859,5080859,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[413] = {
	 -- 等级
	level =  413,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  306292,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {77811280,389056,5187419,5187419,5187419,5187419,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[414] = {
	 -- 等级
	level =  414,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  306317,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {79409680,397048,5293979,5293979,5293979,5293979,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[415] = {
	 -- 等级
	level =  415,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  306342,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {81008080,405040,5400539,5400539,5400539,5400539,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[416] = {
	 -- 等级
	level =  416,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  306367,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {82606480,413032,5507099,5507099,5507099,5507099,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[417] = {
	 -- 等级
	level =  417,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  306392,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {84204880,421024,5613659,5613659,5613659,5613659,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[418] = {
	 -- 等级
	level =  418,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  306417,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {85803280,429016,5720219,5720219,5720219,5720219,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[419] = {
	 -- 等级
	level =  419,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  306442,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {87401680,437008,5826779,5826779,5826779,5826779,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[420] = {
	 -- 等级
	level =  420,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  306467,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {89000000,445000,5933333,5933333,5933333,5933333,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[421] = {
	 -- 等级
	level =  421,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  306492,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {87401680,437008,5826779,5826779,5826779,5826779,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[422] = {
	 -- 等级
	level =  422,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  306517,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {89023720,445119,5934915,5934915,5934915,5934915,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[423] = {
	 -- 等级
	level =  423,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  306542,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {90645760,453229,6043051,6043051,6043051,6043051,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[424] = {
	 -- 等级
	level =  424,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  306567,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {92267800,461339,6151187,6151187,6151187,6151187,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[425] = {
	 -- 等级
	level =  425,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  306592,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {93889840,469449,6259323,6259323,6259323,6259323,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[426] = {
	 -- 等级
	level =  426,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  306617,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {95511880,477559,6367459,6367459,6367459,6367459,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[427] = {
	 -- 等级
	level =  427,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  306642,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {97133920,485670,6475595,6475595,6475595,6475595,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[428] = {
	 -- 等级
	level =  428,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  306667,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {98755960,493780,6583731,6583731,6583731,6583731,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[429] = {
	 -- 等级
	level =  429,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  306692,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {100378000,501890,6691867,6691867,6691867,6691867,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[430] = {
	 -- 等级
	level =  430,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  306717,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {102000000,510000,6800000,6800000,6800000,6800000,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[431] = {
	 -- 等级
	level =  431,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  306742,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {100378000,501890,6691867,6691867,6691867,6691867,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[432] = {
	 -- 等级
	level =  432,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  306767,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {102336000,511680,6822400,6822400,6822400,6822400,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[433] = {
	 -- 等级
	level =  433,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  306792,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {104294000,521470,6952933,6952933,6952933,6952933,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[434] = {
	 -- 等级
	level =  434,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  306817,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {106252000,531260,7083467,7083467,7083467,7083467,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[435] = {
	 -- 等级
	level =  435,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  306842,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {108210000,541050,7214000,7214000,7214000,7214000,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[436] = {
	 -- 等级
	level =  436,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  306867,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {110168000,550840,7344533,7344533,7344533,7344533,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[437] = {
	 -- 等级
	level =  437,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  306892,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {112126000,560630,7475067,7475067,7475067,7475067,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[438] = {
	 -- 等级
	level =  438,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  306917,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {114084000,570420,7605600,7605600,7605600,7605600,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[439] = {
	 -- 等级
	level =  439,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  306942,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {116042000,580210,7736133,7736133,7736133,7736133,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[440] = {
	 -- 等级
	level =  440,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  306967,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {118000000,590000,7866667,7866667,7866667,7866667,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[441] = {
	 -- 等级
	level =  441,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  306992,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {116042000,580210,7736133,7736133,7736133,7736133,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[442] = {
	 -- 等级
	level =  442,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  307017,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {117926230,589631,7861749,7861749,7861749,7861749,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[443] = {
	 -- 等级
	level =  443,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  307042,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {119810460,599052,7987364,7987364,7987364,7987364,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[444] = {
	 -- 等级
	level =  444,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  307067,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {121694690,608473,8112979,8112979,8112979,8112979,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[445] = {
	 -- 等级
	level =  445,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  307092,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {123578920,617895,8238595,8238595,8238595,8238595,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[446] = {
	 -- 等级
	level =  446,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  307117,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {125463150,627316,8364210,8364210,8364210,8364210,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[447] = {
	 -- 等级
	level =  447,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  307142,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {127347380,636737,8489825,8489825,8489825,8489825,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[448] = {
	 -- 等级
	level =  448,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  307167,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {129231610,646158,8615441,8615441,8615441,8615441,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[449] = {
	 -- 等级
	level =  449,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  307192,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {131115840,655579,8741056,8741056,8741056,8741056,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[450] = {
	 -- 等级
	level =  450,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  307217,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {133000000,665000,8866667,8866667,8866667,8866667,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[451] = {
	 -- 等级
	level =  451,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  325329,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {131115840,655579,8741056,8741056,8741056,8741056,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[452] = {
	 -- 等级
	level =  452,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  330521,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {133214080,666070,8880939,8880939,8880939,8880939,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[453] = {
	 -- 等级
	level =  453,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  335712,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {135312320,676562,9020821,9020821,9020821,9020821,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[454] = {
	 -- 等级
	level =  454,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  340903,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {137410560,687053,9160704,9160704,9160704,9160704,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[455] = {
	 -- 等级
	level =  455,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  346095,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {139508800,697544,9300587,9300587,9300587,9300587,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[456] = {
	 -- 等级
	level =  456,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  349556,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {141607040,708035,9440469,9440469,9440469,9440469,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[457] = {
	 -- 等级
	level =  457,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  351286,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {143705280,718526,9580352,9580352,9580352,9580352,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[458] = {
	 -- 等级
	level =  458,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  356478,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {145803520,729018,9720235,9720235,9720235,9720235,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[459] = {
	 -- 等级
	level =  459,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  361669,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {147901760,739509,9860117,9860117,9860117,9860117,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[460] = {
	 -- 等级
	level =  460,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  366860,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {150000000,750000,10000000,10000000,10000000,10000000,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[461] = {
	 -- 等级
	level =  461,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  366885,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {147901760,739509,9860117,9860117,9860117,9860117,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[462] = {
	 -- 等级
	level =  462,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  366910,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {150246010,751230,10016401,10016401,10016401,10016401,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[463] = {
	 -- 等级
	level =  463,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  366935,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {152590260,762951,10172684,10172684,10172684,10172684,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[464] = {
	 -- 等级
	level =  464,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  366960,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {154934510,774673,10328967,10328967,10328967,10328967,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[465] = {
	 -- 等级
	level =  465,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  366985,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {157278760,786394,10485251,10485251,10485251,10485251,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[466] = {
	 -- 等级
	level =  466,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  367010,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {159623010,798115,10641534,10641534,10641534,10641534,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[467] = {
	 -- 等级
	level =  467,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  367035,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {161967260,809836,10797817,10797817,10797817,10797817,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[468] = {
	 -- 等级
	level =  468,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  367060,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {164311510,821558,10954101,10954101,10954101,10954101,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[469] = {
	 -- 等级
	level =  469,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  367085,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {166655760,833279,11110384,11110384,11110384,11110384,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[470] = {
	 -- 等级
	level =  470,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  367110,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {169000000,845000,11266667,11266667,11266667,11266667,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[471] = {
	 -- 等级
	level =  471,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  367135,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {166655760,833279,11110384,11110384,11110384,11110384,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[472] = {
	 -- 等级
	level =  472,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  367160,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {169249570,846248,11283305,11283305,11283305,11283305,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[473] = {
	 -- 等级
	level =  473,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  367185,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {171843380,859217,11456225,11456225,11456225,11456225,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[474] = {
	 -- 等级
	level =  474,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  367210,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {174437190,872186,11629146,11629146,11629146,11629146,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[475] = {
	 -- 等级
	level =  475,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  367235,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {177031000,885155,11802067,11802067,11802067,11802067,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[476] = {
	 -- 等级
	level =  476,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  367260,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {179624810,898124,11974987,11974987,11974987,11974987,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[477] = {
	 -- 等级
	level =  477,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  367285,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {182218620,911093,12147908,12147908,12147908,12147908,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[478] = {
	 -- 等级
	level =  478,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  367310,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {184812430,924062,12320829,12320829,12320829,12320829,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[479] = {
	 -- 等级
	level =  479,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  367335,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {187406240,937031,12493749,12493749,12493749,12493749,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[480] = {
	 -- 等级
	level =  480,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  367360,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {190000000,950000,12666667,12666667,12666667,12666667,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[481] = {
	 -- 等级
	level =  481,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  367385,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {187406240,937031,12493749,12493749,12493749,12493749,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[482] = {
	 -- 等级
	level =  482,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  367410,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {190472220,952361,12698148,12698148,12698148,12698148,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[483] = {
	 -- 等级
	level =  483,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  367435,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {193538200,967691,12902547,12902547,12902547,12902547,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[484] = {
	 -- 等级
	level =  484,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  367460,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {196604180,983021,13106945,13106945,13106945,13106945,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[485] = {
	 -- 等级
	level =  485,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  367485,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {199670160,998351,13311344,13311344,13311344,13311344,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[486] = {
	 -- 等级
	level =  486,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  367510,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {202736140,1013681,13515743,13515743,13515743,13515743,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[487] = {
	 -- 等级
	level =  487,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  367535,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {205802120,1029011,13720141,13720141,13720141,13720141,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[488] = {
	 -- 等级
	level =  488,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  367560,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {208868100,1044341,13924540,13924540,13924540,13924540,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[489] = {
	 -- 等级
	level =  489,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  367585,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {211934080,1059670,14128939,14128939,14128939,14128939,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[490] = {
	 -- 等级
	level =  490,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  367610,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {215000000,1075000,14333333,14333333,14333333,14333333,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[491] = {
	 -- 等级
	level =  491,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  367635,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {211934080,1059670,14128939,14128939,14128939,14128939,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[492] = {
	 -- 等级
	level =  492,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  367660,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {215274740,1076374,14351649,14351649,14351649,14351649,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[493] = {
	 -- 等级
	level =  493,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  367685,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {218615400,1093077,14574360,14574360,14574360,14574360,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[494] = {
	 -- 等级
	level =  494,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  367710,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {221956060,1109780,14797071,14797071,14797071,14797071,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[495] = {
	 -- 等级
	level =  495,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  367735,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {225296720,1126484,15019781,15019781,15019781,15019781,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[496] = {
	 -- 等级
	level =  496,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  367760,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {228637380,1143187,15242492,15242492,15242492,15242492,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[497] = {
	 -- 等级
	level =  497,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  367785,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {231978040,1159890,15465203,15465203,15465203,15465203,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[498] = {
	 -- 等级
	level =  498,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  367810,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {235318700,1176594,15687913,15687913,15687913,15687913,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[499] = {
	 -- 等级
	level =  499,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  367835,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {238659360,1193297,15910624,15910624,15910624,15910624,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[500] = {
	 -- 等级
	level =  500,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  367860,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {242000000,1210000,16133333,16133333,16133333,16133333,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[501] = {
	 -- 等级
	level =  501,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  367885,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {238659360,1193297,15910624,15910624,15910624,15910624,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[502] = {
	 -- 等级
	level =  502,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  367910,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {242141660,1210708,16142777,16142777,16142777,16142777,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[503] = {
	 -- 等级
	level =  503,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  367935,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {245623960,1228120,16374931,16374931,16374931,16374931,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[504] = {
	 -- 等级
	level =  504,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  367960,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {249106260,1245531,16607084,16607084,16607084,16607084,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[505] = {
	 -- 等级
	level =  505,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  367985,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {252588560,1262943,16839237,16839237,16839237,16839237,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[506] = {
	 -- 等级
	level =  506,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  368010,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {256070860,1280354,17071391,17071391,17071391,17071391,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[507] = {
	 -- 等级
	level =  507,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  368035,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {259553160,1297766,17303544,17303544,17303544,17303544,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[508] = {
	 -- 等级
	level =  508,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  368060,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {263035460,1315177,17535697,17535697,17535697,17535697,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[509] = {
	 -- 等级
	level =  509,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  368085,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {266517760,1332589,17767851,17767851,17767851,17767851,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[510] = {
	 -- 等级
	level =  510,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  368110,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {270000000,1350000,18000000,18000000,18000000,18000000,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[511] = {
	 -- 等级
	level =  511,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  368135,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {266517760,1332589,17767851,17767851,17767851,17767851,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[512] = {
	 -- 等级
	level =  512,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  368160,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {270238010,1351190,18015867,18015867,18015867,18015867,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[513] = {
	 -- 等级
	level =  513,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  368185,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {273958260,1369791,18263884,18263884,18263884,18263884,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[514] = {
	 -- 等级
	level =  514,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  368210,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {277678510,1388393,18511901,18511901,18511901,18511901,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[515] = {
	 -- 等级
	level =  515,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  368235,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {281398760,1406994,18759917,18759917,18759917,18759917,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[516] = {
	 -- 等级
	level =  516,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  368260,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {285119010,1425595,19007934,19007934,19007934,19007934,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[517] = {
	 -- 等级
	level =  517,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  368285,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {288839260,1444196,19255951,19255951,19255951,19255951,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[518] = {
	 -- 等级
	level =  518,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  368310,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {292559510,1462798,19503967,19503967,19503967,19503967,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[519] = {
	 -- 等级
	level =  519,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  368335,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {296279760,1481399,19751984,19751984,19751984,19751984,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[520] = {
	 -- 等级
	level =  520,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  368360,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {300000000,1500000,20000000,20000000,20000000,20000000,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[521] = {
	 -- 等级
	level =  521,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  368385,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {296279760,1481399,19751984,19751984,19751984,19751984,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[522] = {
	 -- 等级
	level =  522,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  368410,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {300582010,1502910,20038801,20038801,20038801,20038801,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[523] = {
	 -- 等级
	level =  523,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  368435,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {304884260,1524421,20325617,20325617,20325617,20325617,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[524] = {
	 -- 等级
	level =  524,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  368460,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {309186510,1545933,20612434,20612434,20612434,20612434,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[525] = {
	 -- 等级
	level =  525,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  368485,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {313488760,1567444,20899251,20899251,20899251,20899251,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[526] = {
	 -- 等级
	level =  526,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  368510,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {317791010,1588955,21186067,21186067,21186067,21186067,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[527] = {
	 -- 等级
	level =  527,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  368535,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {322093260,1610466,21472884,21472884,21472884,21472884,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[528] = {
	 -- 等级
	level =  528,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  368560,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {326395510,1631978,21759701,21759701,21759701,21759701,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[529] = {
	 -- 等级
	level =  529,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  368585,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {330697760,1653489,22046517,22046517,22046517,22046517,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[530] = {
	 -- 等级
	level =  530,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  368610,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {335000000,1675000,22333333,22333333,22333333,22333333,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[531] = {
	 -- 等级
	level =  531,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  368635,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {330697760,1653489,22046517,22046517,22046517,22046517,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[532] = {
	 -- 等级
	level =  532,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  368660,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {335064680,1675323,22337645,22337645,22337645,22337645,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[533] = {
	 -- 等级
	level =  533,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  368685,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {339431600,1697158,22628773,22628773,22628773,22628773,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[534] = {
	 -- 等级
	level =  534,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  368710,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {343798520,1718993,22919901,22919901,22919901,22919901,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[535] = {
	 -- 等级
	level =  535,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  368735,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {348165440,1740827,23211029,23211029,23211029,23211029,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[536] = {
	 -- 等级
	level =  536,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  368760,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {352532360,1762662,23502157,23502157,23502157,23502157,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[537] = {
	 -- 等级
	level =  537,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  368785,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {356899280,1784496,23793285,23793285,23793285,23793285,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[538] = {
	 -- 等级
	level =  538,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  368810,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {361266200,1806331,24084413,24084413,24084413,24084413,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[539] = {
	 -- 等级
	level =  539,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  368835,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {365633120,1828166,24375541,24375541,24375541,24375541,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[540] = {
	 -- 等级
	level =  540,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  368860,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {370000000,1850000,24666667,24666667,24666667,24666667,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[541] = {
	 -- 等级
	level =  541,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  368885,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {365633120,1828166,24375541,24375541,24375541,24375541,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[542] = {
	 -- 等级
	level =  542,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  368910,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {370007220,1850036,24667148,24667148,24667148,24667148,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[543] = {
	 -- 等级
	level =  543,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  368935,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {374381320,1871907,24958755,24958755,24958755,24958755,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[544] = {
	 -- 等级
	level =  544,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  368960,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {378755420,1893777,25250361,25250361,25250361,25250361,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[545] = {
	 -- 等级
	level =  545,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  368985,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {383129520,1915648,25541968,25541968,25541968,25541968,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[546] = {
	 -- 等级
	level =  546,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  369010,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {387503620,1937518,25833575,25833575,25833575,25833575,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[547] = {
	 -- 等级
	level =  547,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  369035,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {391877720,1959389,26125181,26125181,26125181,26125181,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[548] = {
	 -- 等级
	level =  548,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  369060,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {396251820,1981259,26416788,26416788,26416788,26416788,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[549] = {
	 -- 等级
	level =  549,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  369085,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {400625920,2003130,26708395,26708395,26708395,26708395,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[550] = {
	 -- 等级
	level =  550,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  369110,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {405000000,2025000,27000000,27000000,27000000,27000000,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[551] = {
	 -- 等级
	level =  551,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  390395,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {400625920,2003130,26708395,26708395,26708395,26708395,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[552] = {
	 -- 等级
	level =  552,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  396625,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {405000820,2025004,27000055,27000055,27000055,27000055,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[553] = {
	 -- 等级
	level =  553,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  402854,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {409375720,2046879,27291715,27291715,27291715,27291715,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[554] = {
	 -- 等级
	level =  554,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  409084,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {413750620,2068753,27583375,27583375,27583375,27583375,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[555] = {
	 -- 等级
	level =  555,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  415314,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {418125520,2090628,27875035,27875035,27875035,27875035,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[556] = {
	 -- 等级
	level =  556,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  419467,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {422500420,2112502,28166695,28166695,28166695,28166695,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[557] = {
	 -- 等级
	level =  557,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  421543,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {426875320,2134377,28458355,28458355,28458355,28458355,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[558] = {
	 -- 等级
	level =  558,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  427773,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {431250220,2156251,28750015,28750015,28750015,28750015,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[559] = {
	 -- 等级
	level =  559,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  434003,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {435625120,2178126,29041675,29041675,29041675,29041675,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[560] = {
	 -- 等级
	level =  560,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  440233,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {440000000,2200000,29333333,29333333,29333333,29333333,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[561] = {
	 -- 等级
	level =  561,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  440258,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {435625120,2178126,29041675,29041675,29041675,29041675,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[562] = {
	 -- 等级
	level =  562,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  440283,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {440555670,2202778,29370378,29370378,29370378,29370378,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[563] = {
	 -- 等级
	level =  563,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  440308,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {445486220,2227431,29699081,29699081,29699081,29699081,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[564] = {
	 -- 等级
	level =  564,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  440333,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {450416770,2252084,30027785,30027785,30027785,30027785,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[565] = {
	 -- 等级
	level =  565,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  440358,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {455347320,2276737,30356488,30356488,30356488,30356488,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[566] = {
	 -- 等级
	level =  566,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  440383,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {460277870,2301389,30685191,30685191,30685191,30685191,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[567] = {
	 -- 等级
	level =  567,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  440408,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {465208420,2326042,31013895,31013895,31013895,31013895,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[568] = {
	 -- 等级
	level =  568,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  440433,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {470138970,2350695,31342598,31342598,31342598,31342598,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[569] = {
	 -- 等级
	level =  569,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  440458,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {475069520,2375348,31671301,31671301,31671301,31671301,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[570] = {
	 -- 等级
	level =  570,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  440483,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {480000000,2400000,32000000,32000000,32000000,32000000,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[571] = {
	 -- 等级
	level =  571,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  440508,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {475069520,2375348,31671301,31671301,31671301,31671301,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[572] = {
	 -- 等级
	level =  572,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  440533,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {511172910,2555865,34078194,34078194,34078194,34078194,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[573] = {
	 -- 等级
	level =  573,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  440558,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {547276300,2736382,36485087,36485087,36485087,36485087,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[574] = {
	 -- 等级
	level =  574,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  440583,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {583379690,2916898,38891979,38891979,38891979,38891979,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[575] = {
	 -- 等级
	level =  575,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  440608,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {619483080,3097415,41298872,41298872,41298872,41298872,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[576] = {
	 -- 等级
	level =  576,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  440633,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {655586470,3277932,43705765,43705765,43705765,43705765,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[577] = {
	 -- 等级
	level =  577,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  440658,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {691689860,3458449,46112657,46112657,46112657,46112657,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[578] = {
	 -- 等级
	level =  578,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  440683,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {727793250,3638966,48519550,48519550,48519550,48519550,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[579] = {
	 -- 等级
	level =  579,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  440708,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {763896640,3819483,50926443,50926443,50926443,50926443,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[580] = {
	 -- 等级
	level =  580,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  440733,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {800000000,4000000,53333333,53333333,53333333,53333333,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[581] = {
	 -- 等级
	level =  581,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  440758,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {763896640,3819483,50926443,50926443,50926443,50926443,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[582] = {
	 -- 等级
	level =  582,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  440783,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {812352570,4061763,54156838,54156838,54156838,54156838,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[583] = {
	 -- 等级
	level =  583,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  440808,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {860808500,4304043,57387233,57387233,57387233,57387233,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[584] = {
	 -- 等级
	level =  584,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  440833,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {909264430,4546322,60617629,60617629,60617629,60617629,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[585] = {
	 -- 等级
	level =  585,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  440858,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {957720360,4788602,63848024,63848024,63848024,63848024,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[586] = {
	 -- 等级
	level =  586,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  440883,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1006176290,5030881,67078419,67078419,67078419,67078419,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[587] = {
	 -- 等级
	level =  587,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  440908,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1054632220,5273161,70308815,70308815,70308815,70308815,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[588] = {
	 -- 等级
	level =  588,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  440933,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1103088150,5515441,73539210,73539210,73539210,73539210,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[589] = {
	 -- 等级
	level =  589,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  440958,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1151544080,5757720,76769605,76769605,76769605,76769605,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[590] = {
	 -- 等级
	level =  590,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  440983,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1200000000,6000000,80000000,80000000,80000000,80000000,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[591] = {
	 -- 等级
	level =  591,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  441008,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1151544080,5757720,76769605,76769605,76769605,76769605,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[592] = {
	 -- 等级
	level =  592,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  441033,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1245816960,6229085,83054464,83054464,83054464,83054464,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[593] = {
	 -- 等级
	level =  593,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  441058,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1340089840,6700449,89339323,89339323,89339323,89339323,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[594] = {
	 -- 等级
	level =  594,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  441083,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1434362720,7171814,95624181,95624181,95624181,95624181,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[595] = {
	 -- 等级
	level =  595,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  441108,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1528635600,7643178,101909040,101909040,101909040,101909040,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[596] = {
	 -- 等级
	level =  596,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  441133,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1622908480,8114542,108193899,108193899,108193899,108193899,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[597] = {
	 -- 等级
	level =  597,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  441158,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1717181360,8585907,114478757,114478757,114478757,114478757,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[598] = {
	 -- 等级
	level =  598,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  441183,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1811454240,9057271,120763616,120763616,120763616,120763616,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[599] = {
	 -- 等级
	level =  599,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  441208,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {1905727120,9528636,127048475,127048475,127048475,127048475,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

gMonsterLevel[600] = {
	 -- 等级
	level =  600,
	 -- 小怪经验
	exp =  100,
	 -- boss经验
	expBoss =  100,
	 -- 怪物冒险经验
	advExp =  10,
	 -- 修正金币
	gold =  441233,
	 -- 重铸石掉落
	stoneRecast =  {{0,100}},
	 -- 强化石掉落
	stoneEnhance =  {{0,1000},{1,62}},
	 -- 1级符石掉落
	rune =  {{0,1000},{1,25}},
	 -- 终身卡强化石掉落
	stoneEnhanceCard =  {{0,1000},{1,86}},
	 -- 终身卡1级符石掉落
	runeCard =  {{0,1000},{1,35}},
	 -- 主要属性
	mainAttribute =  {2000000000,10000000,133333333,133333333,133333333,133333333,1.5},
	 -- 次要属性比例
	minorAttributeRate =  1.2
};

return gMonsterLevel
