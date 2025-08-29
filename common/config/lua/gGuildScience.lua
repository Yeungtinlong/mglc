
-- gGuildScience.xlsx 公会科技表
local gGuildScience = {};

-- 数量
gGuildScience.count = 70;

-- key数组
gGuildScience.keys = {102,101,103,104,105,106,107,108,109,110,111,112,113,114,202,201,203,204,205,206,207,208,209,210,211,212,213,214,302,301,303,304,305,306,307,308,309,310,311,312,313,314,402,401,403,404,405,406,407,408,409,410,411,412,413,414,502,501,503,504,505,506,507,508,509,510,511,512,513,514};




gGuildScience[102] = {
	 -- 编号
	id =  102,
	 -- 生效职业
	profession =  1,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  3,
	 -- 列
	column =  1,
	 -- 前置节点
	frontNode =  {101},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "正义",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/physics_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/physics_0.png"
};

gGuildScience[101] = {
	 -- 编号
	id =  101,
	 -- 生效职业
	profession =  1,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  1,
	 -- 列
	column =  2,
	 -- 前置节点
	frontNode =  {},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "圣光",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/hp_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/hp_0.png"
};

gGuildScience[103] = {
	 -- 编号
	id =  103,
	 -- 生效职业
	profession =  1,
	 -- 节点类型
	type =  2,
	 -- 层
	floor =  5,
	 -- 列
	column =  2,
	 -- 前置节点
	frontNode =  {107},
	 -- 节点总等级
	level =  3,
	 -- 名称
	name =  "勇气赞歌",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/shield_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/shield_0.png"
};

gGuildScience[104] = {
	 -- 编号
	id =  104,
	 -- 生效职业
	profession =  1,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  3,
	 -- 列
	column =  3,
	 -- 前置节点
	frontNode =  {101},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "纯净",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/fire_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/fire_0.png"
};

gGuildScience[105] = {
	 -- 编号
	id =  105,
	 -- 生效职业
	profession =  1,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  6,
	 -- 列
	column =  1,
	 -- 前置节点
	frontNode =  {106},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "审判",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/def_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/def_0.png"
};

gGuildScience[106] = {
	 -- 编号
	id =  106,
	 -- 生效职业
	profession =  1,
	 -- 节点类型
	type =  2,
	 -- 层
	floor =  5,
	 -- 列
	column =  1,
	 -- 前置节点
	frontNode =  {111},
	 -- 节点总等级
	level =  3,
	 -- 名称
	name =  "虔诚光环",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/mp_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/mp_0.png"
};

gGuildScience[107] = {
	 -- 编号
	id =  107,
	 -- 生效职业
	profession =  1,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  3,
	 -- 列
	column =  2,
	 -- 前置节点
	frontNode =  {101},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "预知",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/def_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/def_0.png"
};

gGuildScience[108] = {
	 -- 编号
	id =  108,
	 -- 生效职业
	profession =  1,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  6,
	 -- 列
	column =  3,
	 -- 前置节点
	frontNode =  {109},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "祝福",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/def_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/def_0.png"
};

gGuildScience[109] = {
	 -- 编号
	id =  109,
	 -- 生效职业
	profession =  1,
	 -- 节点类型
	type =  2,
	 -- 层
	floor =  5,
	 -- 列
	column =  3,
	 -- 前置节点
	frontNode =  {112},
	 -- 节点总等级
	level =  3,
	 -- 名称
	name =  "十字圣印",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/fire_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/fire_0.png"
};

gGuildScience[110] = {
	 -- 编号
	id =  110,
	 -- 生效职业
	profession =  1,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  7,
	 -- 列
	column =  2,
	 -- 前置节点
	frontNode =  {103},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "制裁",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/shield_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/shield_0.png"
};

gGuildScience[111] = {
	 -- 编号
	id =  111,
	 -- 生效职业
	profession =  1,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  4,
	 -- 列
	column =  1,
	 -- 前置节点
	frontNode =  {102},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "自由",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/crit_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/crit_0.png"
};

gGuildScience[112] = {
	 -- 编号
	id =  112,
	 -- 生效职业
	profession =  1,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  4,
	 -- 列
	column =  3,
	 -- 前置节点
	frontNode =  {104},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "忏悔",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/parry_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/parry_0.png"
};

