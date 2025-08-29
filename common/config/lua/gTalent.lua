
-- gTalent.xlsx 天赋表
local gTalent = {};

-- 数量
gTalent.count = 110;

-- key数组
gTalent.keys = {101,102,103,104,105,106,107,108,109,110,111,112,113,114,115,116,119,120,121,122,123,124,201,202,203,204,205,206,207,208,209,210,211,212,213,214,215,216,219,220,221,222,223,224,301,302,303,304,305,306,307,308,309,310,311,312,313,314,315,316,319,320,321,322,323,324,401,402,403,404,405,406,407,408,409,410,411,412,413,414,415,416,419,420,421,422,423,424,501,502,503,504,505,506,507,508,509,510,511,512,513,514,515,516,519,520,521,522,523,524};




gTalent[101] = {
	 -- 编号
	id =  101,
	 -- 职业
	professionId =  1,
	 -- 层数
	floor =  1,
	 -- 列数
	column =  2,
	 -- 层数旧
	floorOld =  1,
	 -- 类型
	type =  1,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {1010,1011,1012,1013},
	 -- 技能施放顺序
	order =  1,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {1,2,5,9,12},
	 -- 名字
	name =  "天罚之剑",
	 -- 图标
	icon =  "uiTexture/talent/101.png"
};

gTalent[102] = {
	 -- 编号
	id =  102,
	 -- 职业
	professionId =  1,
	 -- 层数
	floor =  2,
	 -- 列数
	column =  3,
	 -- 层数旧
	floorOld =  1,
	 -- 类型
	type =  1,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {1020,1021,1022,1023},
	 -- 技能施放顺序
	order =  2,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {7,8,12},
	 -- 名字
	name =  "神圣庇护",
	 -- 图标
	icon =  "uiTexture/talent/102.png"
};

gTalent[103] = {
	 -- 编号
	id =  103,
	 -- 职业
	professionId =  1,
	 -- 层数
	floor =  4,
	 -- 列数
	column =  2,
	 -- 层数旧
	floorOld =  3,
	 -- 类型
	type =  1,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {1030,1031,1032,1033},
	 -- 技能施放顺序
	order =  3,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "力量祝福",
	 -- 图标
	icon =  "uiTexture/talent/103.png"
};

gTalent[104] = {
	 -- 编号
	id =  104,
	 -- 职业
	professionId =  1,
	 -- 层数
	floor =  5,
	 -- 列数
	column =  2,
	 -- 层数旧
	floorOld =  4,
	 -- 类型
	type =  1,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {1040,1041,1042,1043},
	 -- 技能施放顺序
	order =  4,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {6,12},
	 -- 名字
	name =  "圣光闪现",
	 -- 图标
	icon =  "uiTexture/talent/104.png"
};

gTalent[105] = {
	 -- 编号
	id =  105,
	 -- 职业
	professionId =  1,
	 -- 层数
	floor =  3,
	 -- 列数
	column =  1,
	 -- 层数旧
	floorOld =  4,
	 -- 类型
	type =  1,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {1050,1051,1052,1053},
	 -- 技能施放顺序
	order =  5,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {1,5,10,12},
	 -- 名字
	name =  "愤怒之锤",
	 -- 图标
	icon =  "uiTexture/talent/105.png"
};

gTalent[106] = {
	 -- 编号
	id =  106,
	 -- 职业
	professionId =  1,
	 -- 层数
	floor =  3,
	 -- 列数
	column =  3,
	 -- 层数旧
	floorOld =  2,
	 -- 类型
	type =  1,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {1060,1061,1062,1063},
	 -- 技能施放顺序
	order =  6,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {2,5,14,8,12},
	 -- 名字
	name =  "神圣震击",
	 -- 图标
	icon =  "uiTexture/talent/106.png"
};

gTalent[107] = {
	 -- 编号
	id =  107,
	 -- 职业
	professionId =  1,
	 -- 层数
	floor =  6,
	 -- 列数
	column =  3,
	 -- 层数旧
	floorOld =  5,
	 -- 类型
	type =  1,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {1070,1071,1072,1073},
	 -- 技能施放顺序
	order =  7,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {2,5,14,12},
	 -- 名字
	name =  "圣火之盾",
	 -- 图标
	icon =  "uiTexture/talent/107.png"
};

gTalent[108] = {
	 -- 编号
	id =  108,
	 -- 职业
	professionId =  1,
	 -- 层数
	floor =  6,
	 -- 列数
	column =  1,
	 -- 层数旧
	floorOld =  6,
	 -- 类型
	type =  1,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {1080,1081,1082,1083},
	 -- 技能施放顺序
	order =  8,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {1,5,9,12},
	 -- 名字
	name =  "正义之剑",
	 -- 图标
	icon =  "uiTexture/talent/108.png"
};

gTalent[109] = {
	 -- 编号
	id =  109,
	 -- 职业
	professionId =  1,
	 -- 层数
	floor =  7,
	 -- 列数
	column =  2,
	 -- 层数旧
	floorOld =  7,
	 -- 类型
	type =  1,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {1090,1091,1092,1093},
	 -- 技能施放顺序
	order =  9,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {1,2,5,10,12},
	 -- 名字
	name =  "神圣风暴",
	 -- 图标
	icon =  "uiTexture/talent/109.png"
};

gTalent[110] = {
	 -- 编号
	id =  110,
	 -- 职业
	professionId =  1,
	 -- 层数
	floor =  7,
	 -- 列数
	column =  1,
	 -- 层数旧
	floorOld =  1,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {1100},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "坚毅",
	 -- 图标
	icon =  "uiTexture/talent/110.png"
};

