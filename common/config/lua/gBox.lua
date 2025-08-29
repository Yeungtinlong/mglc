
-- gBox.xlsx 宝箱表
local gBox = {};

-- 数量
gBox.count = 200;

-- key数组
gBox.keys = {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99,100,101,102,103,104,105,106,107,108,109,110,111,112,113,114,115,116,117,118,119,120,121,122,123,124,125,126,127,128,129,130,131,132,133,134,135,136,137,138,139,140,141,142,143,144,145,146,147,148,149,150,151,152,153,154,155,156,157,158,159,160,161,162,163,164,165,166,167,168,169,170,171,172,173,174,175,176,177,178,179,180,181,182,183,184,185,186,187,188,189,190,191,192,193,194,195,196,197,198,199,200};




gBox[1] = {
	 -- 宝箱等级
	level =  1,
	 -- 名字
	name =  "1级宝箱",
	 -- 突破材料
	cost =  {{301,20},{401,10}},
	 -- 突破条件（通过章节）
	condition =  1,
	 -- 升级经验
	exp =  45,
	 -- 提供经验
	offerExp =  1,
	 -- 升级经验新
	expNew =  45,
	 -- 提供经验新
	offerExpNew =  1,
	 -- 开出装备等级
	equipmentLevel =  1,
	 -- 装备品质概率提高
	equipmentRate =  0,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  50,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,69225},{2,22730},{3,6429},{4,1396},{5,199},{6,20}}
};

gBox[2] = {
	 -- 宝箱等级
	level =  2,
	 -- 名字
	name =  "2级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  50,
	 -- 提供经验
	offerExp =  1,
	 -- 升级经验新
	expNew =  50,
	 -- 提供经验新
	offerExpNew =  1,
	 -- 开出装备等级
	equipmentLevel =  2,
	 -- 装备品质概率提高
	equipmentRate =  0,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  50,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,69225},{2,22730},{3,6429},{4,1396},{5,199},{6,20}}
};

gBox[3] = {
	 -- 宝箱等级
	level =  3,
	 -- 名字
	name =  "3级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  55,
	 -- 提供经验
	offerExp =  1,
	 -- 升级经验新
	expNew =  55,
	 -- 提供经验新
	offerExpNew =  1,
	 -- 开出装备等级
	equipmentLevel =  3,
	 -- 装备品质概率提高
	equipmentRate =  0,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  50,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,69225},{2,22730},{3,6429},{4,1396},{5,199},{6,20}}
};

gBox[4] = {
	 -- 宝箱等级
	level =  4,
	 -- 名字
	name =  "4级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  60,
	 -- 提供经验
	offerExp =  1,
	 -- 升级经验新
	expNew =  60,
	 -- 提供经验新
	offerExpNew =  1,
	 -- 开出装备等级
	equipmentLevel =  4,
	 -- 装备品质概率提高
	equipmentRate =  0,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  50,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,69225},{2,22730},{3,6429},{4,1396},{5,199},{6,20}}
};

gBox[5] = {
	 -- 宝箱等级
	level =  5,
	 -- 名字
	name =  "5级宝箱",
	 -- 突破材料
	cost =  {{301,50},{401,20}},
	 -- 突破条件（通过章节）
	condition =  2,
	 -- 升级经验
	exp =  65,
	 -- 提供经验
	offerExp =  1,
	 -- 升级经验新
	expNew =  65,
	 -- 提供经验新
	offerExpNew =  1,
	 -- 开出装备等级
	equipmentLevel =  5,
	 -- 装备品质概率提高
	equipmentRate =  0.1,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  100,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,66050},{2,24771},{3,7299},{4,1612},{5,243},{6,24}}
};

gBox[6] = {
	 -- 宝箱等级
	level =  6,
	 -- 名字
	name =  "6级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  70,
	 -- 提供经验
	offerExp =  1,
	 -- 升级经验新
	expNew =  70,
	 -- 提供经验新
	offerExpNew =  1,
	 -- 开出装备等级
	equipmentLevel =  6,
	 -- 装备品质概率提高
	equipmentRate =  0.1,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  100,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,66050},{2,24771},{3,7299},{4,1612},{5,243},{6,24}}
};

gBox[7] = {
	 -- 宝箱等级
	level =  7,
	 -- 名字
	name =  "7级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  75,
	 -- 提供经验
	offerExp =  1,
	 -- 升级经验新
	expNew =  75,
	 -- 提供经验新
	offerExpNew =  1,
	 -- 开出装备等级
	equipmentLevel =  7,
	 -- 装备品质概率提高
	equipmentRate =  0.1,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  100,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,66050},{2,24771},{3,7299},{4,1612},{5,243},{6,24}}
};

gBox[8] = {
	 -- 宝箱等级
	level =  8,
	 -- 名字
	name =  "8级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  80,
	 -- 提供经验
	offerExp =  1,
	 -- 升级经验新
	expNew =  80,
	 -- 提供经验新
	offerExpNew =  1,
	 -- 开出装备等级
	equipmentLevel =  8,
	 -- 装备品质概率提高
	equipmentRate =  0.1,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  100,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,66050},{2,24771},{3,7299},{4,1612},{5,243},{6,24}}
};

gBox[9] = {
	 -- 宝箱等级
	level =  9,
	 -- 名字
	name =  "9级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  85,
	 -- 提供经验
	offerExp =  1,
	 -- 升级经验新
	expNew =  85,
	 -- 提供经验新
	offerExpNew =  1,
	 -- 开出装备等级
	equipmentLevel =  9,
	 -- 装备品质概率提高
	equipmentRate =  0.1,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  100,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,66050},{2,24771},{3,7299},{4,1612},{5,243},{6,24}}
};

gBox[10] = {
	 -- 宝箱等级
	level =  10,
	 -- 名字
	name =  "10级宝箱",
	 -- 突破材料
	cost =  {{301,80},{401,30}},
	 -- 突破条件（通过章节）
	condition =  3,
	 -- 升级经验
	exp =  90,
	 -- 提供经验
	offerExp =  1,
	 -- 升级经验新
	expNew =  90,
	 -- 提供经验新
	offerExpNew =  1,
	 -- 开出装备等级
	equipmentLevel =  10,
	 -- 装备品质概率提高
	equipmentRate =  0.2,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  200,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,62875},{2,26811},{3,8170},{4,1828},{5,286},{6,29}}
};

gBox[11] = {
	 -- 宝箱等级
	level =  11,
	 -- 名字
	name =  "11级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  100,
	 -- 提供经验
	offerExp =  2,
	 -- 升级经验新
	expNew =  100,
	 -- 提供经验新
	offerExpNew =  2,
	 -- 开出装备等级
	equipmentLevel =  11,
	 -- 装备品质概率提高
	equipmentRate =  0.2,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  200,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,62875},{2,26811},{3,8170},{4,1828},{5,286},{6,29}}
};

gBox[12] = {
	 -- 宝箱等级
	level =  12,
	 -- 名字
	name =  "12级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  110,
	 -- 提供经验
	offerExp =  2,
	 -- 升级经验新
	expNew =  110,
	 -- 提供经验新
	offerExpNew =  2,
	 -- 开出装备等级
	equipmentLevel =  12,
	 -- 装备品质概率提高
	equipmentRate =  0.2,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  200,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,62875},{2,26811},{3,8170},{4,1828},{5,286},{6,29}}
};

gBox[13] = {
	 -- 宝箱等级
	level =  13,
	 -- 名字
	name =  "13级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  120,
	 -- 提供经验
	offerExp =  2,
	 -- 升级经验新
	expNew =  120,
	 -- 提供经验新
	offerExpNew =  2,
	 -- 开出装备等级
	equipmentLevel =  13,
	 -- 装备品质概率提高
	equipmentRate =  0.2,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  200,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,62875},{2,26811},{3,8170},{4,1828},{5,286},{6,29}}
};

gBox[14] = {
	 -- 宝箱等级
	level =  14,
	 -- 名字
	name =  "14级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  130,
	 -- 提供经验
	offerExp =  2,
	 -- 升级经验新
	expNew =  130,
	 -- 提供经验新
	offerExpNew =  2,
	 -- 开出装备等级
	equipmentLevel =  14,
	 -- 装备品质概率提高
	equipmentRate =  0.2,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  200,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,62875},{2,26811},{3,8170},{4,1828},{5,286},{6,29}}
};

gBox[15] = {
	 -- 宝箱等级
	level =  15,
	 -- 名字
	name =  "15级宝箱",
	 -- 突破材料
	cost =  {{301,110},{401,40}},
	 -- 突破条件（通过章节）
	condition =  4,
	 -- 升级经验
	exp =  140,
	 -- 提供经验
	offerExp =  2,
	 -- 升级经验新
	expNew =  140,
	 -- 提供经验新
	offerExpNew =  2,
	 -- 开出装备等级
	equipmentLevel =  15,
	 -- 装备品质概率提高
	equipmentRate =  0.30000000000000004,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  400,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,59699},{2,28852},{3,9040},{4,2045},{5,330},{6,33}}
};

gBox[16] = {
	 -- 宝箱等级
	level =  16,
	 -- 名字
	name =  "16级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  150,
	 -- 提供经验
	offerExp =  2,
	 -- 升级经验新
	expNew =  150,
	 -- 提供经验新
	offerExpNew =  2,
	 -- 开出装备等级
	equipmentLevel =  16,
	 -- 装备品质概率提高
	equipmentRate =  0.30000000000000004,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  400,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,59699},{2,28852},{3,9040},{4,2045},{5,330},{6,33}}
};

gBox[17] = {
	 -- 宝箱等级
	level =  17,
	 -- 名字
	name =  "17级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  160,
	 -- 提供经验
	offerExp =  2,
	 -- 升级经验新
	expNew =  160,
	 -- 提供经验新
	offerExpNew =  2,
	 -- 开出装备等级
	equipmentLevel =  17,
	 -- 装备品质概率提高
	equipmentRate =  0.30000000000000004,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  400,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,59699},{2,28852},{3,9040},{4,2045},{5,330},{6,33}}
};

gBox[18] = {
	 -- 宝箱等级
	level =  18,
	 -- 名字
	name =  "18级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  170,
	 -- 提供经验
	offerExp =  2,
	 -- 升级经验新
	expNew =  170,
	 -- 提供经验新
	offerExpNew =  2,
	 -- 开出装备等级
	equipmentLevel =  18,
	 -- 装备品质概率提高
	equipmentRate =  0.30000000000000004,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  400,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,59699},{2,28852},{3,9040},{4,2045},{5,330},{6,33}}
};

gBox[19] = {
	 -- 宝箱等级
	level =  19,
	 -- 名字
	name =  "19级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  180,
	 -- 提供经验
	offerExp =  2,
	 -- 升级经验新
	expNew =  180,
	 -- 提供经验新
	offerExpNew =  2,
	 -- 开出装备等级
	equipmentLevel =  19,
	 -- 装备品质概率提高
	equipmentRate =  0.30000000000000004,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  400,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,59699},{2,28852},{3,9040},{4,2045},{5,330},{6,33}}
};

gBox[20] = {
	 -- 宝箱等级
	level =  20,
	 -- 名字
	name =  "20级宝箱",
	 -- 突破材料
	cost =  {{301,150},{401,50}},
	 -- 突破条件（通过章节）
	condition =  5,
	 -- 升级经验
	exp =  190,
	 -- 提供经验
	offerExp =  2,
	 -- 升级经验新
	expNew =  190,
	 -- 提供经验新
	offerExpNew =  2,
	 -- 开出装备等级
	equipmentLevel =  20,
	 -- 装备品质概率提高
	equipmentRate =  0.4,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  600,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,56524},{2,30893},{3,9910},{4,2261},{5,374},{6,37}}
};

gBox[21] = {
	 -- 宝箱等级
	level =  21,
	 -- 名字
	name =  "21级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  205,
	 -- 提供经验
	offerExp =  3,
	 -- 升级经验新
	expNew =  205,
	 -- 提供经验新
	offerExpNew =  3,
	 -- 开出装备等级
	equipmentLevel =  21,
	 -- 装备品质概率提高
	equipmentRate =  0.4,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  600,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,56524},{2,30893},{3,9910},{4,2261},{5,374},{6,37}}
};

gBox[22] = {
	 -- 宝箱等级
	level =  22,
	 -- 名字
	name =  "22级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  220,
	 -- 提供经验
	offerExp =  3,
	 -- 升级经验新
	expNew =  220,
	 -- 提供经验新
	offerExpNew =  3,
	 -- 开出装备等级
	equipmentLevel =  22,
	 -- 装备品质概率提高
	equipmentRate =  0.4,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  600,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,56524},{2,30893},{3,9910},{4,2261},{5,374},{6,37}}
};

gBox[23] = {
	 -- 宝箱等级
	level =  23,
	 -- 名字
	name =  "23级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  235,
	 -- 提供经验
	offerExp =  3,
	 -- 升级经验新
	expNew =  235,
	 -- 提供经验新
	offerExpNew =  3,
	 -- 开出装备等级
	equipmentLevel =  23,
	 -- 装备品质概率提高
	equipmentRate =  0.4,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  600,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,56524},{2,30893},{3,9910},{4,2261},{5,374},{6,37}}
};

gBox[24] = {
	 -- 宝箱等级
	level =  24,
	 -- 名字
	name =  "24级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  250,
	 -- 提供经验
	offerExp =  3,
	 -- 升级经验新
	expNew =  250,
	 -- 提供经验新
	offerExpNew =  3,
	 -- 开出装备等级
	equipmentLevel =  24,
	 -- 装备品质概率提高
	equipmentRate =  0.4,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  600,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,56524},{2,30893},{3,9910},{4,2261},{5,374},{6,37}}
};

