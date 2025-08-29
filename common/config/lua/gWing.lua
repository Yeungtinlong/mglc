
-- gWing.xlsx 翅膀表
local gWing = {};

-- 数量
gWing.count = 21;

-- key数组
gWing.keys = {101,102,103,104,105,201,202,203,204,205,301,302,303,304,305,306,307,308,401,402,403};




gWing[101] = {
	 -- 键
	key =  101,
	 -- 翅膀名
	name =  "残破之翼",
	 -- 品质
	quality =  1,
	 -- 特效
	effetc =  {"effects/Prefabs/wingAnimation_10101.prefab"},
	 -- 剪影
	bg =  "uiTexture/wing/bg_10101.png",
	 -- 升星对应资源id
	resId =  10101,
	 -- 是否加入寻宝奖池
	addWingBox =  1,
	 -- 获取途径描述
	way =  "",
	 -- 归属套装
	suitId =  1001,
	 -- 基础属性类型
	baseAttributeType =  {12},
	 -- 进阶属性类型
	highAttributeType =  {22,32},
	 -- 特殊属性类型
	specialAttributeType =  12,
	 -- 特殊属性每次加成值
	specialAttributeValue =  5,
	 -- 特殊属性升级次数上限
	specialAttributeUpCount =  {{1,10},{5,20},{10,30},{15,40},{20,50},{25,60},{30,70}},
	 -- 特殊属性升级条件类型
	specialAttributeUpCondition =  59,
	 -- 特殊属性升级条件参数
	specialAttributeUpPara =  1,
	 -- 特殊属性描述
	specialAttributeDesc =  "竞技场每获胜1次，所有英雄物理攻击+5"
};

gWing[102] = {
	 -- 键
	key =  102,
	 -- 翅膀名
	name =  "暗黑火翼",
	 -- 品质
	quality =  1,
	 -- 特效
	effetc =  {"effects/Prefabs/wingAnimation_20101.prefab"},
	 -- 剪影
	bg =  "uiTexture/wing/bg_20101.png",
	 -- 升星对应资源id
	resId =  10102,
	 -- 是否加入寻宝奖池
	addWingBox =  1,
	 -- 获取途径描述
	way =  "",
	 -- 归属套装
	suitId =  1001,
	 -- 基础属性类型
	baseAttributeType =  {13},
	 -- 进阶属性类型
	highAttributeType =  {23,33},
	 -- 特殊属性类型
	specialAttributeType =  13,
	 -- 特殊属性每次加成值
	specialAttributeValue =  5,
	 -- 特殊属性升级次数上限
	specialAttributeUpCount =  {{1,10},{5,20},{10,30},{15,40},{20,50},{25,60},{30,70}},
	 -- 特殊属性升级条件类型
	specialAttributeUpCondition =  72,
	 -- 特殊属性升级条件参数
	specialAttributeUpPara =  1,
	 -- 特殊属性描述
	specialAttributeDesc =  "魔物之地每扫荡1次，所有英雄火焰攻击+5"
};

gWing[103] = {
	 -- 键
	key =  103,
	 -- 翅膀名
	name =  "冰龙蓝翼",
	 -- 品质
	quality =  1,
	 -- 特效
	effetc =  {"effects/Prefabs/wingAnimation_30101.prefab"},
	 -- 剪影
	bg =  "uiTexture/wing/bg_30101.png",
	 -- 升星对应资源id
	resId =  10103,
	 -- 是否加入寻宝奖池
	addWingBox =  1,
	 -- 获取途径描述
	way =  "",
	 -- 归属套装
	suitId =  1001,
	 -- 基础属性类型
	baseAttributeType =  {14},
	 -- 进阶属性类型
	highAttributeType =  {24,34},
	 -- 特殊属性类型
	specialAttributeType =  14,
	 -- 特殊属性每次加成值
	specialAttributeValue =  5,
	 -- 特殊属性升级次数上限
	specialAttributeUpCount =  {{1,10},{5,20},{10,30},{15,40},{20,50},{25,60},{30,70}},
	 -- 特殊属性升级条件类型
	specialAttributeUpCondition =  74,
	 -- 特殊属性升级条件参数
	specialAttributeUpPara =  1,
	 -- 特殊属性描述
	specialAttributeDesc =  "冒险每扫荡1次，所有英雄冰霜攻击+5"
};