gTalent[111] = {
	 -- 编号
	id =  111,
	 -- 职业
	professionId =  1,
	 -- 层数
	floor =  7,
	 -- 列数
	column =  3,
	 -- 层数旧
	floorOld =  3,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {1110},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "抵御",
	 -- 图标
	icon =  "uiTexture/talent/111.png"
};

gTalent[112] = {
	 -- 编号
	id =  112,
	 -- 职业
	professionId =  1,
	 -- 层数
	floor =  4,
	 -- 列数
	column =  1,
	 -- 层数旧
	floorOld =  2,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {1120},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "定罪",
	 -- 图标
	icon =  "uiTexture/talent/112.png"
};

gTalent[113] = {
	 -- 编号
	id =  113,
	 -- 职业
	professionId =  1,
	 -- 层数
	floor =  4,
	 -- 列数
	column =  3,
	 -- 层数旧
	floorOld =  6,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {1130},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "防护",
	 -- 图标
	icon =  "uiTexture/talent/113.png"
};

gTalent[114] = {
	 -- 编号
	id =  114,
	 -- 职业
	professionId =  1,
	 -- 层数
	floor =  2,
	 -- 列数
	column =  1,
	 -- 层数旧
	floorOld =  5,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {1140},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "虔诚",
	 -- 图标
	icon =  "uiTexture/talent/114.png"
};

gTalent[115] = {
	 -- 编号
	id =  115,
	 -- 职业
	professionId =  1,
	 -- 层数
	floor =  3,
	 -- 列数
	column =  2,
	 -- 层数旧
	floorOld =  1,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {1150},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "专注",
	 -- 图标
	icon =  "uiTexture/talent/115.png"
};

gTalent[116] = {
	 -- 编号
	id =  116,
	 -- 职业
	professionId =  1,
	 -- 层数
	floor =  8,
	 -- 列数
	column =  2,
	 -- 层数旧
	floorOld =  5,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {1160},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "祝福",
	 -- 图标
	icon =  "uiTexture/talent/116.png"
};

gTalent[119] = {
	 -- 编号
	id =  119,
	 -- 职业
	professionId =  1,
	 -- 层数
	floor =  5,
	 -- 列数
	column =  3,
	 -- 层数旧
	floorOld =  6,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {1190},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {2,5,12},
	 -- 名字
	name =  "惩戒",
	 -- 图标
	icon =  "uiTexture/talent/119.png"
};

gTalent[120] = {
	 -- 编号
	id =  120,
	 -- 职业
	professionId =  1,
	 -- 层数
	floor =  8,
	 -- 列数
	column =  3,
	 -- 层数旧
	floorOld =  7,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {1200},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "守护",
	 -- 图标
	icon =  "uiTexture/talent/120.png"
};

gTalent[121] = {
	 -- 编号
	id =  121,
	 -- 职业
	professionId =  1,
	 -- 层数
	floor =  8,
	 -- 列数
	column =  1,
	 -- 层数旧
	floorOld =  7,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {1210},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {1,5,12},
	 -- 名字
	name =  "判决",
	 -- 图标
	icon =  "uiTexture/talent/121.png"
};

gTalent[122] = {
	 -- 编号
	id =  122,
	 -- 职业
	professionId =  1,
	 -- 层数
	floor =  5,
	 -- 列数
	column =  1,
	 -- 层数旧
	floorOld =  3,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {1220},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {6,12},
	 -- 名字
	name =  "公正",
	 -- 图标
	icon =  "uiTexture/talent/122.png"
};

gTalent[123] = {
	 -- 编号
	id =  123,
	 -- 职业
	professionId =  1,
	 -- 层数
	floor =  6,
	 -- 列数
	column =  2,
	 -- 层数旧
	floorOld =  2,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {1230},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "集中",
	 -- 图标
	icon =  "uiTexture/talent/123.png"
};

gTalent[124] = {
	 -- 编号
	id =  124,
	 -- 职业
	professionId =  1,
	 -- 层数
	floor =  9,
	 -- 列数
	column =  2,
	 -- 层数旧
	floorOld =  4,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {1240},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {5,12},
	 -- 名字
	name =  "震击",
	 -- 图标
	icon =  "uiTexture/talent/124.png"
};

gTalent[201] = {
	 -- 编号
	id =  201,
	 -- 职业
	professionId =  2,
	 -- 层数
	floor =  1,
	 -- 列数
	column =  2,
	 -- 层数旧
	floorOld =  3,
	 -- 类型
	type =  1,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {2010,2011,2012,2013},
	 -- 技能施放顺序
	order =  1,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {2,3,5,10,12},
	 -- 名字
	name =  "奥术冲击",
	 -- 图标
	icon =  "uiTexture/talent/201.png"
};

gTalent[202] = {
	 -- 编号
	id =  202,
	 -- 职业
	professionId =  2,
	 -- 层数
	floor =  2,
	 -- 列数
	column =  3,
	 -- 层数旧
	floorOld =  4,
	 -- 类型
	type =  1,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {2020,2021,2022,2023},
	 -- 技能施放顺序
	order =  2,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {2,7,8,12},
	 -- 名字
	name =  "火焰护体",
	 -- 图标
	icon =  "uiTexture/talent/202.png"
};

gTalent[203] = {
	 -- 编号
	id =  203,
	 -- 职业
	professionId =  2,
	 -- 层数
	floor =  4,
	 -- 列数
	column =  2,
	 -- 层数旧
	floorOld =  6,
	 -- 类型
	type =  1,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {2030,2031,2032,2033},
	 -- 技能施放顺序
	order =  3,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "冷却思维",
	 -- 图标
	icon =  "uiTexture/talent/203.png"
};

gTalent[204] = {
	 -- 编号
	id =  204,
	 -- 职业
	professionId =  2,
	 -- 层数
	floor =  5,
	 -- 列数
	column =  2,
	 -- 层数旧
	floorOld =  2,
	 -- 类型
	type =  1,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {2040,2041,2042,2043},
	 -- 技能施放顺序
	order =  4,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {6,14,12},
	 -- 名字
	name =  "法术缓和",
	 -- 图标
	icon =  "uiTexture/talent/204.png"
};