gBox[25] = {
	 -- 宝箱等级
	level =  25,
	 -- 名字
	name =  "25级宝箱",
	 -- 突破材料
	cost =  {{301,220},{401,60}},
	 -- 突破条件（通过章节）
	condition =  6,
	 -- 升级经验
	exp =  265,
	 -- 提供经验
	offerExp =  3,
	 -- 升级经验新
	expNew =  265,
	 -- 提供经验新
	offerExpNew =  3,
	 -- 开出装备等级
	equipmentLevel =  25,
	 -- 装备品质概率提高
	equipmentRate =  0.5,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  900,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,53349},{2,32933},{3,10780},{4,2477},{5,417},{6,42}}
};

gBox[26] = {
	 -- 宝箱等级
	level =  26,
	 -- 名字
	name =  "26级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  280,
	 -- 提供经验
	offerExp =  3,
	 -- 升级经验新
	expNew =  280,
	 -- 提供经验新
	offerExpNew =  3,
	 -- 开出装备等级
	equipmentLevel =  26,
	 -- 装备品质概率提高
	equipmentRate =  0.5,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  900,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,53349},{2,32933},{3,10780},{4,2477},{5,417},{6,42}}
};

gBox[27] = {
	 -- 宝箱等级
	level =  27,
	 -- 名字
	name =  "27级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  295,
	 -- 提供经验
	offerExp =  3,
	 -- 升级经验新
	expNew =  295,
	 -- 提供经验新
	offerExpNew =  3,
	 -- 开出装备等级
	equipmentLevel =  27,
	 -- 装备品质概率提高
	equipmentRate =  0.5,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  900,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,53349},{2,32933},{3,10780},{4,2477},{5,417},{6,42}}
};

gBox[28] = {
	 -- 宝箱等级
	level =  28,
	 -- 名字
	name =  "28级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  310,
	 -- 提供经验
	offerExp =  3,
	 -- 升级经验新
	expNew =  310,
	 -- 提供经验新
	offerExpNew =  3,
	 -- 开出装备等级
	equipmentLevel =  28,
	 -- 装备品质概率提高
	equipmentRate =  0.5,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  900,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,53349},{2,32933},{3,10780},{4,2477},{5,417},{6,42}}
};

gBox[29] = {
	 -- 宝箱等级
	level =  29,
	 -- 名字
	name =  "29级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  325,
	 -- 提供经验
	offerExp =  3,
	 -- 升级经验新
	expNew =  325,
	 -- 提供经验新
	offerExpNew =  3,
	 -- 开出装备等级
	equipmentLevel =  29,
	 -- 装备品质概率提高
	equipmentRate =  0.5,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  900,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,53349},{2,32933},{3,10780},{4,2477},{5,417},{6,42}}
};

gBox[30] = {
	 -- 宝箱等级
	level =  30,
	 -- 名字
	name =  "30级宝箱",
	 -- 突破材料
	cost =  {{301,300},{401,70}},
	 -- 突破条件（通过章节）
	condition =  7,
	 -- 升级经验
	exp =  340,
	 -- 提供经验
	offerExp =  3,
	 -- 升级经验新
	expNew =  340,
	 -- 提供经验新
	offerExpNew =  3,
	 -- 开出装备等级
	equipmentLevel =  30,
	 -- 装备品质概率提高
	equipmentRate =  0.6,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  1350,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,50174},{2,34974},{3,11651},{4,2693},{5,461},{6,46}}
};

gBox[31] = {
	 -- 宝箱等级
	level =  31,
	 -- 名字
	name =  "31级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  355,
	 -- 提供经验
	offerExp =  3,
	 -- 升级经验新
	expNew =  355,
	 -- 提供经验新
	offerExpNew =  3,
	 -- 开出装备等级
	equipmentLevel =  31,
	 -- 装备品质概率提高
	equipmentRate =  0.6,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  1350,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,50174},{2,34974},{3,11651},{4,2693},{5,461},{6,46}}
};

gBox[32] = {
	 -- 宝箱等级
	level =  32,
	 -- 名字
	name =  "32级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  370,
	 -- 提供经验
	offerExp =  3,
	 -- 升级经验新
	expNew =  370,
	 -- 提供经验新
	offerExpNew =  3,
	 -- 开出装备等级
	equipmentLevel =  32,
	 -- 装备品质概率提高
	equipmentRate =  0.6,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  1350,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,50174},{2,34974},{3,11651},{4,2693},{5,461},{6,46}}
};

gBox[33] = {
	 -- 宝箱等级
	level =  33,
	 -- 名字
	name =  "33级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  385,
	 -- 提供经验
	offerExp =  3,
	 -- 升级经验新
	expNew =  385,
	 -- 提供经验新
	offerExpNew =  3,
	 -- 开出装备等级
	equipmentLevel =  33,
	 -- 装备品质概率提高
	equipmentRate =  0.6,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  1350,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,50174},{2,34974},{3,11651},{4,2693},{5,461},{6,46}}
};

gBox[34] = {
	 -- 宝箱等级
	level =  34,
	 -- 名字
	name =  "34级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  400,
	 -- 提供经验
	offerExp =  3,
	 -- 升级经验新
	expNew =  400,
	 -- 提供经验新
	offerExpNew =  3,
	 -- 开出装备等级
	equipmentLevel =  34,
	 -- 装备品质概率提高
	equipmentRate =  0.6,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  1350,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,50174},{2,34974},{3,11651},{4,2693},{5,461},{6,46}}
};

gBox[35] = {
	 -- 宝箱等级
	level =  35,
	 -- 名字
	name =  "35级宝箱",
	 -- 突破材料
	cost =  {{301,420},{401,80}},
	 -- 突破条件（通过章节）
	condition =  8,
	 -- 升级经验
	exp =  415,
	 -- 提供经验
	offerExp =  3,
	 -- 升级经验新
	expNew =  415,
	 -- 提供经验新
	offerExpNew =  3,
	 -- 开出装备等级
	equipmentLevel =  35,
	 -- 装备品质概率提高
	equipmentRate =  0.7,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  2030,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,46999},{2,37015},{3,12521},{4,2910},{5,505},{6,50}}
};

gBox[36] = {
	 -- 宝箱等级
	level =  36,
	 -- 名字
	name =  "36级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  430,
	 -- 提供经验
	offerExp =  4,
	 -- 升级经验新
	expNew =  430,
	 -- 提供经验新
	offerExpNew =  4,
	 -- 开出装备等级
	equipmentLevel =  36,
	 -- 装备品质概率提高
	equipmentRate =  0.7,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  2030,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,46999},{2,37015},{3,12521},{4,2910},{5,505},{6,50}}
};

gBox[37] = {
	 -- 宝箱等级
	level =  37,
	 -- 名字
	name =  "37级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  445,
	 -- 提供经验
	offerExp =  4,
	 -- 升级经验新
	expNew =  445,
	 -- 提供经验新
	offerExpNew =  4,
	 -- 开出装备等级
	equipmentLevel =  37,
	 -- 装备品质概率提高
	equipmentRate =  0.7,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  2030,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,46999},{2,37015},{3,12521},{4,2910},{5,505},{6,50}}
};

gBox[38] = {
	 -- 宝箱等级
	level =  38,
	 -- 名字
	name =  "38级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  460,
	 -- 提供经验
	offerExp =  4,
	 -- 升级经验新
	expNew =  460,
	 -- 提供经验新
	offerExpNew =  4,
	 -- 开出装备等级
	equipmentLevel =  38,
	 -- 装备品质概率提高
	equipmentRate =  0.7,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  2030,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,46999},{2,37015},{3,12521},{4,2910},{5,505},{6,50}}
};

gBox[39] = {
	 -- 宝箱等级
	level =  39,
	 -- 名字
	name =  "39级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  475,
	 -- 提供经验
	offerExp =  4,
	 -- 升级经验新
	expNew =  475,
	 -- 提供经验新
	offerExpNew =  4,
	 -- 开出装备等级
	equipmentLevel =  39,
	 -- 装备品质概率提高
	equipmentRate =  0.7,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  2030,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,46999},{2,37015},{3,12521},{4,2910},{5,505},{6,50}}
};

gBox[40] = {
	 -- 宝箱等级
	level =  40,
	 -- 名字
	name =  "40级宝箱",
	 -- 突破材料
	cost =  {{301,560},{401,90}},
	 -- 突破条件（通过章节）
	condition =  9,
	 -- 升级经验
	exp =  490,
	 -- 提供经验
	offerExp =  4,
	 -- 升级经验新
	expNew =  490,
	 -- 提供经验新
	offerExpNew =  4,
	 -- 开出装备等级
	equipmentLevel =  40,
	 -- 装备品质概率提高
	equipmentRate =  0.7999999999999999,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  2430,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,43823},{2,39056},{3,13391},{4,3126},{5,549},{6,55}}
};

gBox[41] = {
	 -- 宝箱等级
	level =  41,
	 -- 名字
	name =  "41级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  505,
	 -- 提供经验
	offerExp =  5,
	 -- 升级经验新
	expNew =  505,
	 -- 提供经验新
	offerExpNew =  5,
	 -- 开出装备等级
	equipmentLevel =  41,
	 -- 装备品质概率提高
	equipmentRate =  0.7999999999999999,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  2430,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,43823},{2,39056},{3,13391},{4,3126},{5,549},{6,55}}
};

gBox[42] = {
	 -- 宝箱等级
	level =  42,
	 -- 名字
	name =  "42级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  520,
	 -- 提供经验
	offerExp =  5,
	 -- 升级经验新
	expNew =  520,
	 -- 提供经验新
	offerExpNew =  5,
	 -- 开出装备等级
	equipmentLevel =  42,
	 -- 装备品质概率提高
	equipmentRate =  0.7999999999999999,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  2430,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,43823},{2,39056},{3,13391},{4,3126},{5,549},{6,55}}
};

gBox[43] = {
	 -- 宝箱等级
	level =  43,
	 -- 名字
	name =  "43级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  535,
	 -- 提供经验
	offerExp =  5,
	 -- 升级经验新
	expNew =  535,
	 -- 提供经验新
	offerExpNew =  5,
	 -- 开出装备等级
	equipmentLevel =  43,
	 -- 装备品质概率提高
	equipmentRate =  0.7999999999999999,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  2430,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,43823},{2,39056},{3,13391},{4,3126},{5,549},{6,55}}
};

gBox[44] = {
	 -- 宝箱等级
	level =  44,
	 -- 名字
	name =  "44级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  550,
	 -- 提供经验
	offerExp =  5,
	 -- 升级经验新
	expNew =  550,
	 -- 提供经验新
	offerExpNew =  5,
	 -- 开出装备等级
	equipmentLevel =  44,
	 -- 装备品质概率提高
	equipmentRate =  0.7999999999999999,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  2430,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,43823},{2,39056},{3,13391},{4,3126},{5,549},{6,55}}
};

gBox[45] = {
	 -- 宝箱等级
	level =  45,
	 -- 名字
	name =  "45级宝箱",
	 -- 突破材料
	cost =  {{301,700},{401,100}},
	 -- 突破条件（通过章节）
	condition =  10,
	 -- 升级经验
	exp =  565,
	 -- 提供经验
	offerExp =  5,
	 -- 升级经验新
	expNew =  565,
	 -- 提供经验新
	offerExpNew =  5,
	 -- 开出装备等级
	equipmentLevel =  45,
	 -- 装备品质概率提高
	equipmentRate =  0.8999999999999999,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  2920,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,40648},{2,41096},{3,14262},{4,3342},{5,592},{6,59}}
};

gBox[46] = {
	 -- 宝箱等级
	level =  46,
	 -- 名字
	name =  "46级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  585,
	 -- 提供经验
	offerExp =  6,
	 -- 升级经验新
	expNew =  585,
	 -- 提供经验新
	offerExpNew =  6,
	 -- 开出装备等级
	equipmentLevel =  46,
	 -- 装备品质概率提高
	equipmentRate =  0.8999999999999999,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  2920,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,40648},{2,41096},{3,14262},{4,3342},{5,592},{6,59}}
};

gBox[47] = {
	 -- 宝箱等级
	level =  47,
	 -- 名字
	name =  "47级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  605,
	 -- 提供经验
	offerExp =  6,
	 -- 升级经验新
	expNew =  605,
	 -- 提供经验新
	offerExpNew =  6,
	 -- 开出装备等级
	equipmentLevel =  47,
	 -- 装备品质概率提高
	equipmentRate =  0.8999999999999999,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  2920,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,40648},{2,41096},{3,14262},{4,3342},{5,592},{6,59}}
};

gBox[48] = {
	 -- 宝箱等级
	level =  48,
	 -- 名字
	name =  "48级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  625,
	 -- 提供经验
	offerExp =  6,
	 -- 升级经验新
	expNew =  625,
	 -- 提供经验新
	offerExpNew =  6,
	 -- 开出装备等级
	equipmentLevel =  48,
	 -- 装备品质概率提高
	equipmentRate =  0.8999999999999999,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  2920,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,40648},{2,41096},{3,14262},{4,3342},{5,592},{6,59}}
};

gBox[49] = {
	 -- 宝箱等级
	level =  49,
	 -- 名字
	name =  "49级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  645,
	 -- 提供经验
	offerExp =  6,
	 -- 升级经验新
	expNew =  645,
	 -- 提供经验新
	offerExpNew =  6,
	 -- 开出装备等级
	equipmentLevel =  49,
	 -- 装备品质概率提高
	equipmentRate =  0.8999999999999999,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  2920,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,40648},{2,41096},{3,14262},{4,3342},{5,592},{6,59}}
};

gBox[50] = {
	 -- 宝箱等级
	level =  50,
	 -- 名字
	name =  "50级宝箱",
	 -- 突破材料
	cost =  {{301,860},{401,110}},
	 -- 突破条件（通过章节）
	condition =  11,
	 -- 升级经验
	exp =  665,
	 -- 提供经验
	offerExp =  6,
	 -- 升级经验新
	expNew =  665,
	 -- 提供经验新
	offerExpNew =  6,
	 -- 开出装备等级
	equipmentLevel =  50,
	 -- 装备品质概率提高
	equipmentRate =  0.9999999999999999,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  3500,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,37473},{2,43137},{3,15132},{4,3558},{5,636},{6,63}}
};