gWing[104] = {
	 -- 键
	key =  104,
	 -- 翅膀名
	name =  "剧毒蝶翼",
	 -- 品质
	quality =  1,
	 -- 特效
	effetc =  {"effects/Prefabs/wingAnimation_40101.prefab"},
	 -- 剪影
	bg =  "uiTexture/wing/bg_40101.png",
	 -- 升星对应资源id
	resId =  10104,
	 -- 是否加入寻宝奖池
	addWingBox =  1,
	 -- 获取途径描述
	way =  "",
	 -- 归属套装
	suitId =  1001,
	 -- 基础属性类型
	baseAttributeType =  {15},
	 -- 进阶属性类型
	highAttributeType =  {25,35},
	 -- 特殊属性类型
	specialAttributeType =  15,
	 -- 特殊属性每次加成值
	specialAttributeValue =  5,
	 -- 特殊属性升级次数上限
	specialAttributeUpCount =  {{1,10},{5,20},{10,30},{15,40},{20,50},{25,60},{30,70}},
	 -- 特殊属性升级条件类型
	specialAttributeUpCondition =  61,
	 -- 特殊属性升级条件参数
	specialAttributeUpPara =  1,
	 -- 特殊属性描述
	specialAttributeDesc =  "王座之巅每获胜1次，所有英雄毒素攻击+5"
};

gWing[105] = {
	 -- 键
	key =  105,
	 -- 翅膀名
	name =  "流云之翼",
	 -- 品质
	quality =  1,
	 -- 特效
	effetc =  {"effects/Prefabs/wingAnimation_50101.prefab"},
	 -- 剪影
	bg =  "uiTexture/wing/bg_50101.png",
	 -- 升星对应资源id
	resId =  10105,
	 -- 是否加入寻宝奖池
	addWingBox =  1,
	 -- 获取途径描述
	way =  "",
	 -- 归属套装
	suitId =  1001,
	 -- 基础属性类型
	baseAttributeType =  {1},
	 -- 进阶属性类型
	highAttributeType =  {26,31},
	 -- 特殊属性类型
	specialAttributeType =  1,
	 -- 特殊属性每次加成值
	specialAttributeValue =  50,
	 -- 特殊属性升级次数上限
	specialAttributeUpCount =  {{1,10},{5,20},{10,30},{15,40},{20,50},{25,60},{30,70}},
	 -- 特殊属性升级条件类型
	specialAttributeUpCondition =  76,
	 -- 特殊属性升级条件参数
	specialAttributeUpPara =  1,
	 -- 特殊属性描述
	specialAttributeDesc =  "传奇角斗场每获胜1次，所有英雄生命值+50"
};

gWing[201] = {
	 -- 键
	key =  201,
	 -- 翅膀名
	name =  "邪恶之翼",
	 -- 品质
	quality =  2,
	 -- 特效
	effetc =  {"effects/Prefabs/wingAnimation_10201.prefab"},
	 -- 剪影
	bg =  "uiTexture/wing/bg_10201.png",
	 -- 升星对应资源id
	resId =  10201,
	 -- 是否加入寻宝奖池
	addWingBox =  1,
	 -- 获取途径描述
	way =  "",
	 -- 归属套装
	suitId =  1003,
	 -- 基础属性类型
	baseAttributeType =  {12,1},
	 -- 进阶属性类型
	highAttributeType =  {26,17},
	 -- 特殊属性类型
	specialAttributeType =  12,
	 -- 特殊属性每次加成值
	specialAttributeValue =  20,
	 -- 特殊属性升级次数上限
	specialAttributeUpCount =  {{1,10},{5,20},{10,30},{15,40},{20,50},{25,60},{30,70}},
	 -- 特殊属性升级条件类型
	specialAttributeUpCondition =  59,
	 -- 特殊属性升级条件参数
	specialAttributeUpPara =  1,
	 -- 特殊属性描述
	specialAttributeDesc =  "竞技场每获胜1次，所有英雄物理攻击+20"
};