gTalent[205] = {
	 -- 编号
	id =  205,
	 -- 职业
	professionId =  2,
	 -- 层数
	floor =  3,
	 -- 列数
	column =  3,
	 -- 层数旧
	floorOld =  1,
	 -- 类型
	type =  1,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {2050,2051,2052,2053},
	 -- 技能施放顺序
	order =  5,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {3,5,12},
	 -- 名字
	name =  "寒冰尖刺",
	 -- 图标
	icon =  "uiTexture/talent/205.png"
};

gTalent[206] = {
	 -- 编号
	id =  206,
	 -- 职业
	professionId =  2,
	 -- 层数
	floor =  3,
	 -- 列数
	column =  1,
	 -- 层数旧
	floorOld =  1,
	 -- 类型
	type =  1,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {2060,2061,2062,2063},
	 -- 技能施放顺序
	order =  6,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {2,5,9,12},
	 -- 名字
	name =  "火焰冲击",
	 -- 图标
	icon =  "uiTexture/talent/206.png"
};

gTalent[207] = {
	 -- 编号
	id =  207,
	 -- 职业
	professionId =  2,
	 -- 层数
	floor =  6,
	 -- 列数
	column =  3,
	 -- 层数旧
	floorOld =  5,
	 -- 类型
	type =  1,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {2070,2071,2072,2073},
	 -- 技能施放顺序
	order =  7,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {3,5,14,12},
	 -- 名字
	name =  "冰雪风暴",
	 -- 图标
	icon =  "uiTexture/talent/207.png"
};

gTalent[208] = {
	 -- 编号
	id =  208,
	 -- 职业
	professionId =  2,
	 -- 层数
	floor =  6,
	 -- 列数
	column =  1,
	 -- 层数旧
	floorOld =  4,
	 -- 类型
	type =  1,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {2080,2081,2082,2083},
	 -- 技能施放顺序
	order =  8,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {2,5,12},
	 -- 名字
	name =  "烈焰爆破",
	 -- 图标
	icon =  "uiTexture/talent/208.png"
};

gTalent[209] = {
	 -- 编号
	id =  209,
	 -- 职业
	professionId =  2,
	 -- 层数
	floor =  7,
	 -- 列数
	column =  2,
	 -- 层数旧
	floorOld =  7,
	 -- 类型
	type =  1,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {2090,2091,2092,2093},
	 -- 技能施放顺序
	order =  9,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {2,3,5,12},
	 -- 名字
	name =  "奥术弹幕",
	 -- 图标
	icon =  "uiTexture/talent/209.png"
};

gTalent[210] = {
	 -- 编号
	id =  210,
	 -- 职业
	professionId =  2,
	 -- 层数
	floor =  7,
	 -- 列数
	column =  1,
	 -- 层数旧
	floorOld =  2,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {2100},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "耐热",
	 -- 图标
	icon =  "uiTexture/talent/210.png"
};

gTalent[211] = {
	 -- 编号
	id =  211,
	 -- 职业
	professionId =  2,
	 -- 层数
	floor =  7,
	 -- 列数
	column =  3,
	 -- 层数旧
	floorOld =  6,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {2110},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "耐寒",
	 -- 图标
	icon =  "uiTexture/talent/211.png"
};

gTalent[212] = {
	 -- 编号
	id =  212,
	 -- 职业
	professionId =  2,
	 -- 层数
	floor =  4,
	 -- 列数
	column =  1,
	 -- 层数旧
	floorOld =  3,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {2120},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "爆发",
	 -- 图标
	icon =  "uiTexture/talent/212.png"
};

gTalent[213] = {
	 -- 编号
	id =  213,
	 -- 职业
	professionId =  2,
	 -- 层数
	floor =  2,
	 -- 列数
	column =  1,
	 -- 层数旧
	floorOld =  7,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {2130},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "结界",
	 -- 图标
	icon =  "uiTexture/talent/213.png"
};

gTalent[214] = {
	 -- 编号
	id =  214,
	 -- 职业
	professionId =  2,
	 -- 层数
	floor =  4,
	 -- 列数
	column =  3,
	 -- 层数旧
	floorOld =  5,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {2140},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "清晰",
	 -- 图标
	icon =  "uiTexture/talent/214.png"
};

gTalent[215] = {
	 -- 编号
	id =  215,
	 -- 职业
	professionId =  2,
	 -- 层数
	floor =  3,
	 -- 列数
	column =  2,
	 -- 层数旧
	floorOld =  1,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {2150},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "抵御",
	 -- 图标
	icon =  "uiTexture/talent/215.png"
};

gTalent[216] = {
	 -- 编号
	id =  216,
	 -- 职业
	professionId =  2,
	 -- 层数
	floor =  8,
	 -- 列数
	column =  2,
	 -- 层数旧
	floorOld =  1,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {2160},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "冥想",
	 -- 图标
	icon =  "uiTexture/talent/216.png"
};

gTalent[219] = {
	 -- 编号
	id =  219,
	 -- 职业
	professionId =  2,
	 -- 层数
	floor =  8,
	 -- 列数
	column =  3,
	 -- 层数旧
	floorOld =  2,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {2190},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {3,5,12},
	 -- 名字
	name =  "深寒",
	 -- 图标
	icon =  "uiTexture/talent/219.png"
};

gTalent[220] = {
	 -- 编号
	id =  220,
	 -- 职业
	professionId =  2,
	 -- 层数
	floor =  5,
	 -- 列数
	column =  3,
	 -- 层数旧
	floorOld =  5,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {2200},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {6,12},
	 -- 名字
	name =  "盈能",
	 -- 图标
	icon =  "uiTexture/talent/220.png"
};