gBox[51] = {
	 -- 宝箱等级
	level =  51,
	 -- 名字
	name =  "51级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  685,
	 -- 提供经验
	offerExp =  7,
	 -- 升级经验新
	expNew =  685,
	 -- 提供经验新
	offerExpNew =  7,
	 -- 开出装备等级
	equipmentLevel =  51,
	 -- 装备品质概率提高
	equipmentRate =  0.9999999999999999,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  3500,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,37473},{2,43137},{3,15132},{4,3558},{5,636},{6,63}}
};

gBox[52] = {
	 -- 宝箱等级
	level =  52,
	 -- 名字
	name =  "52级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  705,
	 -- 提供经验
	offerExp =  7,
	 -- 升级经验新
	expNew =  705,
	 -- 提供经验新
	offerExpNew =  7,
	 -- 开出装备等级
	equipmentLevel =  52,
	 -- 装备品质概率提高
	equipmentRate =  0.9999999999999999,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  3500,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,37473},{2,43137},{3,15132},{4,3558},{5,636},{6,63}}
};

gBox[53] = {
	 -- 宝箱等级
	level =  53,
	 -- 名字
	name =  "53级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  725,
	 -- 提供经验
	offerExp =  7,
	 -- 升级经验新
	expNew =  725,
	 -- 提供经验新
	offerExpNew =  7,
	 -- 开出装备等级
	equipmentLevel =  53,
	 -- 装备品质概率提高
	equipmentRate =  0.9999999999999999,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  3500,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,37473},{2,43137},{3,15132},{4,3558},{5,636},{6,63}}
};

gBox[54] = {
	 -- 宝箱等级
	level =  54,
	 -- 名字
	name =  "54级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  745,
	 -- 提供经验
	offerExp =  7,
	 -- 升级经验新
	expNew =  745,
	 -- 提供经验新
	offerExpNew =  7,
	 -- 开出装备等级
	equipmentLevel =  54,
	 -- 装备品质概率提高
	equipmentRate =  0.9999999999999999,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  3500,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,37473},{2,43137},{3,15132},{4,3558},{5,636},{6,63}}
};

gBox[55] = {
	 -- 宝箱等级
	level =  55,
	 -- 名字
	name =  "55级宝箱",
	 -- 突破材料
	cost =  {{301,1100},{401,120}},
	 -- 突破条件（通过章节）
	condition =  12,
	 -- 升级经验
	exp =  765,
	 -- 提供经验
	offerExp =  7,
	 -- 升级经验新
	expNew =  765,
	 -- 提供经验新
	offerExpNew =  7,
	 -- 开出装备等级
	equipmentLevel =  55,
	 -- 装备品质概率提高
	equipmentRate =  1.0299999999999998,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  4200,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,36520},{2,43749},{3,15393},{4,3623},{5,649},{6,65}}
};

gBox[56] = {
	 -- 宝箱等级
	level =  56,
	 -- 名字
	name =  "56级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  785,
	 -- 提供经验
	offerExp =  7,
	 -- 升级经验新
	expNew =  785,
	 -- 提供经验新
	offerExpNew =  7,
	 -- 开出装备等级
	equipmentLevel =  56,
	 -- 装备品质概率提高
	equipmentRate =  1.0299999999999998,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  4200,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,36520},{2,43749},{3,15393},{4,3623},{5,649},{6,65}}
};

gBox[57] = {
	 -- 宝箱等级
	level =  57,
	 -- 名字
	name =  "57级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  805,
	 -- 提供经验
	offerExp =  7,
	 -- 升级经验新
	expNew =  805,
	 -- 提供经验新
	offerExpNew =  7,
	 -- 开出装备等级
	equipmentLevel =  57,
	 -- 装备品质概率提高
	equipmentRate =  1.0299999999999998,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  4200,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,36520},{2,43749},{3,15393},{4,3623},{5,649},{6,65}}
};

gBox[58] = {
	 -- 宝箱等级
	level =  58,
	 -- 名字
	name =  "58级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  825,
	 -- 提供经验
	offerExp =  7,
	 -- 升级经验新
	expNew =  825,
	 -- 提供经验新
	offerExpNew =  7,
	 -- 开出装备等级
	equipmentLevel =  58,
	 -- 装备品质概率提高
	equipmentRate =  1.0299999999999998,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  4200,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,36520},{2,43749},{3,15393},{4,3623},{5,649},{6,65}}
};

gBox[59] = {
	 -- 宝箱等级
	level =  59,
	 -- 名字
	name =  "59级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  845,
	 -- 提供经验
	offerExp =  7,
	 -- 升级经验新
	expNew =  845,
	 -- 提供经验新
	offerExpNew =  7,
	 -- 开出装备等级
	equipmentLevel =  59,
	 -- 装备品质概率提高
	equipmentRate =  1.0299999999999998,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  4200,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,36520},{2,43749},{3,15393},{4,3623},{5,649},{6,65}}
};

gBox[60] = {
	 -- 宝箱等级
	level =  60,
	 -- 名字
	name =  "60级宝箱",
	 -- 突破材料
	cost =  {{301,1400},{401,130}},
	 -- 突破条件（通过章节）
	condition =  13,
	 -- 升级经验
	exp =  865,
	 -- 提供经验
	offerExp =  7,
	 -- 升级经验新
	expNew =  865,
	 -- 提供经验新
	offerExpNew =  7,
	 -- 开出装备等级
	equipmentLevel =  60,
	 -- 装备品质概率提高
	equipmentRate =  1.0599999999999998,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  5040,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,35568},{2,44361},{3,15654},{4,3688},{5,662},{6,66}}
};

gBox[61] = {
	 -- 宝箱等级
	level =  61,
	 -- 名字
	name =  "61级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  885,
	 -- 提供经验
	offerExp =  8,
	 -- 升级经验新
	expNew =  885,
	 -- 提供经验新
	offerExpNew =  8,
	 -- 开出装备等级
	equipmentLevel =  61,
	 -- 装备品质概率提高
	equipmentRate =  1.0599999999999998,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  5040,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,35568},{2,44361},{3,15654},{4,3688},{5,662},{6,66}}
};

gBox[62] = {
	 -- 宝箱等级
	level =  62,
	 -- 名字
	name =  "62级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  905,
	 -- 提供经验
	offerExp =  8,
	 -- 升级经验新
	expNew =  905,
	 -- 提供经验新
	offerExpNew =  8,
	 -- 开出装备等级
	equipmentLevel =  62,
	 -- 装备品质概率提高
	equipmentRate =  1.0599999999999998,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  5040,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,35568},{2,44361},{3,15654},{4,3688},{5,662},{6,66}}
};

gBox[63] = {
	 -- 宝箱等级
	level =  63,
	 -- 名字
	name =  "63级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  925,
	 -- 提供经验
	offerExp =  8,
	 -- 升级经验新
	expNew =  925,
	 -- 提供经验新
	offerExpNew =  8,
	 -- 开出装备等级
	equipmentLevel =  63,
	 -- 装备品质概率提高
	equipmentRate =  1.0599999999999998,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  5040,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,35568},{2,44361},{3,15654},{4,3688},{5,662},{6,66}}
};

gBox[64] = {
	 -- 宝箱等级
	level =  64,
	 -- 名字
	name =  "64级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  945,
	 -- 提供经验
	offerExp =  8,
	 -- 升级经验新
	expNew =  945,
	 -- 提供经验新
	offerExpNew =  8,
	 -- 开出装备等级
	equipmentLevel =  64,
	 -- 装备品质概率提高
	equipmentRate =  1.0599999999999998,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  5040,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,35568},{2,44361},{3,15654},{4,3688},{5,662},{6,66}}
};

gBox[65] = {
	 -- 宝箱等级
	level =  65,
	 -- 名字
	name =  "65级宝箱",
	 -- 突破材料
	cost =  {{301,2000},{401,140}},
	 -- 突破条件（通过章节）
	condition =  14,
	 -- 升级经验
	exp =  965,
	 -- 提供经验
	offerExp =  8,
	 -- 升级经验新
	expNew =  965,
	 -- 提供经验新
	offerExpNew =  8,
	 -- 开出装备等级
	equipmentLevel =  65,
	 -- 装备品质概率提高
	equipmentRate =  1.0899999999999999,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  6050,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,34615},{2,44974},{3,15915},{4,3753},{5,675},{6,67}}
};

gBox[66] = {
	 -- 宝箱等级
	level =  66,
	 -- 名字
	name =  "66级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  985,
	 -- 提供经验
	offerExp =  8,
	 -- 升级经验新
	expNew =  985,
	 -- 提供经验新
	offerExpNew =  8,
	 -- 开出装备等级
	equipmentLevel =  66,
	 -- 装备品质概率提高
	equipmentRate =  1.0899999999999999,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  6050,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,34615},{2,44974},{3,15915},{4,3753},{5,675},{6,67}}
};

gBox[67] = {
	 -- 宝箱等级
	level =  67,
	 -- 名字
	name =  "67级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  1005,
	 -- 提供经验
	offerExp =  8,
	 -- 升级经验新
	expNew =  1005,
	 -- 提供经验新
	offerExpNew =  8,
	 -- 开出装备等级
	equipmentLevel =  67,
	 -- 装备品质概率提高
	equipmentRate =  1.0899999999999999,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  6050,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,34615},{2,44974},{3,15915},{4,3753},{5,675},{6,67}}
};

gBox[68] = {
	 -- 宝箱等级
	level =  68,
	 -- 名字
	name =  "68级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  1025,
	 -- 提供经验
	offerExp =  8,
	 -- 升级经验新
	expNew =  1025,
	 -- 提供经验新
	offerExpNew =  8,
	 -- 开出装备等级
	equipmentLevel =  68,
	 -- 装备品质概率提高
	equipmentRate =  1.0899999999999999,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  6050,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,34615},{2,44974},{3,15915},{4,3753},{5,675},{6,67}}
};

gBox[69] = {
	 -- 宝箱等级
	level =  69,
	 -- 名字
	name =  "69级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  1045,
	 -- 提供经验
	offerExp =  8,
	 -- 升级经验新
	expNew =  1045,
	 -- 提供经验新
	offerExpNew =  8,
	 -- 开出装备等级
	equipmentLevel =  69,
	 -- 装备品质概率提高
	equipmentRate =  1.0899999999999999,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  6050,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,34615},{2,44974},{3,15915},{4,3753},{5,675},{6,67}}
};

gBox[70] = {
	 -- 宝箱等级
	level =  70,
	 -- 名字
	name =  "70级宝箱",
	 -- 突破材料
	cost =  {{301,2600},{401,150}},
	 -- 突破条件（通过章节）
	condition =  15,
	 -- 升级经验
	exp =  1065,
	 -- 提供经验
	offerExp =  8,
	 -- 升级经验新
	expNew =  1065,
	 -- 提供经验新
	offerExpNew =  8,
	 -- 开出装备等级
	equipmentLevel =  70,
	 -- 装备品质概率提高
	equipmentRate =  1.1199999999999999,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  7260,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,33663},{2,45586},{3,16176},{4,3818},{5,688},{6,69}}
};

gBox[71] = {
	 -- 宝箱等级
	level =  71,
	 -- 名字
	name =  "71级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  1090,
	 -- 提供经验
	offerExp =  9,
	 -- 升级经验新
	expNew =  1115,
	 -- 提供经验新
	offerExpNew =  9,
	 -- 开出装备等级
	equipmentLevel =  71,
	 -- 装备品质概率提高
	equipmentRate =  1.1199999999999999,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  7260,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,33663},{2,45586},{3,16176},{4,3818},{5,688},{6,69}}
};

gBox[72] = {
	 -- 宝箱等级
	level =  72,
	 -- 名字
	name =  "72级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  1115,
	 -- 提供经验
	offerExp =  9,
	 -- 升级经验新
	expNew =  1165,
	 -- 提供经验新
	offerExpNew =  9,
	 -- 开出装备等级
	equipmentLevel =  72,
	 -- 装备品质概率提高
	equipmentRate =  1.1199999999999999,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  7260,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,33663},{2,45586},{3,16176},{4,3818},{5,688},{6,69}}
};

gBox[73] = {
	 -- 宝箱等级
	level =  73,
	 -- 名字
	name =  "73级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  1140,
	 -- 提供经验
	offerExp =  9,
	 -- 升级经验新
	expNew =  1215,
	 -- 提供经验新
	offerExpNew =  9,
	 -- 开出装备等级
	equipmentLevel =  73,
	 -- 装备品质概率提高
	equipmentRate =  1.1199999999999999,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  7260,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,33663},{2,45586},{3,16176},{4,3818},{5,688},{6,69}}
};

gBox[74] = {
	 -- 宝箱等级
	level =  74,
	 -- 名字
	name =  "74级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  1165,
	 -- 提供经验
	offerExp =  9,
	 -- 升级经验新
	expNew =  1265,
	 -- 提供经验新
	offerExpNew =  9,
	 -- 开出装备等级
	equipmentLevel =  74,
	 -- 装备品质概率提高
	equipmentRate =  1.1199999999999999,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  7260,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,33663},{2,45586},{3,16176},{4,3818},{5,688},{6,69}}
};

gBox[75] = {
	 -- 宝箱等级
	level =  75,
	 -- 名字
	name =  "75级宝箱",
	 -- 突破材料
	cost =  {{301,4000},{401,160}},
	 -- 突破条件（通过章节）
	condition =  16,
	 -- 升级经验
	exp =  1190,
	 -- 提供经验
	offerExp =  9,
	 -- 升级经验新
	expNew =  1315,
	 -- 提供经验新
	offerExpNew =  9,
	 -- 开出装备等级
	equipmentLevel =  75,
	 -- 装备品质概率提高
	equipmentRate =  1.15,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  8710,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,32710},{2,46198},{3,16437},{4,3883},{5,702},{6,70}}
};