gWing[202] = {
	 -- 键
	key =  202,
	 -- 翅膀名
	name =  "流火之翼",
	 -- 品质
	quality =  2,
	 -- 特效
	effetc =  {"effects/Prefabs/wingAnimation_20201.prefab"},
	 -- 剪影
	bg =  "uiTexture/wing/bg_20201.png",
	 -- 升星对应资源id
	resId =  10202,
	 -- 是否加入寻宝奖池
	addWingBox =  1,
	 -- 获取途径描述
	way =  "",
	 -- 归属套装
	suitId =  1002,
	 -- 基础属性类型
	baseAttributeType =  {13,1},
	 -- 进阶属性类型
	highAttributeType =  {27,16},
	 -- 特殊属性类型
	specialAttributeType =  13,
	 -- 特殊属性每次加成值
	specialAttributeValue =  20,
	 -- 特殊属性升级次数上限
	specialAttributeUpCount =  {{1,10},{5,20},{10,30},{15,40},{20,50},{25,60},{30,70}},
	 -- 特殊属性升级条件类型
	specialAttributeUpCondition =  41,
	 -- 特殊属性升级条件参数
	specialAttributeUpPara =  1,
	 -- 特殊属性描述
	specialAttributeDesc =  "公会狩猎每挑战1次，所有英雄火焰攻击+20"
};

gWing[203] = {
	 -- 键
	key =  203,
	 -- 翅膀名
	name =  "碎冰之翼",
	 -- 品质
	quality =  2,
	 -- 特效
	effetc =  {"effects/Prefabs/wingAnimation_30201.prefab"},
	 -- 剪影
	bg =  "uiTexture/wing/bg_30201.png",
	 -- 升星对应资源id
	resId =  10203,
	 -- 是否加入寻宝奖池
	addWingBox =  1,
	 -- 获取途径描述
	way =  "",
	 -- 归属套装
	suitId =  1003,
	 -- 基础属性类型
	baseAttributeType =  {14,1},
	 -- 进阶属性类型
	highAttributeType =  {29,19},
	 -- 特殊属性类型
	specialAttributeType =  14,
	 -- 特殊属性每次加成值
	specialAttributeValue =  20,
	 -- 特殊属性升级次数上限
	specialAttributeUpCount =  {{1,10},{5,20},{10,30},{15,40},{20,50},{25,60},{30,70}},
	 -- 特殊属性升级条件类型
	specialAttributeUpCondition =  72,
	 -- 特殊属性升级条件参数
	specialAttributeUpPara =  1,
	 -- 特殊属性描述
	specialAttributeDesc =  "魔物之地每扫荡1次，所有英雄冰霜攻击+20"
};

gWing[204] = {
	 -- 键
	key =  204,
	 -- 翅膀名
	name =  "新生之翼",
	 -- 品质
	quality =  2,
	 -- 特效
	effetc =  {"effects/Prefabs/wingAnimation_40201.prefab"},
	 -- 剪影
	bg =  "uiTexture/wing/bg_40201.png",
	 -- 升星对应资源id
	resId =  10204,
	 -- 是否加入寻宝奖池
	addWingBox =  1,
	 -- 获取途径描述
	way =  "",
	 -- 归属套装
	suitId =  1002,
	 -- 基础属性类型
	baseAttributeType =  {15,1},
	 -- 进阶属性类型
	highAttributeType =  {28,18},
	 -- 特殊属性类型
	specialAttributeType =  15,
	 -- 特殊属性每次加成值
	specialAttributeValue =  20,
	 -- 特殊属性升级次数上限
	specialAttributeUpCount =  {{1,10},{5,20},{10,30},{15,40},{20,50},{25,60},{30,70}},
	 -- 特殊属性升级条件类型
	specialAttributeUpCondition =  73,
	 -- 特殊属性升级条件参数
	specialAttributeUpPara =  1,
	 -- 特殊属性描述
	specialAttributeDesc =  "公会远征每挑战1次，所有英雄毒素攻击+20"
};