gTalent[221] = {
	 -- 编号
	id =  221,
	 -- 职业
	professionId =  2,
	 -- 层数
	floor =  5,
	 -- 列数
	column =  1,
	 -- 层数旧
	floorOld =  4,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {2210},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {2,5,12},
	 -- 名字
	name =  "爆燃",
	 -- 图标
	icon =  "uiTexture/talent/221.png"
};

gTalent[222] = {
	 -- 编号
	id =  222,
	 -- 职业
	professionId =  2,
	 -- 层数
	floor =  8,
	 -- 列数
	column =  1,
	 -- 层数旧
	floorOld =  7,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {2220},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {10,12},
	 -- 名字
	name =  "震荡",
	 -- 图标
	icon =  "uiTexture/talent/222.png"
};

gTalent[223] = {
	 -- 编号
	id =  223,
	 -- 职业
	professionId =  2,
	 -- 层数
	floor =  6,
	 -- 列数
	column =  2,
	 -- 层数旧
	floorOld =  3,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {2230},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "精妙",
	 -- 图标
	icon =  "uiTexture/talent/223.png"
};

gTalent[224] = {
	 -- 编号
	id =  224,
	 -- 职业
	professionId =  2,
	 -- 层数
	floor =  9,
	 -- 列数
	column =  2,
	 -- 层数旧
	floorOld =  6,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {2240},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "潜能 ",
	 -- 图标
	icon =  "uiTexture/talent/224.png"
};

gTalent[301] = {
	 -- 编号
	id =  301,
	 -- 职业
	professionId =  3,
	 -- 层数
	floor =  1,
	 -- 列数
	column =  2,
	 -- 层数旧
	floorOld =  1,
	 -- 类型
	type =  1,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {3010,3011,3012,3013},
	 -- 技能施放顺序
	order =  1,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {3,4,5,10,12},
	 -- 名字
	name =  "锋利之刺",
	 -- 图标
	icon =  "uiTexture/talent/301.png"
};

gTalent[302] = {
	 -- 编号
	id =  302,
	 -- 职业
	professionId =  3,
	 -- 层数
	floor =  2,
	 -- 列数
	column =  3,
	 -- 层数旧
	floorOld =  4,
	 -- 类型
	type =  1,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {3020,3021,3022,3023},
	 -- 技能施放顺序
	order =  2,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {7,11,12},
	 -- 名字
	name =  "绝境之舞",
	 -- 图标
	icon =  "uiTexture/talent/302.png"
};

gTalent[303] = {
	 -- 编号
	id =  303,
	 -- 职业
	professionId =  3,
	 -- 层数
	floor =  4,
	 -- 列数
	column =  2,
	 -- 层数旧
	floorOld =  7,
	 -- 类型
	type =  1,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {3030,3031,3032,3033},
	 -- 技能施放顺序
	order =  3,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "潜能激发",
	 -- 图标
	icon =  "uiTexture/talent/303.png"
};

gTalent[304] = {
	 -- 编号
	id =  304,
	 -- 职业
	professionId =  3,
	 -- 层数
	floor =  5,
	 -- 列数
	column =  2,
	 -- 层数旧
	floorOld =  1,
	 -- 类型
	type =  1,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {3040,3041,3042,3043},
	 -- 技能施放顺序
	order =  4,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "迷惑之雾",
	 -- 图标
	icon =  "uiTexture/talent/304.png"
};

gTalent[305] = {
	 -- 编号
	id =  305,
	 -- 职业
	professionId =  3,
	 -- 层数
	floor =  3,
	 -- 列数
	column =  1,
	 -- 层数旧
	floorOld =  3,
	 -- 类型
	type =  1,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {3050,3051,3052,3053},
	 -- 技能施放顺序
	order =  5,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {3,5,9,12},
	 -- 名字
	name =  "寒冰打击",
	 -- 图标
	icon =  "uiTexture/talent/305.png"
};

gTalent[306] = {
	 -- 编号
	id =  306,
	 -- 职业
	professionId =  3,
	 -- 层数
	floor =  3,
	 -- 列数
	column =  3,
	 -- 层数旧
	floorOld =  5,
	 -- 类型
	type =  1,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {3060,3061,3062,3063},
	 -- 技能施放顺序
	order =  6,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {4,5,14,12},
	 -- 名字
	name =  "速效毒药",
	 -- 图标
	icon =  "uiTexture/talent/306.png"
};

gTalent[307] = {
	 -- 编号
	id =  307,
	 -- 职业
	professionId =  3,
	 -- 层数
	floor =  6,
	 -- 列数
	column =  1,
	 -- 层数旧
	floorOld =  6,
	 -- 类型
	type =  1,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {3070,3071,3072,3073},
	 -- 技能施放顺序
	order =  7,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {3,5,10,12},
	 -- 名字
	name =  "冰霜爆破",
	 -- 图标
	icon =  "uiTexture/talent/307.png"
};

gTalent[308] = {
	 -- 编号
	id =  308,
	 -- 职业
	professionId =  3,
	 -- 层数
	floor =  6,
	 -- 列数
	column =  3,
	 -- 层数旧
	floorOld =  2,
	 -- 类型
	type =  1,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {3080,3081,3082,3083},
	 -- 技能施放顺序
	order =  8,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {4,5,9,12},
	 -- 名字
	name =  "毁灭标记",
	 -- 图标
	icon =  "uiTexture/talent/308.png"
};

gTalent[309] = {
	 -- 编号
	id =  309,
	 -- 职业
	professionId =  3,
	 -- 层数
	floor =  7,
	 -- 列数
	column =  2,
	 -- 层数旧
	floorOld =  4,
	 -- 类型
	type =  1,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {3090,3091,3092,3093},
	 -- 技能施放顺序
	order =  9,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {3,4,5,12},
	 -- 名字
	name =  "暗影剑阵",
	 -- 图标
	icon =  "uiTexture/talent/309.png"
};