gBox[76] = {
	 -- 宝箱等级
	level =  76,
	 -- 名字
	name =  "76级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  1215,
	 -- 提供经验
	offerExp =  9,
	 -- 升级经验新
	expNew =  1365,
	 -- 提供经验新
	offerExpNew =  9,
	 -- 开出装备等级
	equipmentLevel =  76,
	 -- 装备品质概率提高
	equipmentRate =  1.15,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  8710,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,32710},{2,46198},{3,16437},{4,3883},{5,702},{6,70}}
};

gBox[77] = {
	 -- 宝箱等级
	level =  77,
	 -- 名字
	name =  "77级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  1240,
	 -- 提供经验
	offerExp =  9,
	 -- 升级经验新
	expNew =  1415,
	 -- 提供经验新
	offerExpNew =  9,
	 -- 开出装备等级
	equipmentLevel =  77,
	 -- 装备品质概率提高
	equipmentRate =  1.15,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  8710,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,32710},{2,46198},{3,16437},{4,3883},{5,702},{6,70}}
};

gBox[78] = {
	 -- 宝箱等级
	level =  78,
	 -- 名字
	name =  "78级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  1265,
	 -- 提供经验
	offerExp =  9,
	 -- 升级经验新
	expNew =  1465,
	 -- 提供经验新
	offerExpNew =  9,
	 -- 开出装备等级
	equipmentLevel =  78,
	 -- 装备品质概率提高
	equipmentRate =  1.15,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  8710,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,32710},{2,46198},{3,16437},{4,3883},{5,702},{6,70}}
};

gBox[79] = {
	 -- 宝箱等级
	level =  79,
	 -- 名字
	name =  "79级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  1290,
	 -- 提供经验
	offerExp =  9,
	 -- 升级经验新
	expNew =  1515,
	 -- 提供经验新
	offerExpNew =  9,
	 -- 开出装备等级
	equipmentLevel =  79,
	 -- 装备品质概率提高
	equipmentRate =  1.15,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  8710,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,32710},{2,46198},{3,16437},{4,3883},{5,702},{6,70}}
};

gBox[80] = {
	 -- 宝箱等级
	level =  80,
	 -- 名字
	name =  "80级宝箱",
	 -- 突破材料
	cost =  {{301,5500},{401,170}},
	 -- 突破条件（通过章节）
	condition =  17,
	 -- 升级经验
	exp =  1315,
	 -- 提供经验
	offerExp =  9,
	 -- 升级经验新
	expNew =  1565,
	 -- 提供经验新
	offerExpNew =  9,
	 -- 开出装备等级
	equipmentLevel =  80,
	 -- 装备品质概率提高
	equipmentRate =  1.18,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  10450,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,31758},{2,46810},{3,16698},{4,3948},{5,715},{6,71}}
};

gBox[81] = {
	 -- 宝箱等级
	level =  81,
	 -- 名字
	name =  "81级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  1340,
	 -- 提供经验
	offerExp =  10,
	 -- 升级经验新
	expNew =  1615,
	 -- 提供经验新
	offerExpNew =  10,
	 -- 开出装备等级
	equipmentLevel =  81,
	 -- 装备品质概率提高
	equipmentRate =  1.18,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  10450,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,31758},{2,46810},{3,16698},{4,3948},{5,715},{6,71}}
};

gBox[82] = {
	 -- 宝箱等级
	level =  82,
	 -- 名字
	name =  "82级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  1365,
	 -- 提供经验
	offerExp =  10,
	 -- 升级经验新
	expNew =  1665,
	 -- 提供经验新
	offerExpNew =  10,
	 -- 开出装备等级
	equipmentLevel =  82,
	 -- 装备品质概率提高
	equipmentRate =  1.18,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  10450,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,31758},{2,46810},{3,16698},{4,3948},{5,715},{6,71}}
};

gBox[83] = {
	 -- 宝箱等级
	level =  83,
	 -- 名字
	name =  "83级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  1390,
	 -- 提供经验
	offerExp =  10,
	 -- 升级经验新
	expNew =  1715,
	 -- 提供经验新
	offerExpNew =  10,
	 -- 开出装备等级
	equipmentLevel =  83,
	 -- 装备品质概率提高
	equipmentRate =  1.18,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  10450,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,31758},{2,46810},{3,16698},{4,3948},{5,715},{6,71}}
};

gBox[84] = {
	 -- 宝箱等级
	level =  84,
	 -- 名字
	name =  "84级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  1415,
	 -- 提供经验
	offerExp =  10,
	 -- 升级经验新
	expNew =  1765,
	 -- 提供经验新
	offerExpNew =  10,
	 -- 开出装备等级
	equipmentLevel =  84,
	 -- 装备品质概率提高
	equipmentRate =  1.18,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  10450,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,31758},{2,46810},{3,16698},{4,3948},{5,715},{6,71}}
};

gBox[85] = {
	 -- 宝箱等级
	level =  85,
	 -- 名字
	name =  "85级宝箱",
	 -- 突破材料
	cost =  {{301,7500},{401,180}},
	 -- 突破条件（通过章节）
	condition =  18,
	 -- 升级经验
	exp =  1440,
	 -- 提供经验
	offerExp =  10,
	 -- 升级经验新
	expNew =  1815,
	 -- 提供经验新
	offerExpNew =  10,
	 -- 开出装备等级
	equipmentLevel =  85,
	 -- 装备品质概率提高
	equipmentRate =  1.21,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  12540,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,30805},{2,47422},{3,16959},{4,4013},{5,728},{6,72}}
};

gBox[86] = {
	 -- 宝箱等级
	level =  86,
	 -- 名字
	name =  "86级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  1465,
	 -- 提供经验
	offerExp =  11,
	 -- 升级经验新
	expNew =  1865,
	 -- 提供经验新
	offerExpNew =  11,
	 -- 开出装备等级
	equipmentLevel =  86,
	 -- 装备品质概率提高
	equipmentRate =  1.21,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  12540,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,30805},{2,47422},{3,16959},{4,4013},{5,728},{6,72}}
};

gBox[87] = {
	 -- 宝箱等级
	level =  87,
	 -- 名字
	name =  "87级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  1490,
	 -- 提供经验
	offerExp =  11,
	 -- 升级经验新
	expNew =  1915,
	 -- 提供经验新
	offerExpNew =  11,
	 -- 开出装备等级
	equipmentLevel =  87,
	 -- 装备品质概率提高
	equipmentRate =  1.21,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  12540,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,30805},{2,47422},{3,16959},{4,4013},{5,728},{6,72}}
};

gBox[88] = {
	 -- 宝箱等级
	level =  88,
	 -- 名字
	name =  "88级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  1515,
	 -- 提供经验
	offerExp =  11,
	 -- 升级经验新
	expNew =  1965,
	 -- 提供经验新
	offerExpNew =  11,
	 -- 开出装备等级
	equipmentLevel =  88,
	 -- 装备品质概率提高
	equipmentRate =  1.21,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  12540,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,30805},{2,47422},{3,16959},{4,4013},{5,728},{6,72}}
};

gBox[89] = {
	 -- 宝箱等级
	level =  89,
	 -- 名字
	name =  "89级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  1540,
	 -- 提供经验
	offerExp =  11,
	 -- 升级经验新
	expNew =  2015,
	 -- 提供经验新
	offerExpNew =  11,
	 -- 开出装备等级
	equipmentLevel =  89,
	 -- 装备品质概率提高
	equipmentRate =  1.21,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  12540,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,30805},{2,47422},{3,16959},{4,4013},{5,728},{6,72}}
};

gBox[90] = {
	 -- 宝箱等级
	level =  90,
	 -- 名字
	name =  "90级宝箱",
	 -- 突破材料
	cost =  {{301,8000},{401,190}},
	 -- 突破条件（通过章节）
	condition =  19,
	 -- 升级经验
	exp =  1565,
	 -- 提供经验
	offerExp =  11,
	 -- 升级经验新
	expNew =  2065,
	 -- 提供经验新
	offerExpNew =  11,
	 -- 开出装备等级
	equipmentLevel =  90,
	 -- 装备品质概率提高
	equipmentRate =  1.24,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  15050,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,29852},{2,48035},{3,17221},{4,4077},{5,741},{6,74}}
};

gBox[91] = {
	 -- 宝箱等级
	level =  91,
	 -- 名字
	name =  "91级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  1590,
	 -- 提供经验
	offerExp =  12,
	 -- 升级经验新
	expNew =  2115,
	 -- 提供经验新
	offerExpNew =  12,
	 -- 开出装备等级
	equipmentLevel =  91,
	 -- 装备品质概率提高
	equipmentRate =  1.24,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  15050,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,29852},{2,48035},{3,17221},{4,4077},{5,741},{6,74}}
};

gBox[92] = {
	 -- 宝箱等级
	level =  92,
	 -- 名字
	name =  "92级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  1615,
	 -- 提供经验
	offerExp =  12,
	 -- 升级经验新
	expNew =  2165,
	 -- 提供经验新
	offerExpNew =  12,
	 -- 开出装备等级
	equipmentLevel =  92,
	 -- 装备品质概率提高
	equipmentRate =  1.24,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  15050,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,29852},{2,48035},{3,17221},{4,4077},{5,741},{6,74}}
};

gBox[93] = {
	 -- 宝箱等级
	level =  93,
	 -- 名字
	name =  "93级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  1640,
	 -- 提供经验
	offerExp =  12,
	 -- 升级经验新
	expNew =  2215,
	 -- 提供经验新
	offerExpNew =  12,
	 -- 开出装备等级
	equipmentLevel =  93,
	 -- 装备品质概率提高
	equipmentRate =  1.24,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  15050,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,29852},{2,48035},{3,17221},{4,4077},{5,741},{6,74}}
};

gBox[94] = {
	 -- 宝箱等级
	level =  94,
	 -- 名字
	name =  "94级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  1665,
	 -- 提供经验
	offerExp =  12,
	 -- 升级经验新
	expNew =  2265,
	 -- 提供经验新
	offerExpNew =  12,
	 -- 开出装备等级
	equipmentLevel =  94,
	 -- 装备品质概率提高
	equipmentRate =  1.24,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  15050,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,29852},{2,48035},{3,17221},{4,4077},{5,741},{6,74}}
};

gBox[95] = {
	 -- 宝箱等级
	level =  95,
	 -- 名字
	name =  "95级宝箱",
	 -- 突破材料
	cost =  {{301,11000},{401,200}},
	 -- 突破条件（通过章节）
	condition =  20,
	 -- 升级经验
	exp =  1690,
	 -- 提供经验
	offerExp =  12,
	 -- 升级经验新
	expNew =  2315,
	 -- 提供经验新
	offerExpNew =  12,
	 -- 开出装备等级
	equipmentLevel =  95,
	 -- 装备品质概率提高
	equipmentRate =  1.27,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  18060,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,28900},{2,48647},{3,17482},{4,4142},{5,754},{6,75}}
};

gBox[96] = {
	 -- 宝箱等级
	level =  96,
	 -- 名字
	name =  "96级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  1720,
	 -- 提供经验
	offerExp =  13,
	 -- 升级经验新
	expNew =  2415,
	 -- 提供经验新
	offerExpNew =  13,
	 -- 开出装备等级
	equipmentLevel =  96,
	 -- 装备品质概率提高
	equipmentRate =  1.27,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  18060,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,28900},{2,48647},{3,17482},{4,4142},{5,754},{6,75}}
};

gBox[97] = {
	 -- 宝箱等级
	level =  97,
	 -- 名字
	name =  "97级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  1750,
	 -- 提供经验
	offerExp =  13,
	 -- 升级经验新
	expNew =  2515,
	 -- 提供经验新
	offerExpNew =  13,
	 -- 开出装备等级
	equipmentLevel =  97,
	 -- 装备品质概率提高
	equipmentRate =  1.27,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  18060,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,28900},{2,48647},{3,17482},{4,4142},{5,754},{6,75}}
};

gBox[98] = {
	 -- 宝箱等级
	level =  98,
	 -- 名字
	name =  "98级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  1780,
	 -- 提供经验
	offerExp =  13,
	 -- 升级经验新
	expNew =  2615,
	 -- 提供经验新
	offerExpNew =  13,
	 -- 开出装备等级
	equipmentLevel =  98,
	 -- 装备品质概率提高
	equipmentRate =  1.27,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  18060,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,28900},{2,48647},{3,17482},{4,4142},{5,754},{6,75}}
};

gBox[99] = {
	 -- 宝箱等级
	level =  99,
	 -- 名字
	name =  "99级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  1810,
	 -- 提供经验
	offerExp =  13,
	 -- 升级经验新
	expNew =  2715,
	 -- 提供经验新
	offerExpNew =  13,
	 -- 开出装备等级
	equipmentLevel =  99,
	 -- 装备品质概率提高
	equipmentRate =  1.27,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  18060,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,28900},{2,48647},{3,17482},{4,4142},{5,754},{6,75}}
};

gBox[100] = {
	 -- 宝箱等级
	level =  100,
	 -- 名字
	name =  "100级宝箱",
	 -- 突破材料
	cost =  {{301,14000},{401,210}},
	 -- 突破条件（通过章节）
	condition =  21,
	 -- 升级经验
	exp =  1840,
	 -- 提供经验
	offerExp =  13,
	 -- 升级经验新
	expNew =  2815,
	 -- 提供经验新
	offerExpNew =  13,
	 -- 开出装备等级
	equipmentLevel =  100,
	 -- 装备品质概率提高
	equipmentRate =  1.3,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  21670,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,27947},{2,49259},{3,17743},{4,4207},{5,767},{6,76}}
};

gBox[101] = {
	 -- 宝箱等级
	level =  101,
	 -- 名字
	name =  "101级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  1870,
	 -- 提供经验
	offerExp =  14,
	 -- 升级经验新
	expNew =  3015,
	 -- 提供经验新
	offerExpNew =  14,
	 -- 开出装备等级
	equipmentLevel =  101,
	 -- 装备品质概率提高
	equipmentRate =  1.3,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  21670,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,27947},{2,49259},{3,17743},{4,4207},{5,767},{6,76}}
};