gWing[205] = {
	 -- 键
	key =  205,
	 -- 翅膀名
	name =  "虹光之翼",
	 -- 品质
	quality =  2,
	 -- 特效
	effetc =  {"effects/Prefabs/wingAnimation_50201.prefab"},
	 -- 剪影
	bg =  "uiTexture/wing/bg_50201.png",
	 -- 升星对应资源id
	resId =  10205,
	 -- 是否加入寻宝奖池
	addWingBox =  1,
	 -- 获取途径描述
	way =  "",
	 -- 归属套装
	suitId =  1003,
	 -- 基础属性类型
	baseAttributeType =  {1,2},
	 -- 进阶属性类型
	highAttributeType =  {30,26},
	 -- 特殊属性类型
	specialAttributeType =  1,
	 -- 特殊属性每次加成值
	specialAttributeValue =  200,
	 -- 特殊属性升级次数上限
	specialAttributeUpCount =  {{1,10},{5,20},{10,30},{15,40},{20,50},{25,60},{30,70}},
	 -- 特殊属性升级条件类型
	specialAttributeUpCondition =  74,
	 -- 特殊属性升级条件参数
	specialAttributeUpPara =  1,
	 -- 特殊属性描述
	specialAttributeDesc =  "冒险每扫荡1次，所有英雄生命值+200"
};

gWing[301] = {
	 -- 键
	key =  301,
	 -- 翅膀名
	name =  "嗜血骨翼",
	 -- 品质
	quality =  3,
	 -- 特效
	effetc =  {"effects/Prefabs/wingAnimation_10301.prefab"},
	 -- 剪影
	bg =  "uiTexture/wing/bg_10301.png",
	 -- 升星对应资源id
	resId =  10301,
	 -- 是否加入寻宝奖池
	addWingBox =  1,
	 -- 获取途径描述
	way =  "",
	 -- 归属套装
	suitId =  1004,
	 -- 基础属性类型
	baseAttributeType =  {12,1},
	 -- 进阶属性类型
	highAttributeType =  {40,19},
	 -- 特殊属性类型
	specialAttributeType =  12,
	 -- 特殊属性每次加成值
	specialAttributeValue =  50,
	 -- 特殊属性升级次数上限
	specialAttributeUpCount =  {{1,10},{5,20},{10,30},{15,40},{20,50},{25,60},{30,70}},
	 -- 特殊属性升级条件类型
	specialAttributeUpCondition =  33,
	 -- 特殊属性升级条件参数
	specialAttributeUpPara =  1,
	 -- 特殊属性描述
	specialAttributeDesc =  "深渊每挑战1次，所有英雄物理攻击+50"
};

gWing[302] = {
	 -- 键
	key =  302,
	 -- 翅膀名
	name =  "赤焰之翼",
	 -- 品质
	quality =  3,
	 -- 特效
	effetc =  {"effects/Prefabs/wingAnimation_20301.prefab"},
	 -- 剪影
	bg =  "uiTexture/wing/bg_20301.png",
	 -- 升星对应资源id
	resId =  10302,
	 -- 是否加入寻宝奖池
	addWingBox =  1,
	 -- 获取途径描述
	way =  "",
	 -- 归属套装
	suitId =  1005,
	 -- 基础属性类型
	baseAttributeType =  {13,1},
	 -- 进阶属性类型
	highAttributeType =  {41,17},
	 -- 特殊属性类型
	specialAttributeType =  13,
	 -- 特殊属性每次加成值
	specialAttributeValue =  50,
	 -- 特殊属性升级次数上限
	specialAttributeUpCount =  {{1,10},{5,20},{10,30},{15,40},{20,50},{25,60},{30,70}},
	 -- 特殊属性升级条件类型
	specialAttributeUpCondition =  61,
	 -- 特殊属性升级条件参数
	specialAttributeUpPara =  1,
	 -- 特殊属性描述
	specialAttributeDesc =  "王座之巅每获胜1次，所有英雄火焰攻击+50"
};