gGuildScience[113] = {
	 -- 编号
	id =  113,
	 -- 生效职业
	profession =  1,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  7,
	 -- 列
	column =  1,
	 -- 前置节点
	frontNode =  {105},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "感知",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/crit_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/crit_0.png"
};

gGuildScience[114] = {
	 -- 编号
	id =  114,
	 -- 生效职业
	profession =  1,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  7,
	 -- 列
	column =  3,
	 -- 前置节点
	frontNode =  {108},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "救赎",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/fire_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/fire_0.png"
};

gGuildScience[202] = {
	 -- 编号
	id =  202,
	 -- 生效职业
	profession =  2,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  3,
	 -- 列
	column =  1,
	 -- 前置节点
	frontNode =  {201},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "燃烧",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/fire_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/fire_0.png"
};

gGuildScience[201] = {
	 -- 编号
	id =  201,
	 -- 生效职业
	profession =  2,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  1,
	 -- 列
	column =  2,
	 -- 前置节点
	frontNode =  {},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "净化",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/mp_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/mp_0.png"
};

gGuildScience[203] = {
	 -- 编号
	id =  203,
	 -- 生效职业
	profession =  2,
	 -- 节点类型
	type =  2,
	 -- 层
	floor =  5,
	 -- 列
	column =  2,
	 -- 前置节点
	frontNode =  {207},
	 -- 节点总等级
	level =  3,
	 -- 名称
	name =  "时间奥义",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/cd_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/cd_0.png"
};

gGuildScience[204] = {
	 -- 编号
	id =  204,
	 -- 生效职业
	profession =  2,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  3,
	 -- 列
	column =  3,
	 -- 前置节点
	frontNode =  {201},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "冰冻",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/ice_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/ice_0.png"
};

gGuildScience[205] = {
	 -- 编号
	id =  205,
	 -- 生效职业
	profession =  2,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  6,
	 -- 列
	column =  1,
	 -- 前置节点
	frontNode =  {206},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "永恒",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/def_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/def_0.png"
};

gGuildScience[206] = {
	 -- 编号
	id =  206,
	 -- 生效职业
	profession =  2,
	 -- 节点类型
	type =  2,
	 -- 层
	floor =  5,
	 -- 列
	column =  1,
	 -- 前置节点
	frontNode =  {211},
	 -- 节点总等级
	level =  3,
	 -- 名称
	name =  "禁忌之怒",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/fire_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/fire_0.png"
};

gGuildScience[207] = {
	 -- 编号
	id =  207,
	 -- 生效职业
	profession =  2,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  3,
	 -- 列
	column =  2,
	 -- 前置节点
	frontNode =  {201},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "助燃",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/crit_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/crit_0.png"
};

gGuildScience[208] = {
	 -- 编号
	id =  208,
	 -- 生效职业
	profession =  2,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  6,
	 -- 列
	column =  3,
	 -- 前置节点
	frontNode =  {209},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "恒温",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/def_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/def_0.png"
};

gGuildScience[209] = {
	 -- 编号
	id =  209,
	 -- 生效职业
	profession =  2,
	 -- 节点类型
	type =  2,
	 -- 层
	floor =  5,
	 -- 列
	column =  3,
	 -- 前置节点
	frontNode =  {212},
	 -- 节点总等级
	level =  3,
	 -- 名称
	name =  "奥术汲取",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/cure_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/cure_0.png"
};

gGuildScience[210] = {
	 -- 编号
	id =  210,
	 -- 生效职业
	profession =  2,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  7,
	 -- 列
	column =  2,
	 -- 前置节点
	frontNode =  {203},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "绯红女王",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/cd_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/cd_0.png"
};

gGuildScience[211] = {
	 -- 编号
	id =  211,
	 -- 生效职业
	profession =  2,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  4,
	 -- 列
	column =  1,
	 -- 前置节点
	frontNode =  {202},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "弱点",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/crit_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/crit_0.png"
};

gGuildScience[212] = {
	 -- 编号
	id =  212,
	 -- 生效职业
	profession =  2,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  4,
	 -- 列
	column =  3,
	 -- 前置节点
	frontNode =  {204},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "飓风",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/haste_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/haste_0.png"
};

gGuildScience[213] = {
	 -- 编号
	id =  213,
	 -- 生效职业
	profession =  2,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  7,
	 -- 列
	column =  1,
	 -- 前置节点
	frontNode =  {205},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "烈焰",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/crit_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/crit_0.png"
};