gTalent[310] = {
	 -- 编号
	id =  310,
	 -- 职业
	professionId =  3,
	 -- 层数
	floor =  7,
	 -- 列数
	column =  1,
	 -- 层数旧
	floorOld =  1,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {3100},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "夜行",
	 -- 图标
	icon =  "uiTexture/talent/310.png"
};

gTalent[311] = {
	 -- 编号
	id =  311,
	 -- 职业
	professionId =  3,
	 -- 层数
	floor =  7,
	 -- 列数
	column =  3,
	 -- 层数旧
	floorOld =  4,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {3110},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "抵抗",
	 -- 图标
	icon =  "uiTexture/talent/311.png"
};

gTalent[312] = {
	 -- 编号
	id =  312,
	 -- 职业
	professionId =  3,
	 -- 层数
	floor =  4,
	 -- 列数
	column =  3,
	 -- 层数旧
	floorOld =  1,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {3120},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "敏锐",
	 -- 图标
	icon =  "uiTexture/talent/312.png"
};

gTalent[313] = {
	 -- 编号
	id =  313,
	 -- 职业
	professionId =  3,
	 -- 层数
	floor =  4,
	 -- 列数
	column =  1,
	 -- 层数旧
	floorOld =  2,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {3130},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "灵活",
	 -- 图标
	icon =  "uiTexture/talent/313.png"
};

gTalent[314] = {
	 -- 编号
	id =  314,
	 -- 职业
	professionId =  3,
	 -- 层数
	floor =  2,
	 -- 列数
	column =  1,
	 -- 层数旧
	floorOld =  7,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {3140},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "坚忍",
	 -- 图标
	icon =  "uiTexture/talent/314.png"
};

gTalent[315] = {
	 -- 编号
	id =  315,
	 -- 职业
	professionId =  3,
	 -- 层数
	floor =  3,
	 -- 列数
	column =  2,
	 -- 层数旧
	floorOld =  3,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {3150},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "迅捷",
	 -- 图标
	icon =  "uiTexture/talent/315.png"
};

gTalent[316] = {
	 -- 编号
	id =  316,
	 -- 职业
	professionId =  3,
	 -- 层数
	floor =  8,
	 -- 列数
	column =  2,
	 -- 层数旧
	floorOld =  2,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {3160},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "活力",
	 -- 图标
	icon =  "uiTexture/talent/316.png"
};

gTalent[319] = {
	 -- 编号
	id =  319,
	 -- 职业
	professionId =  3,
	 -- 层数
	floor =  8,
	 -- 列数
	column =  1,
	 -- 层数旧
	floorOld =  5,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {3190},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {3,5,12},
	 -- 名字
	name =  "还击",
	 -- 图标
	icon =  "uiTexture/talent/319.png"
};

gTalent[320] = {
	 -- 编号
	id =  320,
	 -- 职业
	professionId =  3,
	 -- 层数
	floor =  5,
	 -- 列数
	column =  1,
	 -- 层数旧
	floorOld =  7,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {3200},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "平衡",
	 -- 图标
	icon =  "uiTexture/talent/320.png"
};

gTalent[321] = {
	 -- 编号
	id =  321,
	 -- 职业
	professionId =  3,
	 -- 层数
	floor =  5,
	 -- 列数
	column =  3,
	 -- 层数旧
	floorOld =  6,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {3210},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "剧毒",
	 -- 图标
	icon =  "uiTexture/talent/321.png"
};

gTalent[322] = {
	 -- 编号
	id =  322,
	 -- 职业
	professionId =  3,
	 -- 层数
	floor =  8,
	 -- 列数
	column =  3,
	 -- 层数旧
	floorOld =  6,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {3220},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {7,12},
	 -- 名字
	name =  "预谋",
	 -- 图标
	icon =  "uiTexture/talent/322.png"
};

gTalent[323] = {
	 -- 编号
	id =  323,
	 -- 职业
	professionId =  3,
	 -- 层数
	floor =  6,
	 -- 列数
	column =  2,
	 -- 层数旧
	floorOld =  5,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {3230},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "冲动",
	 -- 图标
	icon =  "uiTexture/talent/323.png"
};

gTalent[324] = {
	 -- 编号
	id =  324,
	 -- 职业
	professionId =  3,
	 -- 层数
	floor =  9,
	 -- 列数
	column =  2,
	 -- 层数旧
	floorOld =  3,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {3240},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {5,12},
	 -- 名字
	name =  "欺凌",
	 -- 图标
	icon =  "uiTexture/talent/324.png"
};

gTalent[401] = {
	 -- 编号
	id =  401,
	 -- 职业
	professionId =  4,
	 -- 层数
	floor =  1,
	 -- 列数
	column =  2,
	 -- 层数旧
	floorOld =  3,
	 -- 类型
	type =  1,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {4010,4011,4012,4013},
	 -- 技能施放顺序
	order =  1,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {4,1,5,10,12},
	 -- 名字
	name =  "藤蔓突刺",
	 -- 图标
	icon =  "uiTexture/talent/401.png"
};

gTalent[402] = {
	 -- 编号
	id =  402,
	 -- 职业
	professionId =  4,
	 -- 层数
	floor =  2,
	 -- 列数
	column =  3,
	 -- 层数旧
	floorOld =  2,
	 -- 类型
	type =  1,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {4020,4021,4022,4023},
	 -- 技能施放顺序
	order =  2,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {6,8,12},
	 -- 名字
	name =  "快速愈合",
	 -- 图标
	icon =  "uiTexture/talent/402.png"
};