gWing[303] = {
	 -- 键
	key =  303,
	 -- 翅膀名
	name =  "凛冬蝶翼",
	 -- 品质
	quality =  3,
	 -- 特效
	effetc =  {"effects/Prefabs/wingAnimation_30301.prefab"},
	 -- 剪影
	bg =  "uiTexture/wing/bg_30301.png",
	 -- 升星对应资源id
	resId =  10303,
	 -- 是否加入寻宝奖池
	addWingBox =  1,
	 -- 获取途径描述
	way =  "",
	 -- 归属套装
	suitId =  1005,
	 -- 基础属性类型
	baseAttributeType =  {14,1},
	 -- 进阶属性类型
	highAttributeType =  {42,17},
	 -- 特殊属性类型
	specialAttributeType =  14,
	 -- 特殊属性每次加成值
	specialAttributeValue =  50,
	 -- 特殊属性升级次数上限
	specialAttributeUpCount =  {{1,10},{5,20},{10,30},{15,40},{20,50},{25,60},{30,70}},
	 -- 特殊属性升级条件类型
	specialAttributeUpCondition =  75,
	 -- 特殊属性升级条件参数
	specialAttributeUpPara =  1,
	 -- 特殊属性描述
	specialAttributeDesc =  "神秘首领每挑战1次，所有英雄冰霜攻击+50"
};

gWing[304] = {
	 -- 键
	key =  304,
	 -- 翅膀名
	name =  "古神之翼",
	 -- 品质
	quality =  3,
	 -- 特效
	effetc =  {"effects/Prefabs/wingAnimation_40301.prefab"},
	 -- 剪影
	bg =  "uiTexture/wing/bg_40301.png",
	 -- 升星对应资源id
	resId =  10304,
	 -- 是否加入寻宝奖池
	addWingBox =  1,
	 -- 获取途径描述
	way =  "",
	 -- 归属套装
	suitId =  1005,
	 -- 基础属性类型
	baseAttributeType =  {15,1},
	 -- 进阶属性类型
	highAttributeType =  {43,18},
	 -- 特殊属性类型
	specialAttributeType =  15,
	 -- 特殊属性每次加成值
	specialAttributeValue =  50,
	 -- 特殊属性升级次数上限
	specialAttributeUpCount =  {{1,10},{5,20},{10,30},{15,40},{20,50},{25,60},{30,70}},
	 -- 特殊属性升级条件类型
	specialAttributeUpCondition =  76,
	 -- 特殊属性升级条件参数
	specialAttributeUpPara =  1,
	 -- 特殊属性描述
	specialAttributeDesc =  "传奇角斗场每获胜1次，所有英雄毒素攻击+50"
};

gWing[305] = {
	 -- 键
	key =  305,
	 -- 翅膀名
	name =  "致幻之翼",
	 -- 品质
	quality =  3,
	 -- 特效
	effetc =  {"effects/Prefabs/wingAnimation_50301.prefab"},
	 -- 剪影
	bg =  "uiTexture/wing/bg_50301.png",
	 -- 升星对应资源id
	resId =  10305,
	 -- 是否加入寻宝奖池
	addWingBox =  1,
	 -- 获取途径描述
	way =  "",
	 -- 归属套装
	suitId =  1004,
	 -- 基础属性类型
	baseAttributeType =  {1,2},
	 -- 进阶属性类型
	highAttributeType =  {30,26},
	 -- 特殊属性类型
	specialAttributeType =  1,
	 -- 特殊属性每次加成值
	specialAttributeValue =  500,
	 -- 特殊属性升级次数上限
	specialAttributeUpCount =  {{1,10},{5,20},{10,30},{15,40},{20,50},{25,60},{30,70}},
	 -- 特殊属性升级条件类型
	specialAttributeUpCondition =  77,
	 -- 特殊属性升级条件参数
	specialAttributeUpPara =  1,
	 -- 特殊属性描述
	specialAttributeDesc =  "古神战场每挑战1次，所有英雄生命值+500"
};