gGuildScience[214] = {
	 -- 编号
	id =  214,
	 -- 生效职业
	profession =  2,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  7,
	 -- 列
	column =  3,
	 -- 前置节点
	frontNode =  {208},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "零度",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/mp_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/mp_0.png"
};

gGuildScience[302] = {
	 -- 编号
	id =  302,
	 -- 生效职业
	profession =  3,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  3,
	 -- 列
	column =  1,
	 -- 前置节点
	frontNode =  {301},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "冷酷",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/ice_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/ice_0.png"
};

gGuildScience[301] = {
	 -- 编号
	id =  301,
	 -- 生效职业
	profession =  3,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  1,
	 -- 列
	column =  2,
	 -- 前置节点
	frontNode =  {},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "耐力",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/cure_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/cure_0.png"
};

gGuildScience[303] = {
	 -- 编号
	id =  303,
	 -- 生效职业
	profession =  3,
	 -- 节点类型
	type =  2,
	 -- 层
	floor =  5,
	 -- 列
	column =  2,
	 -- 前置节点
	frontNode =  {307},
	 -- 节点总等级
	level =  3,
	 -- 名称
	name =  "背水一战",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/haste_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/haste_0.png"
};

gGuildScience[304] = {
	 -- 编号
	id =  304,
	 -- 生效职业
	profession =  3,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  3,
	 -- 列
	column =  3,
	 -- 前置节点
	frontNode =  {301},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "狩猎",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/poison_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/poison_0.png"
};

gGuildScience[305] = {
	 -- 编号
	id =  305,
	 -- 生效职业
	profession =  3,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  6,
	 -- 列
	column =  1,
	 -- 前置节点
	frontNode =  {306},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "冷静",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/def_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/def_0.png"
};

gGuildScience[306] = {
	 -- 编号
	id =  306,
	 -- 生效职业
	profession =  3,
	 -- 节点类型
	type =  2,
	 -- 层
	floor =  5,
	 -- 列
	column =  1,
	 -- 前置节点
	frontNode =  {311},
	 -- 节点总等级
	level =  3,
	 -- 名称
	name =  "回马枪",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/ice_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/ice_0.png"
};

gGuildScience[307] = {
	 -- 编号
	id =  307,
	 -- 生效职业
	profession =  3,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  3,
	 -- 列
	column =  2,
	 -- 前置节点
	frontNode =  {301},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "熟练",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/combo_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/combo_0.png"
};

gGuildScience[308] = {
	 -- 编号
	id =  308,
	 -- 生效职业
	profession =  3,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  6,
	 -- 列
	column =  3,
	 -- 前置节点
	frontNode =  {309},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "谨慎",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/def_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/def_0.png"
};

gGuildScience[309] = {
	 -- 编号
	id =  309,
	 -- 生效职业
	profession =  3,
	 -- 节点类型
	type =  2,
	 -- 层
	floor =  5,
	 -- 列
	column =  3,
	 -- 前置节点
	frontNode =  {312},
	 -- 节点总等级
	level =  3,
	 -- 名称
	name =  "乘胜追击",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/shield_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/shield_0.png"
};

gGuildScience[310] = {
	 -- 编号
	id =  310,
	 -- 生效职业
	profession =  3,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  7,
	 -- 列
	column =  2,
	 -- 前置节点
	frontNode =  {303},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "战术",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/cd_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/cd_0.png"
};

gGuildScience[311] = {
	 -- 编号
	id =  311,
	 -- 生效职业
	profession =  3,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  4,
	 -- 列
	column =  1,
	 -- 前置节点
	frontNode =  {302},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "隐匿",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/dodge_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/dodge_0.png"
};

gGuildScience[312] = {
	 -- 编号
	id =  312,
	 -- 生效职业
	profession =  3,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  4,
	 -- 列
	column =  3,
	 -- 前置节点
	frontNode =  {304},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "技巧",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/combo_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/combo_0.png"
};

gGuildScience[313] = {
	 -- 编号
	id =  313,
	 -- 生效职业
	profession =  3,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  7,
	 -- 列
	column =  1,
	 -- 前置节点
	frontNode =  {305},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "强力",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/ice_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/ice_0.png"
};

gGuildScience[314] = {
	 -- 编号
	id =  314,
	 -- 生效职业
	profession =  3,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  7,
	 -- 列
	column =  3,
	 -- 前置节点
	frontNode =  {308},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "弱点",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/accurate_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/accurate_0.png"
};