gBox[102] = {
	 -- 宝箱等级
	level =  102,
	 -- 名字
	name =  "102级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  1900,
	 -- 提供经验
	offerExp =  14,
	 -- 升级经验新
	expNew =  3215,
	 -- 提供经验新
	offerExpNew =  14,
	 -- 开出装备等级
	equipmentLevel =  102,
	 -- 装备品质概率提高
	equipmentRate =  1.3,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  21670,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,27947},{2,49259},{3,17743},{4,4207},{5,767},{6,76}}
};

gBox[103] = {
	 -- 宝箱等级
	level =  103,
	 -- 名字
	name =  "103级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  1930,
	 -- 提供经验
	offerExp =  14,
	 -- 升级经验新
	expNew =  3415,
	 -- 提供经验新
	offerExpNew =  14,
	 -- 开出装备等级
	equipmentLevel =  103,
	 -- 装备品质概率提高
	equipmentRate =  1.3,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  21670,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,27947},{2,49259},{3,17743},{4,4207},{5,767},{6,76}}
};

gBox[104] = {
	 -- 宝箱等级
	level =  104,
	 -- 名字
	name =  "104级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  1960,
	 -- 提供经验
	offerExp =  14,
	 -- 升级经验新
	expNew =  3615,
	 -- 提供经验新
	offerExpNew =  14,
	 -- 开出装备等级
	equipmentLevel =  104,
	 -- 装备品质概率提高
	equipmentRate =  1.3,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  21670,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,27947},{2,49259},{3,17743},{4,4207},{5,767},{6,76}}
};

gBox[105] = {
	 -- 宝箱等级
	level =  105,
	 -- 名字
	name =  "105级宝箱",
	 -- 突破材料
	cost =  {{301,17500},{401,220}},
	 -- 突破条件（通过章节）
	condition =  22,
	 -- 升级经验
	exp =  1990,
	 -- 提供经验
	offerExp =  14,
	 -- 升级经验新
	expNew =  3815,
	 -- 提供经验新
	offerExpNew =  14,
	 -- 开出装备等级
	equipmentLevel =  105,
	 -- 装备品质概率提高
	equipmentRate =  1.33,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  26000,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,26995},{2,49871},{3,18004},{4,4272},{5,780},{6,78}}
};

gBox[106] = {
	 -- 宝箱等级
	level =  106,
	 -- 名字
	name =  "106级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  2020,
	 -- 提供经验
	offerExp =  15,
	 -- 升级经验新
	expNew =  4115,
	 -- 提供经验新
	offerExpNew =  15,
	 -- 开出装备等级
	equipmentLevel =  106,
	 -- 装备品质概率提高
	equipmentRate =  1.33,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  26000,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,26995},{2,49871},{3,18004},{4,4272},{5,780},{6,78}}
};

gBox[107] = {
	 -- 宝箱等级
	level =  107,
	 -- 名字
	name =  "107级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  2050,
	 -- 提供经验
	offerExp =  15,
	 -- 升级经验新
	expNew =  4415,
	 -- 提供经验新
	offerExpNew =  15,
	 -- 开出装备等级
	equipmentLevel =  107,
	 -- 装备品质概率提高
	equipmentRate =  1.33,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  26000,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,26995},{2,49871},{3,18004},{4,4272},{5,780},{6,78}}
};

gBox[108] = {
	 -- 宝箱等级
	level =  108,
	 -- 名字
	name =  "108级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  2080,
	 -- 提供经验
	offerExp =  15,
	 -- 升级经验新
	expNew =  4715,
	 -- 提供经验新
	offerExpNew =  15,
	 -- 开出装备等级
	equipmentLevel =  108,
	 -- 装备品质概率提高
	equipmentRate =  1.33,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  26000,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,26995},{2,49871},{3,18004},{4,4272},{5,780},{6,78}}
};

gBox[109] = {
	 -- 宝箱等级
	level =  109,
	 -- 名字
	name =  "109级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  2110,
	 -- 提供经验
	offerExp =  15,
	 -- 升级经验新
	expNew =  5015,
	 -- 提供经验新
	offerExpNew =  15,
	 -- 开出装备等级
	equipmentLevel =  109,
	 -- 装备品质概率提高
	equipmentRate =  1.33,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  26000,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,26995},{2,49871},{3,18004},{4,4272},{5,780},{6,78}}
};

gBox[110] = {
	 -- 宝箱等级
	level =  110,
	 -- 名字
	name =  "110级宝箱",
	 -- 突破材料
	cost =  {{301,22000},{401,230}},
	 -- 突破条件（通过章节）
	condition =  23,
	 -- 升级经验
	exp =  2140,
	 -- 提供经验
	offerExp =  15,
	 -- 升级经验新
	expNew =  5315,
	 -- 提供经验新
	offerExpNew =  15,
	 -- 开出装备等级
	equipmentLevel =  110,
	 -- 装备品质概率提高
	equipmentRate =  1.36,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  31200,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,26042},{2,50483},{3,18265},{4,4337},{5,793},{6,79}}
};

gBox[111] = {
	 -- 宝箱等级
	level =  111,
	 -- 名字
	name =  "111级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  2170,
	 -- 提供经验
	offerExp =  16,
	 -- 升级经验新
	expNew =  5715,
	 -- 提供经验新
	offerExpNew =  16,
	 -- 开出装备等级
	equipmentLevel =  111,
	 -- 装备品质概率提高
	equipmentRate =  1.36,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  31200,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,26042},{2,50483},{3,18265},{4,4337},{5,793},{6,79}}
};

gBox[112] = {
	 -- 宝箱等级
	level =  112,
	 -- 名字
	name =  "112级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  2200,
	 -- 提供经验
	offerExp =  16,
	 -- 升级经验新
	expNew =  6115,
	 -- 提供经验新
	offerExpNew =  16,
	 -- 开出装备等级
	equipmentLevel =  112,
	 -- 装备品质概率提高
	equipmentRate =  1.36,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  31200,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,26042},{2,50483},{3,18265},{4,4337},{5,793},{6,79}}
};

gBox[113] = {
	 -- 宝箱等级
	level =  113,
	 -- 名字
	name =  "113级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  2230,
	 -- 提供经验
	offerExp =  16,
	 -- 升级经验新
	expNew =  6515,
	 -- 提供经验新
	offerExpNew =  16,
	 -- 开出装备等级
	equipmentLevel =  113,
	 -- 装备品质概率提高
	equipmentRate =  1.36,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  31200,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,26042},{2,50483},{3,18265},{4,4337},{5,793},{6,79}}
};

gBox[114] = {
	 -- 宝箱等级
	level =  114,
	 -- 名字
	name =  "114级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  2260,
	 -- 提供经验
	offerExp =  16,
	 -- 升级经验新
	expNew =  6915,
	 -- 提供经验新
	offerExpNew =  16,
	 -- 开出装备等级
	equipmentLevel =  114,
	 -- 装备品质概率提高
	equipmentRate =  1.36,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  31200,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,26042},{2,50483},{3,18265},{4,4337},{5,793},{6,79}}
};

gBox[115] = {
	 -- 宝箱等级
	level =  115,
	 -- 名字
	name =  "115级宝箱",
	 -- 突破材料
	cost =  {{301,26000},{401,240}},
	 -- 突破条件（通过章节）
	condition =  24,
	 -- 升级经验
	exp =  2290,
	 -- 提供经验
	offerExp =  16,
	 -- 升级经验新
	expNew =  7315,
	 -- 提供经验新
	offerExpNew =  16,
	 -- 开出装备等级
	equipmentLevel =  115,
	 -- 装备品质概率提高
	equipmentRate =  1.3900000000000001,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  37440,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,25090},{2,51096},{3,18526},{4,4402},{5,806},{6,80}}
};

gBox[116] = {
	 -- 宝箱等级
	level =  116,
	 -- 名字
	name =  "116级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  2320,
	 -- 提供经验
	offerExp =  17,
	 -- 升级经验新
	expNew =  7815,
	 -- 提供经验新
	offerExpNew =  17,
	 -- 开出装备等级
	equipmentLevel =  116,
	 -- 装备品质概率提高
	equipmentRate =  1.3900000000000001,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  37440,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,25090},{2,51096},{3,18526},{4,4402},{5,806},{6,80}}
};

gBox[117] = {
	 -- 宝箱等级
	level =  117,
	 -- 名字
	name =  "117级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  2350,
	 -- 提供经验
	offerExp =  17,
	 -- 升级经验新
	expNew =  8315,
	 -- 提供经验新
	offerExpNew =  17,
	 -- 开出装备等级
	equipmentLevel =  117,
	 -- 装备品质概率提高
	equipmentRate =  1.3900000000000001,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  37440,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,25090},{2,51096},{3,18526},{4,4402},{5,806},{6,80}}
};

gBox[118] = {
	 -- 宝箱等级
	level =  118,
	 -- 名字
	name =  "118级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  2380,
	 -- 提供经验
	offerExp =  17,
	 -- 升级经验新
	expNew =  8815,
	 -- 提供经验新
	offerExpNew =  17,
	 -- 开出装备等级
	equipmentLevel =  118,
	 -- 装备品质概率提高
	equipmentRate =  1.3900000000000001,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  37440,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,25090},{2,51096},{3,18526},{4,4402},{5,806},{6,80}}
};

gBox[119] = {
	 -- 宝箱等级
	level =  119,
	 -- 名字
	name =  "119级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  2410,
	 -- 提供经验
	offerExp =  17,
	 -- 升级经验新
	expNew =  9315,
	 -- 提供经验新
	offerExpNew =  17,
	 -- 开出装备等级
	equipmentLevel =  119,
	 -- 装备品质概率提高
	equipmentRate =  1.3900000000000001,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  37440,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,25090},{2,51096},{3,18526},{4,4402},{5,806},{6,80}}
};

gBox[120] = {
	 -- 宝箱等级
	level =  120,
	 -- 名字
	name =  "120级宝箱",
	 -- 突破材料
	cost =  {{301,31000},{401,245}},
	 -- 突破条件（通过章节）
	condition =  25,
	 -- 升级经验
	exp =  2440,
	 -- 提供经验
	offerExp =  17,
	 -- 升级经验新
	expNew =  9815,
	 -- 提供经验新
	offerExpNew =  17,
	 -- 开出装备等级
	equipmentLevel =  120,
	 -- 装备品质概率提高
	equipmentRate =  1.4100000000000001,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  45000,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,24455},{2,51504},{3,18700},{4,4445},{5,815},{6,81}}
};

gBox[121] = {
	 -- 宝箱等级
	level =  121,
	 -- 名字
	name =  "121级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  2480,
	 -- 提供经验
	offerExp =  20,
	 -- 升级经验新
	expNew =  10365,
	 -- 提供经验新
	offerExpNew =  20,
	 -- 开出装备等级
	equipmentLevel =  121,
	 -- 装备品质概率提高
	equipmentRate =  1.4100000000000001,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  45000,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,24455},{2,51504},{3,18700},{4,4445},{5,815},{6,81}}
};

gBox[122] = {
	 -- 宝箱等级
	level =  122,
	 -- 名字
	name =  "122级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  2520,
	 -- 提供经验
	offerExp =  20,
	 -- 升级经验新
	expNew =  10915,
	 -- 提供经验新
	offerExpNew =  20,
	 -- 开出装备等级
	equipmentLevel =  122,
	 -- 装备品质概率提高
	equipmentRate =  1.4100000000000001,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  45000,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,24455},{2,51504},{3,18700},{4,4445},{5,815},{6,81}}
};

gBox[123] = {
	 -- 宝箱等级
	level =  123,
	 -- 名字
	name =  "123级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  2560,
	 -- 提供经验
	offerExp =  20,
	 -- 升级经验新
	expNew =  11465,
	 -- 提供经验新
	offerExpNew =  20,
	 -- 开出装备等级
	equipmentLevel =  123,
	 -- 装备品质概率提高
	equipmentRate =  1.4100000000000001,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  45000,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,24455},{2,51504},{3,18700},{4,4445},{5,815},{6,81}}
};

gBox[124] = {
	 -- 宝箱等级
	level =  124,
	 -- 名字
	name =  "124级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  2600,
	 -- 提供经验
	offerExp =  20,
	 -- 升级经验新
	expNew =  12015,
	 -- 提供经验新
	offerExpNew =  20,
	 -- 开出装备等级
	equipmentLevel =  124,
	 -- 装备品质概率提高
	equipmentRate =  1.4100000000000001,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  45000,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,24455},{2,51504},{3,18700},{4,4445},{5,815},{6,81}}
};

gBox[125] = {
	 -- 宝箱等级
	level =  125,
	 -- 名字
	name =  "125级宝箱",
	 -- 突破材料
	cost =  {{301,36000},{401,250}},
	 -- 突破条件（通过章节）
	condition =  26,
	 -- 升级经验
	exp =  2640,
	 -- 提供经验
	offerExp =  20,
	 -- 升级经验新
	expNew =  12565,
	 -- 提供经验新
	offerExpNew =  20,
	 -- 开出装备等级
	equipmentLevel =  125,
	 -- 装备品质概率提高
	equipmentRate =  1.4300000000000002,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  54000,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,23820},{2,51912},{3,18874},{4,4488},{5,824},{6,82}}
};

gBox[126] = {
	 -- 宝箱等级
	level =  126,
	 -- 名字
	name =  "126级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  2680,
	 -- 提供经验
	offerExp =  21,
	 -- 升级经验新
	expNew =  13115,
	 -- 提供经验新
	offerExpNew =  21,
	 -- 开出装备等级
	equipmentLevel =  126,
	 -- 装备品质概率提高
	equipmentRate =  1.4300000000000002,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  54000,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,23820},{2,51912},{3,18874},{4,4488},{5,824},{6,82}}
};