gWing[306] = {
	 -- 键
	key =  306,
	 -- 翅膀名
	name =  "熔岩骨翼",
	 -- 品质
	quality =  3,
	 -- 特效
	effetc =  {"effects/Prefabs/wingAnimation_20302.prefab"},
	 -- 剪影
	bg =  "uiTexture/wing/bg_20302.png",
	 -- 升星对应资源id
	resId =  10306,
	 -- 是否加入寻宝奖池
	addWingBox =  1,
	 -- 获取途径描述
	way =  "",
	 -- 归属套装
	suitId =  0,
	 -- 基础属性类型
	baseAttributeType =  {13,1},
	 -- 进阶属性类型
	highAttributeType =  {41,28},
	 -- 特殊属性类型
	specialAttributeType =  13,
	 -- 特殊属性每次加成值
	specialAttributeValue =  50,
	 -- 特殊属性升级次数上限
	specialAttributeUpCount =  {{1,10},{5,20},{10,30},{15,40},{20,50},{25,60},{30,70}},
	 -- 特殊属性升级条件类型
	specialAttributeUpCondition =  41,
	 -- 特殊属性升级条件参数
	specialAttributeUpPara =  1,
	 -- 特殊属性描述
	specialAttributeDesc =  "公会狩猎每挑战1次，所有英雄火焰攻击+50"
};

gWing[307] = {
	 -- 键
	key =  307,
	 -- 翅膀名
	name =  "冰锋之翼",
	 -- 品质
	quality =  3,
	 -- 特效
	effetc =  {"effects/Prefabs/wingAnimation_30302.prefab"},
	 -- 剪影
	bg =  "uiTexture/wing/bg_30302.png",
	 -- 升星对应资源id
	resId =  10307,
	 -- 是否加入寻宝奖池
	addWingBox =  1,
	 -- 获取途径描述
	way =  "",
	 -- 归属套装
	suitId =  0,
	 -- 基础属性类型
	baseAttributeType =  {14,1},
	 -- 进阶属性类型
	highAttributeType =  {42,29},
	 -- 特殊属性类型
	specialAttributeType =  14,
	 -- 特殊属性每次加成值
	specialAttributeValue =  50,
	 -- 特殊属性升级次数上限
	specialAttributeUpCount =  {{1,10},{5,20},{10,30},{15,40},{20,50},{25,60},{30,70}},
	 -- 特殊属性升级条件类型
	specialAttributeUpCondition =  77,
	 -- 特殊属性升级条件参数
	specialAttributeUpPara =  1,
	 -- 特殊属性描述
	specialAttributeDesc =  "古神战场每挑战1次，所有英雄冰霜攻击+50"
};

gWing[308] = {
	 -- 键
	key =  308,
	 -- 翅膀名
	name =  "毒心之翼",
	 -- 品质
	quality =  3,
	 -- 特效
	effetc =  {"effects/Prefabs/wingAnimation_40302.prefab"},
	 -- 剪影
	bg =  "uiTexture/wing/bg_40302.png",
	 -- 升星对应资源id
	resId =  10308,
	 -- 是否加入寻宝奖池
	addWingBox =  1,
	 -- 获取途径描述
	way =  "",
	 -- 归属套装
	suitId =  0,
	 -- 基础属性类型
	baseAttributeType =  {15,1},
	 -- 进阶属性类型
	highAttributeType =  {43,27},
	 -- 特殊属性类型
	specialAttributeType =  15,
	 -- 特殊属性每次加成值
	specialAttributeValue =  50,
	 -- 特殊属性升级次数上限
	specialAttributeUpCount =  {{1,10},{5,20},{10,30},{15,40},{20,50},{25,60},{30,70}},
	 -- 特殊属性升级条件类型
	specialAttributeUpCondition =  75,
	 -- 特殊属性升级条件参数
	specialAttributeUpPara =  1,
	 -- 特殊属性描述
	specialAttributeDesc =  "神秘首领每挑战1次，所有英雄毒素攻击+50"
};