gGuildScience[402] = {
	 -- 编号
	id =  402,
	 -- 生效职业
	profession =  4,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  3,
	 -- 列
	column =  1,
	 -- 前置节点
	frontNode =  {401},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "溶解",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/poison_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/poison_0.png"
};

gGuildScience[401] = {
	 -- 编号
	id =  401,
	 -- 生效职业
	profession =  4,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  1,
	 -- 列
	column =  2,
	 -- 前置节点
	frontNode =  {},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "自然",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/hp_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/hp_0.png"
};

gGuildScience[403] = {
	 -- 编号
	id =  403,
	 -- 生效职业
	profession =  4,
	 -- 节点类型
	type =  2,
	 -- 层
	floor =  5,
	 -- 列
	column =  2,
	 -- 前置节点
	frontNode =  {407},
	 -- 节点总等级
	level =  3,
	 -- 名称
	name =  "至高生命",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/hp_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/hp_0.png"
};

gGuildScience[404] = {
	 -- 编号
	id =  404,
	 -- 生效职业
	profession =  4,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  3,
	 -- 列
	column =  3,
	 -- 前置节点
	frontNode =  {401},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "尖锐",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/physics_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/physics_0.png"
};

gGuildScience[405] = {
	 -- 编号
	id =  405,
	 -- 生效职业
	profession =  4,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  6,
	 -- 列
	column =  1,
	 -- 前置节点
	frontNode =  {406},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "和谐",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/def_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/def_0.png"
};

gGuildScience[406] = {
	 -- 编号
	id =  406,
	 -- 生效职业
	profession =  4,
	 -- 节点类型
	type =  2,
	 -- 层
	floor =  5,
	 -- 列
	column =  1,
	 -- 前置节点
	frontNode =  {411},
	 -- 节点总等级
	level =  3,
	 -- 名称
	name =  "荆棘之墙",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/poison_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/poison_0.png"
};

gGuildScience[407] = {
	 -- 编号
	id =  407,
	 -- 生效职业
	profession =  4,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  3,
	 -- 列
	column =  2,
	 -- 前置节点
	frontNode =  {401},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "平衡",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/toughness_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/toughness_0.png"
};

gGuildScience[408] = {
	 -- 编号
	id =  408,
	 -- 生效职业
	profession =  4,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  6,
	 -- 列
	column =  3,
	 -- 前置节点
	frontNode =  {409},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "坚强",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/def_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/def_0.png"
};

gGuildScience[409] = {
	 -- 编号
	id =  409,
	 -- 生效职业
	profession =  4,
	 -- 节点类型
	type =  2,
	 -- 层
	floor =  5,
	 -- 列
	column =  3,
	 -- 前置节点
	frontNode =  {412},
	 -- 节点总等级
	level =  3,
	 -- 名称
	name =  "智慧图腾",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/cure_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/cure_0.png"
};

gGuildScience[410] = {
	 -- 编号
	id =  410,
	 -- 生效职业
	profession =  4,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  7,
	 -- 列
	column =  2,
	 -- 前置节点
	frontNode =  {403},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "守护",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/cure_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/cure_0.png"
};

gGuildScience[411] = {
	 -- 编号
	id =  411,
	 -- 生效职业
	profession =  4,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  4,
	 -- 列
	column =  1,
	 -- 前置节点
	frontNode =  {402},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "缠绕",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/parry_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/parry_0.png"
};

gGuildScience[412] = {
	 -- 编号
	id =  412,
	 -- 生效职业
	profession =  4,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  4,
	 -- 列
	column =  3,
	 -- 前置节点
	frontNode =  {404},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "知识",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/combo_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/combo_0.png"
};

gGuildScience[413] = {
	 -- 编号
	id =  413,
	 -- 生效职业
	profession =  4,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  7,
	 -- 列
	column =  1,
	 -- 前置节点
	frontNode =  {405},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "野性",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/poison_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/poison_0.png"
};

gGuildScience[414] = {
	 -- 编号
	id =  414,
	 -- 生效职业
	profession =  4,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  7,
	 -- 列
	column =  3,
	 -- 前置节点
	frontNode =  {408},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "潜能",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/mp_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/mp_0.png"
};

gGuildScience[502] = {
	 -- 编号
	id =  502,
	 -- 生效职业
	profession =  5,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  3,
	 -- 列
	column =  1,
	 -- 前置节点
	frontNode =  {501},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "淬火",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/physics_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/physics_0.png"
};