gBox[127] = {
	 -- 宝箱等级
	level =  127,
	 -- 名字
	name =  "127级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  2720,
	 -- 提供经验
	offerExp =  21,
	 -- 升级经验新
	expNew =  13665,
	 -- 提供经验新
	offerExpNew =  21,
	 -- 开出装备等级
	equipmentLevel =  127,
	 -- 装备品质概率提高
	equipmentRate =  1.4300000000000002,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  54000,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,23820},{2,51912},{3,18874},{4,4488},{5,824},{6,82}}
};

gBox[128] = {
	 -- 宝箱等级
	level =  128,
	 -- 名字
	name =  "128级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  2760,
	 -- 提供经验
	offerExp =  21,
	 -- 升级经验新
	expNew =  14215,
	 -- 提供经验新
	offerExpNew =  21,
	 -- 开出装备等级
	equipmentLevel =  128,
	 -- 装备品质概率提高
	equipmentRate =  1.4300000000000002,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  54000,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,23820},{2,51912},{3,18874},{4,4488},{5,824},{6,82}}
};

gBox[129] = {
	 -- 宝箱等级
	level =  129,
	 -- 名字
	name =  "129级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  2800,
	 -- 提供经验
	offerExp =  21,
	 -- 升级经验新
	expNew =  14765,
	 -- 提供经验新
	offerExpNew =  21,
	 -- 开出装备等级
	equipmentLevel =  129,
	 -- 装备品质概率提高
	equipmentRate =  1.4300000000000002,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  54000,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,23820},{2,51912},{3,18874},{4,4488},{5,824},{6,82}}
};

gBox[130] = {
	 -- 宝箱等级
	level =  130,
	 -- 名字
	name =  "130级宝箱",
	 -- 突破材料
	cost =  {{301,40500},{401,255}},
	 -- 突破条件（通过章节）
	condition =  27,
	 -- 升级经验
	exp =  2840,
	 -- 提供经验
	offerExp =  21,
	 -- 升级经验新
	expNew =  15315,
	 -- 提供经验新
	offerExpNew =  21,
	 -- 开出装备等级
	equipmentLevel =  130,
	 -- 装备品质概率提高
	equipmentRate =  1.4500000000000002,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  64700,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,23185},{2,52320},{3,19048},{4,4532},{5,833},{6,83}}
};

gBox[131] = {
	 -- 宝箱等级
	level =  131,
	 -- 名字
	name =  "131级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  2880,
	 -- 提供经验
	offerExp =  22,
	 -- 升级经验新
	expNew =  15865,
	 -- 提供经验新
	offerExpNew =  24,
	 -- 开出装备等级
	equipmentLevel =  131,
	 -- 装备品质概率提高
	equipmentRate =  1.4500000000000002,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  64700,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,23185},{2,52320},{3,19048},{4,4532},{5,833},{6,83}}
};

gBox[132] = {
	 -- 宝箱等级
	level =  132,
	 -- 名字
	name =  "132级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  2920,
	 -- 提供经验
	offerExp =  22,
	 -- 升级经验新
	expNew =  16415,
	 -- 提供经验新
	offerExpNew =  24,
	 -- 开出装备等级
	equipmentLevel =  132,
	 -- 装备品质概率提高
	equipmentRate =  1.4500000000000002,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  64700,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,23185},{2,52320},{3,19048},{4,4532},{5,833},{6,83}}
};

gBox[133] = {
	 -- 宝箱等级
	level =  133,
	 -- 名字
	name =  "133级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  2960,
	 -- 提供经验
	offerExp =  22,
	 -- 升级经验新
	expNew =  16965,
	 -- 提供经验新
	offerExpNew =  24,
	 -- 开出装备等级
	equipmentLevel =  133,
	 -- 装备品质概率提高
	equipmentRate =  1.4500000000000002,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  64700,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,23185},{2,52320},{3,19048},{4,4532},{5,833},{6,83}}
};

gBox[134] = {
	 -- 宝箱等级
	level =  134,
	 -- 名字
	name =  "134级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  3000,
	 -- 提供经验
	offerExp =  22,
	 -- 升级经验新
	expNew =  17515,
	 -- 提供经验新
	offerExpNew =  24,
	 -- 开出装备等级
	equipmentLevel =  134,
	 -- 装备品质概率提高
	equipmentRate =  1.4500000000000002,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  64700,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,23185},{2,52320},{3,19048},{4,4532},{5,833},{6,83}}
};

gBox[135] = {
	 -- 宝箱等级
	level =  135,
	 -- 名字
	name =  "135级宝箱",
	 -- 突破材料
	cost =  {{301,44500},{401,260}},
	 -- 突破条件（通过章节）
	condition =  28,
	 -- 升级经验
	exp =  3040,
	 -- 提供经验
	offerExp =  22,
	 -- 升级经验新
	expNew =  18065,
	 -- 提供经验新
	offerExpNew =  24,
	 -- 开出装备等级
	equipmentLevel =  135,
	 -- 装备品质概率提高
	equipmentRate =  1.4700000000000002,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  77700,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,22550},{2,52728},{3,19222},{4,4575},{5,841},{6,84}}
};

gBox[136] = {
	 -- 宝箱等级
	level =  136,
	 -- 名字
	name =  "136级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  3080,
	 -- 提供经验
	offerExp =  24,
	 -- 升级经验新
	expNew =  18615,
	 -- 提供经验新
	offerExpNew =  28,
	 -- 开出装备等级
	equipmentLevel =  136,
	 -- 装备品质概率提高
	equipmentRate =  1.4700000000000002,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  77700,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,22550},{2,52728},{3,19222},{4,4575},{5,841},{6,84}}
};

gBox[137] = {
	 -- 宝箱等级
	level =  137,
	 -- 名字
	name =  "137级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  3120,
	 -- 提供经验
	offerExp =  24,
	 -- 升级经验新
	expNew =  19165,
	 -- 提供经验新
	offerExpNew =  28,
	 -- 开出装备等级
	equipmentLevel =  137,
	 -- 装备品质概率提高
	equipmentRate =  1.4700000000000002,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  77700,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,22550},{2,52728},{3,19222},{4,4575},{5,841},{6,84}}
};

gBox[138] = {
	 -- 宝箱等级
	level =  138,
	 -- 名字
	name =  "138级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  3160,
	 -- 提供经验
	offerExp =  24,
	 -- 升级经验新
	expNew =  19715,
	 -- 提供经验新
	offerExpNew =  28,
	 -- 开出装备等级
	equipmentLevel =  138,
	 -- 装备品质概率提高
	equipmentRate =  1.4700000000000002,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  77700,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,22550},{2,52728},{3,19222},{4,4575},{5,841},{6,84}}
};

gBox[139] = {
	 -- 宝箱等级
	level =  139,
	 -- 名字
	name =  "139级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  3200,
	 -- 提供经验
	offerExp =  24,
	 -- 升级经验新
	expNew =  20265,
	 -- 提供经验新
	offerExpNew =  28,
	 -- 开出装备等级
	equipmentLevel =  139,
	 -- 装备品质概率提高
	equipmentRate =  1.4700000000000002,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  77700,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,22550},{2,52728},{3,19222},{4,4575},{5,841},{6,84}}
};

gBox[140] = {
	 -- 宝箱等级
	level =  140,
	 -- 名字
	name =  "140级宝箱",
	 -- 突破材料
	cost =  {{301,48000},{401,265}},
	 -- 突破条件（通过章节）
	condition =  29,
	 -- 升级经验
	exp =  3240,
	 -- 提供经验
	offerExp =  24,
	 -- 升级经验新
	expNew =  20815,
	 -- 提供经验新
	offerExpNew =  28,
	 -- 开出装备等级
	equipmentLevel =  140,
	 -- 装备品质概率提高
	equipmentRate =  1.4900000000000002,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  93200,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,21914},{2,53136},{3,19396},{4,4618},{5,850},{6,85}}
};

gBox[141] = {
	 -- 宝箱等级
	level =  141,
	 -- 名字
	name =  "141级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  3280,
	 -- 提供经验
	offerExp =  25,
	 -- 升级经验新
	expNew =  21365,
	 -- 提供经验新
	offerExpNew =  31,
	 -- 开出装备等级
	equipmentLevel =  141,
	 -- 装备品质概率提高
	equipmentRate =  1.4900000000000002,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  93200,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,21914},{2,53136},{3,19396},{4,4618},{5,850},{6,85}}
};

gBox[142] = {
	 -- 宝箱等级
	level =  142,
	 -- 名字
	name =  "142级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  3320,
	 -- 提供经验
	offerExp =  25,
	 -- 升级经验新
	expNew =  21915,
	 -- 提供经验新
	offerExpNew =  31,
	 -- 开出装备等级
	equipmentLevel =  142,
	 -- 装备品质概率提高
	equipmentRate =  1.4900000000000002,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  93200,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,21914},{2,53136},{3,19396},{4,4618},{5,850},{6,85}}
};

gBox[143] = {
	 -- 宝箱等级
	level =  143,
	 -- 名字
	name =  "143级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  3360,
	 -- 提供经验
	offerExp =  25,
	 -- 升级经验新
	expNew =  22465,
	 -- 提供经验新
	offerExpNew =  31,
	 -- 开出装备等级
	equipmentLevel =  143,
	 -- 装备品质概率提高
	equipmentRate =  1.4900000000000002,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  93200,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,21914},{2,53136},{3,19396},{4,4618},{5,850},{6,85}}
};

gBox[144] = {
	 -- 宝箱等级
	level =  144,
	 -- 名字
	name =  "144级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  3400,
	 -- 提供经验
	offerExp =  25,
	 -- 升级经验新
	expNew =  23015,
	 -- 提供经验新
	offerExpNew =  31,
	 -- 开出装备等级
	equipmentLevel =  144,
	 -- 装备品质概率提高
	equipmentRate =  1.4900000000000002,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  93200,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,21914},{2,53136},{3,19396},{4,4618},{5,850},{6,85}}
};

gBox[145] = {
	 -- 宝箱等级
	level =  145,
	 -- 名字
	name =  "145级宝箱",
	 -- 突破材料
	cost =  {{301,51000},{401,270}},
	 -- 突破条件（通过章节）
	condition =  30,
	 -- 升级经验
	exp =  3440,
	 -- 提供经验
	offerExp =  25,
	 -- 升级经验新
	expNew =  23565,
	 -- 提供经验新
	offerExpNew =  31,
	 -- 开出装备等级
	equipmentLevel =  145,
	 -- 装备品质概率提高
	equipmentRate =  1.5100000000000002,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  111800,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,21279},{2,53544},{3,19570},{4,4661},{5,859},{6,85}}
};

gBox[146] = {
	 -- 宝箱等级
	level =  146,
	 -- 名字
	name =  "146级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  3480,
	 -- 提供经验
	offerExp =  25,
	 -- 升级经验新
	expNew =  24115,
	 -- 提供经验新
	offerExpNew =  34,
	 -- 开出装备等级
	equipmentLevel =  146,
	 -- 装备品质概率提高
	equipmentRate =  1.5100000000000002,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  111800,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,21279},{2,53544},{3,19570},{4,4661},{5,859},{6,85}}
};

gBox[147] = {
	 -- 宝箱等级
	level =  147,
	 -- 名字
	name =  "147级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  3520,
	 -- 提供经验
	offerExp =  25,
	 -- 升级经验新
	expNew =  24665,
	 -- 提供经验新
	offerExpNew =  34,
	 -- 开出装备等级
	equipmentLevel =  147,
	 -- 装备品质概率提高
	equipmentRate =  1.5100000000000002,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  111800,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,21279},{2,53544},{3,19570},{4,4661},{5,859},{6,85}}
};

gBox[148] = {
	 -- 宝箱等级
	level =  148,
	 -- 名字
	name =  "148级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  3560,
	 -- 提供经验
	offerExp =  25,
	 -- 升级经验新
	expNew =  25215,
	 -- 提供经验新
	offerExpNew =  34,
	 -- 开出装备等级
	equipmentLevel =  148,
	 -- 装备品质概率提高
	equipmentRate =  1.5100000000000002,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  111800,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,21279},{2,53544},{3,19570},{4,4661},{5,859},{6,85}}
};

gBox[149] = {
	 -- 宝箱等级
	level =  149,
	 -- 名字
	name =  "149级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  3600,
	 -- 提供经验
	offerExp =  25,
	 -- 升级经验新
	expNew =  25765,
	 -- 提供经验新
	offerExpNew =  34,
	 -- 开出装备等级
	equipmentLevel =  149,
	 -- 装备品质概率提高
	equipmentRate =  1.5100000000000002,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  111800,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,21279},{2,53544},{3,19570},{4,4661},{5,859},{6,85}}
};

gBox[150] = {
	 -- 宝箱等级
	level =  150,
	 -- 名字
	name =  "150级宝箱",
	 -- 突破材料
	cost =  {{301,53500},{401,275}},
	 -- 突破条件（通过章节）
	condition =  31,
	 -- 升级经验
	exp =  26315,
	 -- 提供经验
	offerExp =  34,
	 -- 升级经验新
	expNew =  26315,
	 -- 提供经验新
	offerExpNew =  34,
	 -- 开出装备等级
	equipmentLevel =  150,
	 -- 装备品质概率提高
	equipmentRate =  1.5300000000000002,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  134200,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,20644},{2,53953},{3,19744},{4,4705},{5,868},{6,86}}
};

gBox[151] = {
	 -- 宝箱等级
	level =  151,
	 -- 名字
	name =  "151级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  26865,
	 -- 提供经验
	offerExp =  37,
	 -- 升级经验新
	expNew =  26865,
	 -- 提供经验新
	offerExpNew =  37,
	 -- 开出装备等级
	equipmentLevel =  151,
	 -- 装备品质概率提高
	equipmentRate =  1.5300000000000002,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  134200,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,20644},{2,53953},{3,19744},{4,4705},{5,868},{6,86}}
};