gTalent[403] = {
	 -- 编号
	id =  403,
	 -- 职业
	professionId =  4,
	 -- 层数
	floor =  4,
	 -- 列数
	column =  2,
	 -- 层数旧
	floorOld =  4,
	 -- 类型
	type =  1,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {4030,4031,4032,4033},
	 -- 技能施放顺序
	order =  3,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "凶猛咆哮",
	 -- 图标
	icon =  "uiTexture/talent/403.png"
};

gTalent[404] = {
	 -- 编号
	id =  404,
	 -- 职业
	professionId =  4,
	 -- 层数
	floor =  5,
	 -- 列数
	column =  2,
	 -- 层数旧
	floorOld =  4,
	 -- 类型
	type =  1,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {4040,4041,4042,4043},
	 -- 技能施放顺序
	order =  4,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {6,14,12},
	 -- 名字
	name =  "生命绽放",
	 -- 图标
	icon =  "uiTexture/talent/404.png"
};

gTalent[405] = {
	 -- 编号
	id =  405,
	 -- 职业
	professionId =  4,
	 -- 层数
	floor =  3,
	 -- 列数
	column =  3,
	 -- 层数旧
	floorOld =  1,
	 -- 类型
	type =  1,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {4050,4051,4052,4053},
	 -- 技能施放顺序
	order =  5,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {1,5,8,12},
	 -- 名字
	name =  "野蛮打击",
	 -- 图标
	icon =  "uiTexture/talent/405.png"
};

gTalent[406] = {
	 -- 编号
	id =  406,
	 -- 职业
	professionId =  4,
	 -- 层数
	floor =  3,
	 -- 列数
	column =  1,
	 -- 层数旧
	floorOld =  5,
	 -- 类型
	type =  1,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {4060,4061,4062,4063},
	 -- 技能施放顺序
	order =  6,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {4,5,14,12},
	 -- 名字
	name =  "剧毒荆棘",
	 -- 图标
	icon =  "uiTexture/talent/406.png"
};

gTalent[407] = {
	 -- 编号
	id =  407,
	 -- 职业
	professionId =  4,
	 -- 层数
	floor =  6,
	 -- 列数
	column =  3,
	 -- 层数旧
	floorOld =  6,
	 -- 类型
	type =  1,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {4070,4071,4072,4073},
	 -- 技能施放顺序
	order =  7,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {1,5,10,12},
	 -- 名字
	name =  "蛮力槌击",
	 -- 图标
	icon =  "uiTexture/talent/407.png"
};

gTalent[408] = {
	 -- 编号
	id =  408,
	 -- 职业
	professionId =  4,
	 -- 层数
	floor =  6,
	 -- 列数
	column =  1,
	 -- 层数旧
	floorOld =  1,
	 -- 类型
	type =  1,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {4080,4081,4082,4083},
	 -- 技能施放顺序
	order =  8,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {4,5,8,12},
	 -- 名字
	name =  "狂乱之牙",
	 -- 图标
	icon =  "uiTexture/talent/408.png"
};

gTalent[409] = {
	 -- 编号
	id =  409,
	 -- 职业
	professionId =  4,
	 -- 层数
	floor =  7,
	 -- 列数
	column =  2,
	 -- 层数旧
	floorOld =  7,
	 -- 类型
	type =  1,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {4090,4091,4092,4093},
	 -- 技能施放顺序
	order =  9,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {4,1,5,12},
	 -- 名字
	name =  "藤蔓猛击",
	 -- 图标
	icon =  "uiTexture/talent/409.png"
};

gTalent[410] = {
	 -- 编号
	id =  410,
	 -- 职业
	professionId =  4,
	 -- 层数
	floor =  7,
	 -- 列数
	column =  1,
	 -- 层数旧
	floorOld =  1,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {4100},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "学识",
	 -- 图标
	icon =  "uiTexture/talent/410.png"
};

gTalent[411] = {
	 -- 编号
	id =  411,
	 -- 职业
	professionId =  4,
	 -- 层数
	floor =  7,
	 -- 列数
	column =  3,
	 -- 层数旧
	floorOld =  5,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {4110},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "强韧",
	 -- 图标
	icon =  "uiTexture/talent/411.png"
};

gTalent[412] = {
	 -- 编号
	id =  412,
	 -- 职业
	professionId =  4,
	 -- 层数
	floor =  4,
	 -- 列数
	column =  3,
	 -- 层数旧
	floorOld =  2,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {4120},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "凶暴",
	 -- 图标
	icon =  "uiTexture/talent/412.png"
};

gTalent[413] = {
	 -- 编号
	id =  413,
	 -- 职业
	professionId =  4,
	 -- 层数
	floor =  4,
	 -- 列数
	column =  1,
	 -- 层数旧
	floorOld =  6,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {4130},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "反射",
	 -- 图标
	icon =  "uiTexture/talent/413.png"
};

gTalent[414] = {
	 -- 编号
	id =  414,
	 -- 职业
	professionId =  4,
	 -- 层数
	floor =  2,
	 -- 列数
	column =  1,
	 -- 层数旧
	floorOld =  2,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {4140},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "野性",
	 -- 图标
	icon =  "uiTexture/talent/414.png"
};

gTalent[415] = {
	 -- 编号
	id =  415,
	 -- 职业
	professionId =  4,
	 -- 层数
	floor =  3,
	 -- 列数
	column =  2,
	 -- 层数旧
	floorOld =  1,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {4150},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "凝视",
	 -- 图标
	icon =  "uiTexture/talent/415.png"
};

gTalent[416] = {
	 -- 编号
	id =  416,
	 -- 职业
	professionId =  4,
	 -- 层数
	floor =  8,
	 -- 列数
	column =  2,
	 -- 层数旧
	floorOld =  4,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {4160},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "赐福",
	 -- 图标
	icon =  "uiTexture/talent/416.png"
};