gGuildScience[501] = {
	 -- 编号
	id =  501,
	 -- 生效职业
	profession =  5,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  1,
	 -- 列
	column =  2,
	 -- 前置节点
	frontNode =  {},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "众星",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/mp_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/mp_0.png"
};

gGuildScience[503] = {
	 -- 编号
	id =  503,
	 -- 生效职业
	profession =  5,
	 -- 节点类型
	type =  2,
	 -- 层
	floor =  5,
	 -- 列
	column =  2,
	 -- 前置节点
	frontNode =  {507},
	 -- 节点总等级
	level =  3,
	 -- 名称
	name =  "迅疾月影",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/haste_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/haste_0.png"
};

gGuildScience[504] = {
	 -- 编号
	id =  504,
	 -- 生效职业
	profession =  5,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  3,
	 -- 列
	column =  3,
	 -- 前置节点
	frontNode =  {501},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "冷泉",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/ice_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/ice_0.png"
};

gGuildScience[505] = {
	 -- 编号
	id =  505,
	 -- 生效职业
	profession =  5,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  6,
	 -- 列
	column =  1,
	 -- 前置节点
	frontNode =  {506},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "沉稳",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/def_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/def_0.png"
};

gGuildScience[506] = {
	 -- 编号
	id =  506,
	 -- 生效职业
	profession =  5,
	 -- 节点类型
	type =  2,
	 -- 层
	floor =  5,
	 -- 列
	column =  1,
	 -- 前置节点
	frontNode =  {511},
	 -- 节点总等级
	level =  3,
	 -- 名称
	name =  "月之光辉",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/toughness_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/toughness_0.png"
};

gGuildScience[507] = {
	 -- 编号
	id =  507,
	 -- 生效职业
	profession =  5,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  3,
	 -- 列
	column =  2,
	 -- 前置节点
	frontNode =  {501},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "毁灭",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/crit_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/crit_0.png"
};

gGuildScience[508] = {
	 -- 编号
	id =  508,
	 -- 生效职业
	profession =  5,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  6,
	 -- 列
	column =  3,
	 -- 前置节点
	frontNode =  {509},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "苍白",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/def_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/def_0.png"
};

gGuildScience[509] = {
	 -- 编号
	id =  509,
	 -- 生效职业
	profession =  5,
	 -- 节点类型
	type =  2,
	 -- 层
	floor =  5,
	 -- 列
	column =  3,
	 -- 前置节点
	frontNode =  {512},
	 -- 节点总等级
	level =  3,
	 -- 名称
	name =  "冰霜侵蚀",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/ice_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/ice_0.png"
};

gGuildScience[510] = {
	 -- 编号
	id =  510,
	 -- 生效职业
	profession =  5,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  7,
	 -- 列
	column =  2,
	 -- 前置节点
	frontNode =  {503},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "技巧",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/mp_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/mp_0.png"
};

gGuildScience[511] = {
	 -- 编号
	id =  511,
	 -- 生效职业
	profession =  5,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  4,
	 -- 列
	column =  1,
	 -- 前置节点
	frontNode =  {502},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "影遁",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/dodge_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/dodge_0.png"
};

gGuildScience[512] = {
	 -- 编号
	id =  512,
	 -- 生效职业
	profession =  5,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  4,
	 -- 列
	column =  3,
	 -- 前置节点
	frontNode =  {504},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "巨力",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/crit_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/crit_0.png"
};

gGuildScience[513] = {
	 -- 编号
	id =  513,
	 -- 生效职业
	profession =  5,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  7,
	 -- 列
	column =  1,
	 -- 前置节点
	frontNode =  {505},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "硬弓",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/physics_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/physics_0.png"
};

gGuildScience[514] = {
	 -- 编号
	id =  514,
	 -- 生效职业
	profession =  5,
	 -- 节点类型
	type =  1,
	 -- 层
	floor =  7,
	 -- 列
	column =  3,
	 -- 前置节点
	frontNode =  {508},
	 -- 节点总等级
	level =  8,
	 -- 名称
	name =  "冰刺",
	 -- 节点激活图标
	iconActive =  "uiTexture/uiIcons/science/ice_1.png",
	 -- 节点未激活图标
	iconNotActive =  "uiTexture/uiIcons/science/ice_0.png"
};

return gGuildScience