gWing[401] = {
	 -- 键
	key =  401,
	 -- 翅膀名
	name =  "星河玄翼",
	 -- 品质
	quality =  4,
	 -- 特效
	effetc =  {"effects/Prefabs/wingAnimation_50401.prefab"},
	 -- 剪影
	bg =  "uiTexture/wing/bg_50401.png",
	 -- 升星对应资源id
	resId =  10401,
	 -- 是否加入寻宝奖池
	addWingBox =  0,
	 -- 获取途径描述
	way =  "活动获得",
	 -- 归属套装
	suitId =  1006,
	 -- 基础属性类型
	baseAttributeType =  {12,13,14,15},
	 -- 进阶属性类型
	highAttributeType =  {44,49},
	 -- 特殊属性类型
	specialAttributeType =  1,
	 -- 特殊属性每次加成值
	specialAttributeValue =  1000,
	 -- 特殊属性升级次数上限
	specialAttributeUpCount =  {{1,10},{5,20},{10,30},{15,40},{20,50},{25,60},{30,70}},
	 -- 特殊属性升级条件类型
	specialAttributeUpCondition =  59,
	 -- 特殊属性升级条件参数
	specialAttributeUpPara =  1,
	 -- 特殊属性描述
	specialAttributeDesc =  "竞技场每获胜1次，所有英雄生命值+1000"
};

gWing[402] = {
	 -- 键
	key =  402,
	 -- 翅膀名
	name =  "神树古翼",
	 -- 品质
	quality =  4,
	 -- 特效
	effetc =  {"effects/Prefabs/wingAnimation_50402.prefab"},
	 -- 剪影
	bg =  "uiTexture/wing/bg_50402.png",
	 -- 升星对应资源id
	resId =  10402,
	 -- 是否加入寻宝奖池
	addWingBox =  0,
	 -- 获取途径描述
	way =  "活动获得",
	 -- 归属套装
	suitId =  1006,
	 -- 基础属性类型
	baseAttributeType =  {12,13,14,15},
	 -- 进阶属性类型
	highAttributeType =  {30,50},
	 -- 特殊属性类型
	specialAttributeType =  1,
	 -- 特殊属性每次加成值
	specialAttributeValue =  1000,
	 -- 特殊属性升级次数上限
	specialAttributeUpCount =  {{1,10},{5,20},{10,30},{15,40},{20,50},{25,60},{30,70}},
	 -- 特殊属性升级条件类型
	specialAttributeUpCondition =  61,
	 -- 特殊属性升级条件参数
	specialAttributeUpPara =  1,
	 -- 特殊属性描述
	specialAttributeDesc =  "王座之巅每获胜1次，所有英雄生命值+1000"
};

gWing[403] = {
	 -- 键
	key =  403,
	 -- 翅膀名
	name =  "洪荒神翼",
	 -- 品质
	quality =  4,
	 -- 特效
	effetc =  {"effects/Prefabs/wingAnimation_50403.prefab"},
	 -- 剪影
	bg =  "uiTexture/wing/bg_50403.png",
	 -- 升星对应资源id
	resId =  10403,
	 -- 是否加入寻宝奖池
	addWingBox =  0,
	 -- 获取途径描述
	way =  "活动获得",
	 -- 归属套装
	suitId =  0,
	 -- 基础属性类型
	baseAttributeType =  {12,13,14,15},
	 -- 进阶属性类型
	highAttributeType =  {53,54},
	 -- 特殊属性类型
	specialAttributeType =  1,
	 -- 特殊属性每次加成值
	specialAttributeValue =  1000,
	 -- 特殊属性升级次数上限
	specialAttributeUpCount =  {{1,10},{5,20},{10,30},{15,40},{20,50},{25,60},{30,70}},
	 -- 特殊属性升级条件类型
	specialAttributeUpCondition =  76,
	 -- 特殊属性升级条件参数
	specialAttributeUpPara =  1,
	 -- 特殊属性描述
	specialAttributeDesc =  "传奇角斗场每获胜1次，所有英雄生命值+1000"
};

return gWing