gTalent[419] = {
	 -- 编号
	id =  419,
	 -- 职业
	professionId =  4,
	 -- 层数
	floor =  8,
	 -- 列数
	column =  1,
	 -- 层数旧
	floorOld =  7,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {4190},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {4,5,12},
	 -- 名字
	name =  "荆棘",
	 -- 图标
	icon =  "uiTexture/talent/419.png"
};

gTalent[420] = {
	 -- 编号
	id =  420,
	 -- 职业
	professionId =  4,
	 -- 层数
	floor =  5,
	 -- 列数
	column =  1,
	 -- 层数旧
	floorOld =  3,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {4200},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {9,12},
	 -- 名字
	name =  "感染",
	 -- 图标
	icon =  "uiTexture/talent/420.png"
};

gTalent[421] = {
	 -- 编号
	id =  421,
	 -- 职业
	professionId =  4,
	 -- 层数
	floor =  8,
	 -- 列数
	column =  3,
	 -- 层数旧
	floorOld =  5,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {4210},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {1,5,12},
	 -- 名字
	name =  "利爪",
	 -- 图标
	icon =  "uiTexture/talent/421.png"
};

gTalent[422] = {
	 -- 编号
	id =  422,
	 -- 职业
	professionId =  4,
	 -- 层数
	floor =  5,
	 -- 列数
	column =  3,
	 -- 层数旧
	floorOld =  3,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {4220},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {6,12},
	 -- 名字
	name =  "汲取",
	 -- 图标
	icon =  "uiTexture/talent/422.png"
};

gTalent[423] = {
	 -- 编号
	id =  423,
	 -- 职业
	professionId =  4,
	 -- 层数
	floor =  6,
	 -- 列数
	column =  2,
	 -- 层数旧
	floorOld =  7,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {4230},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "强壮",
	 -- 图标
	icon =  "uiTexture/talent/423.png"
};

gTalent[424] = {
	 -- 编号
	id =  424,
	 -- 职业
	professionId =  4,
	 -- 层数
	floor =  9,
	 -- 列数
	column =  2,
	 -- 层数旧
	floorOld =  7,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {4240},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "生机",
	 -- 图标
	icon =  "uiTexture/talent/424.png"
};

gTalent[501] = {
	 -- 编号
	id =  501,
	 -- 职业
	professionId =  5,
	 -- 层数
	floor =  3,
	 -- 列数
	column =  1,
	 -- 层数旧
	floorOld =  1,
	 -- 类型
	type =  1,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {5010,5011,5012,5013},
	 -- 技能施放顺序
	order =  5,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {3,4,5,10,12},
	 -- 名字
	name =  "猎人印记",
	 -- 图标
	icon =  "uiTexture/talent/501.png"
};

gTalent[502] = {
	 -- 编号
	id =  502,
	 -- 职业
	professionId =  5,
	 -- 层数
	floor =  6,
	 -- 列数
	column =  1,
	 -- 层数旧
	floorOld =  4,
	 -- 类型
	type =  1,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {5020,5021,5022,5023},
	 -- 技能施放顺序
	order =  7,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {7,11,12},
	 -- 名字
	name =  "箭雨射击",
	 -- 图标
	icon =  "uiTexture/talent/502.png"
};

gTalent[503] = {
	 -- 编号
	id =  503,
	 -- 职业
	professionId =  5,
	 -- 层数
	floor =  3,
	 -- 列数
	column =  3,
	 -- 层数旧
	floorOld =  7,
	 -- 类型
	type =  1,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {5030,5031,5032,5033},
	 -- 技能施放顺序
	order =  6,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "寒冰巨箭",
	 -- 图标
	icon =  "uiTexture/talent/503.png"
};

gTalent[504] = {
	 -- 编号
	id =  504,
	 -- 职业
	professionId =  5,
	 -- 层数
	floor =  6,
	 -- 列数
	column =  3,
	 -- 层数旧
	floorOld =  1,
	 -- 类型
	type =  1,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {5040,5041,5042,5043},
	 -- 技能施放顺序
	order =  8,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "冰霜陷阱",
	 -- 图标
	icon =  "uiTexture/talent/504.png"
};

gTalent[505] = {
	 -- 编号
	id =  505,
	 -- 职业
	professionId =  5,
	 -- 层数
	floor =  1,
	 -- 列数
	column =  2,
	 -- 层数旧
	floorOld =  3,
	 -- 类型
	type =  1,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {5050,5051,5052,5053},
	 -- 技能施放顺序
	order =  1,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {3,5,9,12},
	 -- 名字
	name =  "穿刺射击",
	 -- 图标
	icon =  "uiTexture/talent/505.png"
};

gTalent[506] = {
	 -- 编号
	id =  506,
	 -- 职业
	professionId =  5,
	 -- 层数
	floor =  7,
	 -- 列数
	column =  2,
	 -- 层数旧
	floorOld =  5,
	 -- 类型
	type =  1,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {5060,5061,5062,5063},
	 -- 技能施放顺序
	order =  9,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {4,5,14,12},
	 -- 名字
	name =  "召唤野兽",
	 -- 图标
	icon =  "uiTexture/talent/506.png"
};

gTalent[507] = {
	 -- 编号
	id =  507,
	 -- 职业
	professionId =  5,
	 -- 层数
	floor =  2,
	 -- 列数
	column =  3,
	 -- 层数旧
	floorOld =  6,
	 -- 类型
	type =  1,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {5070,5071,5072,5073},
	 -- 技能施放顺序
	order =  2,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {3,5,10,12},
	 -- 名字
	name =  "寒冰之墙",
	 -- 图标
	icon =  "uiTexture/talent/507.png"
};