gBox[152] = {
	 -- 宝箱等级
	level =  152,
	 -- 名字
	name =  "152级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  27415,
	 -- 提供经验
	offerExp =  37,
	 -- 升级经验新
	expNew =  27415,
	 -- 提供经验新
	offerExpNew =  37,
	 -- 开出装备等级
	equipmentLevel =  152,
	 -- 装备品质概率提高
	equipmentRate =  1.5300000000000002,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  134200,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,20644},{2,53953},{3,19744},{4,4705},{5,868},{6,86}}
};

gBox[153] = {
	 -- 宝箱等级
	level =  153,
	 -- 名字
	name =  "153级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  27965,
	 -- 提供经验
	offerExp =  37,
	 -- 升级经验新
	expNew =  27965,
	 -- 提供经验新
	offerExpNew =  37,
	 -- 开出装备等级
	equipmentLevel =  153,
	 -- 装备品质概率提高
	equipmentRate =  1.5300000000000002,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  134200,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,20644},{2,53953},{3,19744},{4,4705},{5,868},{6,86}}
};

gBox[154] = {
	 -- 宝箱等级
	level =  154,
	 -- 名字
	name =  "154级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  28515,
	 -- 提供经验
	offerExp =  37,
	 -- 升级经验新
	expNew =  28515,
	 -- 提供经验新
	offerExpNew =  37,
	 -- 开出装备等级
	equipmentLevel =  154,
	 -- 装备品质概率提高
	equipmentRate =  1.5300000000000002,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  134200,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,20644},{2,53953},{3,19744},{4,4705},{5,868},{6,86}}
};

gBox[155] = {
	 -- 宝箱等级
	level =  155,
	 -- 名字
	name =  "155级宝箱",
	 -- 突破材料
	cost =  {{301,56000},{401,280}},
	 -- 突破条件（通过章节）
	condition =  32,
	 -- 升级经验
	exp =  29065,
	 -- 提供经验
	offerExp =  37,
	 -- 升级经验新
	expNew =  29065,
	 -- 提供经验新
	offerExpNew =  37,
	 -- 开出装备等级
	equipmentLevel =  155,
	 -- 装备品质概率提高
	equipmentRate =  1.5500000000000003,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  161000,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,20009},{2,54361},{3,19918},{4,4748},{5,876},{6,87}}
};

gBox[156] = {
	 -- 宝箱等级
	level =  156,
	 -- 名字
	name =  "156级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  29615,
	 -- 提供经验
	offerExp =  40,
	 -- 升级经验新
	expNew =  29615,
	 -- 提供经验新
	offerExpNew =  40,
	 -- 开出装备等级
	equipmentLevel =  156,
	 -- 装备品质概率提高
	equipmentRate =  1.5500000000000003,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  161000,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,20009},{2,54361},{3,19918},{4,4748},{5,876},{6,87}}
};

gBox[157] = {
	 -- 宝箱等级
	level =  157,
	 -- 名字
	name =  "157级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  30165,
	 -- 提供经验
	offerExp =  40,
	 -- 升级经验新
	expNew =  30165,
	 -- 提供经验新
	offerExpNew =  40,
	 -- 开出装备等级
	equipmentLevel =  157,
	 -- 装备品质概率提高
	equipmentRate =  1.5500000000000003,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  161000,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,20009},{2,54361},{3,19918},{4,4748},{5,876},{6,87}}
};

gBox[158] = {
	 -- 宝箱等级
	level =  158,
	 -- 名字
	name =  "158级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  30715,
	 -- 提供经验
	offerExp =  40,
	 -- 升级经验新
	expNew =  30715,
	 -- 提供经验新
	offerExpNew =  40,
	 -- 开出装备等级
	equipmentLevel =  158,
	 -- 装备品质概率提高
	equipmentRate =  1.5500000000000003,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  161000,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,20009},{2,54361},{3,19918},{4,4748},{5,876},{6,87}}
};

gBox[159] = {
	 -- 宝箱等级
	level =  159,
	 -- 名字
	name =  "159级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  31265,
	 -- 提供经验
	offerExp =  40,
	 -- 升级经验新
	expNew =  31265,
	 -- 提供经验新
	offerExpNew =  40,
	 -- 开出装备等级
	equipmentLevel =  159,
	 -- 装备品质概率提高
	equipmentRate =  1.5500000000000003,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  161000,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,20009},{2,54361},{3,19918},{4,4748},{5,876},{6,87}}
};

gBox[160] = {
	 -- 宝箱等级
	level =  160,
	 -- 名字
	name =  "160级宝箱",
	 -- 突破材料
	cost =  {{301,57500},{401,285}},
	 -- 突破条件（通过章节）
	condition =  33,
	 -- 升级经验
	exp =  31815,
	 -- 提供经验
	offerExp =  40,
	 -- 升级经验新
	expNew =  31815,
	 -- 提供经验新
	offerExpNew =  40,
	 -- 开出装备等级
	equipmentLevel =  160,
	 -- 装备品质概率提高
	equipmentRate =  1.5700000000000003,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  193200,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,19374},{2,54769},{3,20093},{4,4791},{5,885},{6,88}}
};

gBox[161] = {
	 -- 宝箱等级
	level =  161,
	 -- 名字
	name =  "161级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  32365,
	 -- 提供经验
	offerExp =  44,
	 -- 升级经验新
	expNew =  32365,
	 -- 提供经验新
	offerExpNew =  44,
	 -- 开出装备等级
	equipmentLevel =  161,
	 -- 装备品质概率提高
	equipmentRate =  1.5700000000000003,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  193200,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,19374},{2,54769},{3,20093},{4,4791},{5,885},{6,88}}
};

gBox[162] = {
	 -- 宝箱等级
	level =  162,
	 -- 名字
	name =  "162级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  32915,
	 -- 提供经验
	offerExp =  44,
	 -- 升级经验新
	expNew =  32915,
	 -- 提供经验新
	offerExpNew =  44,
	 -- 开出装备等级
	equipmentLevel =  162,
	 -- 装备品质概率提高
	equipmentRate =  1.5700000000000003,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  193200,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,19374},{2,54769},{3,20093},{4,4791},{5,885},{6,88}}
};

gBox[163] = {
	 -- 宝箱等级
	level =  163,
	 -- 名字
	name =  "163级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  33465,
	 -- 提供经验
	offerExp =  44,
	 -- 升级经验新
	expNew =  33465,
	 -- 提供经验新
	offerExpNew =  44,
	 -- 开出装备等级
	equipmentLevel =  163,
	 -- 装备品质概率提高
	equipmentRate =  1.5700000000000003,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  193200,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,19374},{2,54769},{3,20093},{4,4791},{5,885},{6,88}}
};

gBox[164] = {
	 -- 宝箱等级
	level =  164,
	 -- 名字
	name =  "164级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  34015,
	 -- 提供经验
	offerExp =  44,
	 -- 升级经验新
	expNew =  34015,
	 -- 提供经验新
	offerExpNew =  44,
	 -- 开出装备等级
	equipmentLevel =  164,
	 -- 装备品质概率提高
	equipmentRate =  1.5700000000000003,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  193200,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,19374},{2,54769},{3,20093},{4,4791},{5,885},{6,88}}
};

gBox[165] = {
	 -- 宝箱等级
	level =  165,
	 -- 名字
	name =  "165级宝箱",
	 -- 突破材料
	cost =  {{301,59000},{401,290}},
	 -- 突破条件（通过章节）
	condition =  34,
	 -- 升级经验
	exp =  34565,
	 -- 提供经验
	offerExp =  44,
	 -- 升级经验新
	expNew =  34565,
	 -- 提供经验新
	offerExpNew =  44,
	 -- 开出装备等级
	equipmentLevel =  165,
	 -- 装备品质概率提高
	equipmentRate =  1.5900000000000003,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  231900,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,18739},{2,55177},{3,20267},{4,4834},{5,894},{6,89}}
};

gBox[166] = {
	 -- 宝箱等级
	level =  166,
	 -- 名字
	name =  "166级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  35115,
	 -- 提供经验
	offerExp =  47,
	 -- 升级经验新
	expNew =  35115,
	 -- 提供经验新
	offerExpNew =  47,
	 -- 开出装备等级
	equipmentLevel =  166,
	 -- 装备品质概率提高
	equipmentRate =  1.5900000000000003,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  231900,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,18739},{2,55177},{3,20267},{4,4834},{5,894},{6,89}}
};

gBox[167] = {
	 -- 宝箱等级
	level =  167,
	 -- 名字
	name =  "167级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  35665,
	 -- 提供经验
	offerExp =  47,
	 -- 升级经验新
	expNew =  35665,
	 -- 提供经验新
	offerExpNew =  47,
	 -- 开出装备等级
	equipmentLevel =  167,
	 -- 装备品质概率提高
	equipmentRate =  1.5900000000000003,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  231900,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,18739},{2,55177},{3,20267},{4,4834},{5,894},{6,89}}
};

gBox[168] = {
	 -- 宝箱等级
	level =  168,
	 -- 名字
	name =  "168级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  36215,
	 -- 提供经验
	offerExp =  47,
	 -- 升级经验新
	expNew =  36215,
	 -- 提供经验新
	offerExpNew =  47,
	 -- 开出装备等级
	equipmentLevel =  168,
	 -- 装备品质概率提高
	equipmentRate =  1.5900000000000003,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  231900,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,18739},{2,55177},{3,20267},{4,4834},{5,894},{6,89}}
};

gBox[169] = {
	 -- 宝箱等级
	level =  169,
	 -- 名字
	name =  "169级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  36765,
	 -- 提供经验
	offerExp =  47,
	 -- 升级经验新
	expNew =  36765,
	 -- 提供经验新
	offerExpNew =  47,
	 -- 开出装备等级
	equipmentLevel =  169,
	 -- 装备品质概率提高
	equipmentRate =  1.5900000000000003,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  231900,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,18739},{2,55177},{3,20267},{4,4834},{5,894},{6,89}}
};

gBox[170] = {
	 -- 宝箱等级
	level =  170,
	 -- 名字
	name =  "170级宝箱",
	 -- 突破材料
	cost =  {{301,60000},{401,295}},
	 -- 突破条件（通过章节）
	condition =  35,
	 -- 升级经验
	exp =  37315,
	 -- 提供经验
	offerExp =  47,
	 -- 升级经验新
	expNew =  37315,
	 -- 提供经验新
	offerExpNew =  47,
	 -- 开出装备等级
	equipmentLevel =  170,
	 -- 装备品质概率提高
	equipmentRate =  1.6100000000000003,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  278200,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,18104},{2,55585},{3,20441},{4,4878},{5,903},{6,90}}
};

gBox[171] = {
	 -- 宝箱等级
	level =  171,
	 -- 名字
	name =  "171级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  37915,
	 -- 提供经验
	offerExp =  50,
	 -- 升级经验新
	expNew =  37915,
	 -- 提供经验新
	offerExpNew =  50,
	 -- 开出装备等级
	equipmentLevel =  171,
	 -- 装备品质概率提高
	equipmentRate =  1.6100000000000003,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  278200,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,18104},{2,55585},{3,20441},{4,4878},{5,903},{6,90}}
};

gBox[172] = {
	 -- 宝箱等级
	level =  172,
	 -- 名字
	name =  "172级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  38515,
	 -- 提供经验
	offerExp =  50,
	 -- 升级经验新
	expNew =  38515,
	 -- 提供经验新
	offerExpNew =  50,
	 -- 开出装备等级
	equipmentLevel =  172,
	 -- 装备品质概率提高
	equipmentRate =  1.6100000000000003,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  278200,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,18104},{2,55585},{3,20441},{4,4878},{5,903},{6,90}}
};

gBox[173] = {
	 -- 宝箱等级
	level =  173,
	 -- 名字
	name =  "173级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  39115,
	 -- 提供经验
	offerExp =  50,
	 -- 升级经验新
	expNew =  39115,
	 -- 提供经验新
	offerExpNew =  50,
	 -- 开出装备等级
	equipmentLevel =  173,
	 -- 装备品质概率提高
	equipmentRate =  1.6100000000000003,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  278200,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,18104},{2,55585},{3,20441},{4,4878},{5,903},{6,90}}
};

gBox[174] = {
	 -- 宝箱等级
	level =  174,
	 -- 名字
	name =  "174级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  39715,
	 -- 提供经验
	offerExp =  50,
	 -- 升级经验新
	expNew =  39715,
	 -- 提供经验新
	offerExpNew =  50,
	 -- 开出装备等级
	equipmentLevel =  174,
	 -- 装备品质概率提高
	equipmentRate =  1.6100000000000003,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  278200,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,18104},{2,55585},{3,20441},{4,4878},{5,903},{6,90}}
};

gBox[175] = {
	 -- 宝箱等级
	level =  175,
	 -- 名字
	name =  "175级宝箱",
	 -- 突破材料
	cost =  {{301,61000},{401,300}},
	 -- 突破条件（通过章节）
	condition =  36,
	 -- 升级经验
	exp =  40315,
	 -- 提供经验
	offerExp =  50,
	 -- 升级经验新
	expNew =  40315,
	 -- 提供经验新
	offerExpNew =  50,
	 -- 开出装备等级
	equipmentLevel =  175,
	 -- 装备品质概率提高
	equipmentRate =  1.6300000000000003,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  333900,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,17469},{2,55993},{3,20615},{4,4921},{5,911},{6,91}}
};

gBox[176] = {
	 -- 宝箱等级
	level =  176,
	 -- 名字
	name =  "176级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  40915,
	 -- 提供经验
	offerExp =  50,
	 -- 升级经验新
	expNew =  40915,
	 -- 提供经验新
	offerExpNew =  50,
	 -- 开出装备等级
	equipmentLevel =  176,
	 -- 装备品质概率提高
	equipmentRate =  1.6300000000000003,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  333900,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,17469},{2,55993},{3,20615},{4,4921},{5,911},{6,91}}
};