gTalent[508] = {
	 -- 编号
	id =  508,
	 -- 职业
	professionId =  5,
	 -- 层数
	floor =  5,
	 -- 列数
	column =  2,
	 -- 层数旧
	floorOld =  2,
	 -- 类型
	type =  1,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {5080,5081,5082,5083},
	 -- 技能施放顺序
	order =  4,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {4,5,9,12},
	 -- 名字
	name =  "冰霜治愈",
	 -- 图标
	icon =  "uiTexture/talent/508.png"
};

gTalent[509] = {
	 -- 编号
	id =  509,
	 -- 职业
	professionId =  5,
	 -- 层数
	floor =  4,
	 -- 列数
	column =  2,
	 -- 层数旧
	floorOld =  4,
	 -- 类型
	type =  1,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {5090,5091,5092,5093},
	 -- 技能施放顺序
	order =  3,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {3,4,5,12},
	 -- 名字
	name =  "鹰之视野",
	 -- 图标
	icon =  "uiTexture/talent/509.png"
};

gTalent[510] = {
	 -- 编号
	id =  510,
	 -- 职业
	professionId =  5,
	 -- 层数
	floor =  7,
	 -- 列数
	column =  1,
	 -- 层数旧
	floorOld =  1,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {5100},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "守护",
	 -- 图标
	icon =  "uiTexture/talent/510.png"
};

gTalent[511] = {
	 -- 编号
	id =  511,
	 -- 职业
	professionId =  5,
	 -- 层数
	floor =  7,
	 -- 列数
	column =  3,
	 -- 层数旧
	floorOld =  4,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {5110},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "御寒",
	 -- 图标
	icon =  "uiTexture/talent/511.png"
};

gTalent[512] = {
	 -- 编号
	id =  512,
	 -- 职业
	professionId =  5,
	 -- 层数
	floor =  4,
	 -- 列数
	column =  1,
	 -- 层数旧
	floorOld =  1,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {5120},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "逃脱",
	 -- 图标
	icon =  "uiTexture/talent/512.png"
};

gTalent[513] = {
	 -- 编号
	id =  513,
	 -- 职业
	professionId =  5,
	 -- 层数
	floor =  4,
	 -- 列数
	column =  3,
	 -- 层数旧
	floorOld =  2,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {5130},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "撕咬",
	 -- 图标
	icon =  "uiTexture/talent/513.png"
};

gTalent[514] = {
	 -- 编号
	id =  514,
	 -- 职业
	professionId =  5,
	 -- 层数
	floor =  2,
	 -- 列数
	column =  1,
	 -- 层数旧
	floorOld =  7,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {5140},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "驯服",
	 -- 图标
	icon =  "uiTexture/talent/514.png"
};

gTalent[515] = {
	 -- 编号
	id =  515,
	 -- 职业
	professionId =  5,
	 -- 层数
	floor =  3,
	 -- 列数
	column =  2,
	 -- 层数旧
	floorOld =  3,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {5150},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "乱射",
	 -- 图标
	icon =  "uiTexture/talent/515.png"
};

gTalent[516] = {
	 -- 编号
	id =  516,
	 -- 职业
	professionId =  5,
	 -- 层数
	floor =  8,
	 -- 列数
	column =  2,
	 -- 层数旧
	floorOld =  2,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {5160},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "平静",
	 -- 图标
	icon =  "uiTexture/talent/516.png"
};

gTalent[519] = {
	 -- 编号
	id =  519,
	 -- 职业
	professionId =  5,
	 -- 层数
	floor =  8,
	 -- 列数
	column =  1,
	 -- 层数旧
	floorOld =  5,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {5190},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {3,5,12},
	 -- 名字
	name =  "追踪",
	 -- 图标
	icon =  "uiTexture/talent/517.png"
};

gTalent[520] = {
	 -- 编号
	id =  520,
	 -- 职业
	professionId =  5,
	 -- 层数
	floor =  5,
	 -- 列数
	column =  1,
	 -- 层数旧
	floorOld =  7,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {5200},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "疗伤",
	 -- 图标
	icon =  "uiTexture/talent/518.png"
};

gTalent[521] = {
	 -- 编号
	id =  521,
	 -- 职业
	professionId =  5,
	 -- 层数
	floor =  5,
	 -- 列数
	column =  3,
	 -- 层数旧
	floorOld =  6,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {5210},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "黑箭",
	 -- 图标
	icon =  "uiTexture/talent/519.png"
};

gTalent[522] = {
	 -- 编号
	id =  522,
	 -- 职业
	professionId =  5,
	 -- 层数
	floor =  8,
	 -- 列数
	column =  3,
	 -- 层数旧
	floorOld =  6,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {5220},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {7,12},
	 -- 名字
	name =  "复生",
	 -- 图标
	icon =  "uiTexture/talent/520.png"
};

gTalent[523] = {
	 -- 编号
	id =  523,
	 -- 职业
	professionId =  5,
	 -- 层数
	floor =  6,
	 -- 列数
	column =  2,
	 -- 层数旧
	floorOld =  5,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {5230},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {8,12},
	 -- 名字
	name =  "鹰眼",
	 -- 图标
	icon =  "uiTexture/talent/521.png"
};

gTalent[524] = {
	 -- 编号
	id =  524,
	 -- 职业
	professionId =  5,
	 -- 层数
	floor =  9,
	 -- 列数
	column =  2,
	 -- 层数旧
	floorOld =  3,
	 -- 类型
	type =  2,
	 -- 加点等级
	level =  5,
	 -- 等级上限
	maxLevel =  9,
	 -- 技能组
	skillArr =  {5240},
	 -- 技能施放顺序
	order =  0,
	 -- 连接技能
	link =  0,
	 -- 天赋标签
	label =  {5,12},
	 -- 名字
	name =  "追击",
	 -- 图标
	icon =  "uiTexture/talent/522.png"
};

return gTalent