gBox[177] = {
	 -- 宝箱等级
	level =  177,
	 -- 名字
	name =  "177级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  41515,
	 -- 提供经验
	offerExp =  50,
	 -- 升级经验新
	expNew =  41515,
	 -- 提供经验新
	offerExpNew =  50,
	 -- 开出装备等级
	equipmentLevel =  177,
	 -- 装备品质概率提高
	equipmentRate =  1.6300000000000003,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  333900,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,17469},{2,55993},{3,20615},{4,4921},{5,911},{6,91}}
};

gBox[178] = {
	 -- 宝箱等级
	level =  178,
	 -- 名字
	name =  "178级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  42115,
	 -- 提供经验
	offerExp =  50,
	 -- 升级经验新
	expNew =  42115,
	 -- 提供经验新
	offerExpNew =  50,
	 -- 开出装备等级
	equipmentLevel =  178,
	 -- 装备品质概率提高
	equipmentRate =  1.6300000000000003,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  333900,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,17469},{2,55993},{3,20615},{4,4921},{5,911},{6,91}}
};

gBox[179] = {
	 -- 宝箱等级
	level =  179,
	 -- 名字
	name =  "179级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  42715,
	 -- 提供经验
	offerExp =  50,
	 -- 升级经验新
	expNew =  42715,
	 -- 提供经验新
	offerExpNew =  50,
	 -- 开出装备等级
	equipmentLevel =  179,
	 -- 装备品质概率提高
	equipmentRate =  1.6300000000000003,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  333900,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,17469},{2,55993},{3,20615},{4,4921},{5,911},{6,91}}
};

gBox[180] = {
	 -- 宝箱等级
	level =  180,
	 -- 名字
	name =  "180级宝箱",
	 -- 突破材料
	cost =  {{301,62000},{401,305}},
	 -- 突破条件（通过章节）
	condition =  37,
	 -- 升级经验
	exp =  43315,
	 -- 提供经验
	offerExp =  50,
	 -- 升级经验新
	expNew =  43315,
	 -- 提供经验新
	offerExpNew =  50,
	 -- 开出装备等级
	equipmentLevel =  180,
	 -- 装备品质概率提高
	equipmentRate =  1.6500000000000004,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  400600,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,16834},{2,56401},{3,20789},{4,4964},{5,920},{6,92}}
};

gBox[181] = {
	 -- 宝箱等级
	level =  181,
	 -- 名字
	name =  "181级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  43915,
	 -- 提供经验
	offerExp =  50,
	 -- 升级经验新
	expNew =  43915,
	 -- 提供经验新
	offerExpNew =  50,
	 -- 开出装备等级
	equipmentLevel =  181,
	 -- 装备品质概率提高
	equipmentRate =  1.6500000000000004,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  400600,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,16834},{2,56401},{3,20789},{4,4964},{5,920},{6,92}}
};

gBox[182] = {
	 -- 宝箱等级
	level =  182,
	 -- 名字
	name =  "182级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  44515,
	 -- 提供经验
	offerExp =  50,
	 -- 升级经验新
	expNew =  44515,
	 -- 提供经验新
	offerExpNew =  50,
	 -- 开出装备等级
	equipmentLevel =  182,
	 -- 装备品质概率提高
	equipmentRate =  1.6500000000000004,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  400600,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,16834},{2,56401},{3,20789},{4,4964},{5,920},{6,92}}
};

gBox[183] = {
	 -- 宝箱等级
	level =  183,
	 -- 名字
	name =  "183级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  45115,
	 -- 提供经验
	offerExp =  50,
	 -- 升级经验新
	expNew =  45115,
	 -- 提供经验新
	offerExpNew =  50,
	 -- 开出装备等级
	equipmentLevel =  183,
	 -- 装备品质概率提高
	equipmentRate =  1.6500000000000004,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  400600,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,16834},{2,56401},{3,20789},{4,4964},{5,920},{6,92}}
};

gBox[184] = {
	 -- 宝箱等级
	level =  184,
	 -- 名字
	name =  "184级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  45715,
	 -- 提供经验
	offerExp =  50,
	 -- 升级经验新
	expNew =  45715,
	 -- 提供经验新
	offerExpNew =  50,
	 -- 开出装备等级
	equipmentLevel =  184,
	 -- 装备品质概率提高
	equipmentRate =  1.6500000000000004,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  400600,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,16834},{2,56401},{3,20789},{4,4964},{5,920},{6,92}}
};

gBox[185] = {
	 -- 宝箱等级
	level =  185,
	 -- 名字
	name =  "185级宝箱",
	 -- 突破材料
	cost =  {{301,63000},{401,310}},
	 -- 突破条件（通过章节）
	condition =  38,
	 -- 升级经验
	exp =  46315,
	 -- 提供经验
	offerExp =  50,
	 -- 升级经验新
	expNew =  46315,
	 -- 提供经验新
	offerExpNew =  50,
	 -- 开出装备等级
	equipmentLevel =  185,
	 -- 装备品质概率提高
	equipmentRate =  1.6700000000000004,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  480700,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,16199},{2,56810},{3,20963},{4,5007},{5,929},{6,92}}
};

gBox[186] = {
	 -- 宝箱等级
	level =  186,
	 -- 名字
	name =  "186级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  46915,
	 -- 提供经验
	offerExp =  50,
	 -- 升级经验新
	expNew =  46915,
	 -- 提供经验新
	offerExpNew =  50,
	 -- 开出装备等级
	equipmentLevel =  186,
	 -- 装备品质概率提高
	equipmentRate =  1.6700000000000004,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  480700,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,16199},{2,56810},{3,20963},{4,5007},{5,929},{6,92}}
};

gBox[187] = {
	 -- 宝箱等级
	level =  187,
	 -- 名字
	name =  "187级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  47515,
	 -- 提供经验
	offerExp =  50,
	 -- 升级经验新
	expNew =  47515,
	 -- 提供经验新
	offerExpNew =  50,
	 -- 开出装备等级
	equipmentLevel =  187,
	 -- 装备品质概率提高
	equipmentRate =  1.6700000000000004,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  480700,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,16199},{2,56810},{3,20963},{4,5007},{5,929},{6,92}}
};

gBox[188] = {
	 -- 宝箱等级
	level =  188,
	 -- 名字
	name =  "188级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  48115,
	 -- 提供经验
	offerExp =  50,
	 -- 升级经验新
	expNew =  48115,
	 -- 提供经验新
	offerExpNew =  50,
	 -- 开出装备等级
	equipmentLevel =  188,
	 -- 装备品质概率提高
	equipmentRate =  1.6700000000000004,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  480700,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,16199},{2,56810},{3,20963},{4,5007},{5,929},{6,92}}
};

gBox[189] = {
	 -- 宝箱等级
	level =  189,
	 -- 名字
	name =  "189级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  48715,
	 -- 提供经验
	offerExp =  50,
	 -- 升级经验新
	expNew =  48715,
	 -- 提供经验新
	offerExpNew =  50,
	 -- 开出装备等级
	equipmentLevel =  189,
	 -- 装备品质概率提高
	equipmentRate =  1.6700000000000004,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  480700,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,16199},{2,56810},{3,20963},{4,5007},{5,929},{6,92}}
};

gBox[190] = {
	 -- 宝箱等级
	level =  190,
	 -- 名字
	name =  "190级宝箱",
	 -- 突破材料
	cost =  {{301,65000},{401,315}},
	 -- 突破条件（通过章节）
	condition =  45,
	 -- 升级经验
	exp =  49500,
	 -- 提供经验
	offerExp =  50,
	 -- 升级经验新
	expNew =  49500,
	 -- 提供经验新
	offerExpNew =  50,
	 -- 开出装备等级
	equipmentLevel =  190,
	 -- 装备品质概率提高
	equipmentRate =  1.6900000000000004,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  576900,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,15564},{2,57218},{3,21137},{4,5051},{5,938},{6,93}}
};

gBox[191] = {
	 -- 宝箱等级
	level =  191,
	 -- 名字
	name =  "191级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  50300,
	 -- 提供经验
	offerExp =  50,
	 -- 升级经验新
	expNew =  50300,
	 -- 提供经验新
	offerExpNew =  50,
	 -- 开出装备等级
	equipmentLevel =  191,
	 -- 装备品质概率提高
	equipmentRate =  1.6900000000000004,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  576900,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,15564},{2,57218},{3,21137},{4,5051},{5,938},{6,93}}
};

gBox[192] = {
	 -- 宝箱等级
	level =  192,
	 -- 名字
	name =  "192级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  51100,
	 -- 提供经验
	offerExp =  50,
	 -- 升级经验新
	expNew =  51100,
	 -- 提供经验新
	offerExpNew =  50,
	 -- 开出装备等级
	equipmentLevel =  192,
	 -- 装备品质概率提高
	equipmentRate =  1.6900000000000004,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  576900,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,15564},{2,57218},{3,21137},{4,5051},{5,938},{6,93}}
};

gBox[193] = {
	 -- 宝箱等级
	level =  193,
	 -- 名字
	name =  "193级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  51900,
	 -- 提供经验
	offerExp =  50,
	 -- 升级经验新
	expNew =  51900,
	 -- 提供经验新
	offerExpNew =  50,
	 -- 开出装备等级
	equipmentLevel =  193,
	 -- 装备品质概率提高
	equipmentRate =  1.6900000000000004,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  576900,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,15564},{2,57218},{3,21137},{4,5051},{5,938},{6,93}}
};

gBox[194] = {
	 -- 宝箱等级
	level =  194,
	 -- 名字
	name =  "194级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  52700,
	 -- 提供经验
	offerExp =  50,
	 -- 升级经验新
	expNew =  52700,
	 -- 提供经验新
	offerExpNew =  50,
	 -- 开出装备等级
	equipmentLevel =  194,
	 -- 装备品质概率提高
	equipmentRate =  1.6900000000000004,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  576900,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,15564},{2,57218},{3,21137},{4,5051},{5,938},{6,93}}
};

gBox[195] = {
	 -- 宝箱等级
	level =  195,
	 -- 名字
	name =  "195级宝箱",
	 -- 突破材料
	cost =  {{301,68000},{401,320}},
	 -- 突破条件（通过章节）
	condition =  55,
	 -- 升级经验
	exp =  53500,
	 -- 提供经验
	offerExp =  50,
	 -- 升级经验新
	expNew =  53500,
	 -- 提供经验新
	offerExpNew =  50,
	 -- 开出装备等级
	equipmentLevel =  195,
	 -- 装备品质概率提高
	equipmentRate =  1.7100000000000004,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  692200,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,14929},{2,57626},{3,21311},{4,5094},{5,946},{6,94}}
};

gBox[196] = {
	 -- 宝箱等级
	level =  196,
	 -- 名字
	name =  "196级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  54300,
	 -- 提供经验
	offerExp =  50,
	 -- 升级经验新
	expNew =  54300,
	 -- 提供经验新
	offerExpNew =  50,
	 -- 开出装备等级
	equipmentLevel =  196,
	 -- 装备品质概率提高
	equipmentRate =  1.7100000000000004,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  692200,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,14929},{2,57626},{3,21311},{4,5094},{5,946},{6,94}}
};

gBox[197] = {
	 -- 宝箱等级
	level =  197,
	 -- 名字
	name =  "197级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  55100,
	 -- 提供经验
	offerExp =  50,
	 -- 升级经验新
	expNew =  55100,
	 -- 提供经验新
	offerExpNew =  50,
	 -- 开出装备等级
	equipmentLevel =  197,
	 -- 装备品质概率提高
	equipmentRate =  1.7100000000000004,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  692200,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,14929},{2,57626},{3,21311},{4,5094},{5,946},{6,94}}
};

gBox[198] = {
	 -- 宝箱等级
	level =  198,
	 -- 名字
	name =  "198级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  55900,
	 -- 提供经验
	offerExp =  50,
	 -- 升级经验新
	expNew =  55900,
	 -- 提供经验新
	offerExpNew =  50,
	 -- 开出装备等级
	equipmentLevel =  198,
	 -- 装备品质概率提高
	equipmentRate =  1.7100000000000004,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  692200,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,14929},{2,57626},{3,21311},{4,5094},{5,946},{6,94}}
};

gBox[199] = {
	 -- 宝箱等级
	level =  199,
	 -- 名字
	name =  "199级宝箱",
	 -- 突破材料
	cost =  {},
	 -- 突破条件（通过章节）
	condition =  0,
	 -- 升级经验
	exp =  56700,
	 -- 提供经验
	offerExp =  50,
	 -- 升级经验新
	expNew =  56700,
	 -- 提供经验新
	offerExpNew =  50,
	 -- 开出装备等级
	equipmentLevel =  199,
	 -- 装备品质概率提高
	equipmentRate =  1.7100000000000004,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  692200,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,14929},{2,57626},{3,21311},{4,5094},{5,946},{6,94}}
};

gBox[200] = {
	 -- 宝箱等级
	level =  200,
	 -- 名字
	name =  "200级宝箱",
	 -- 突破材料
	cost =  {{301,70000},{401,325}},
	 -- 突破条件（通过章节）
	condition =  60,
	 -- 升级经验
	exp =  57500,
	 -- 提供经验
	offerExp =  50,
	 -- 升级经验新
	expNew =  57500,
	 -- 提供经验新
	offerExpNew =  50,
	 -- 开出装备等级
	equipmentLevel =  200,
	 -- 装备品质概率提高
	equipmentRate =  1.7300000000000004,
	 -- 宝箱品质权重
	boxQuality =  {{1,5860},{2,3200},{3,800},{4,160},{5,30}},
	 -- 刷新宝箱品质权重
	boxQualityRefresh =  {{4,700},{5,300}},
	 -- 宝箱价格
	price =  830700,
	 -- 装备综合概率显示
	equipmentRateShow =  {{1,14294},{2,58034},{3,21485},{4,5137},{5,955},{6,95}}
};

return gBox
