
-- gPet.xlsx 宠物表
local gPet = {};

-- 数量
gPet.count = 24;

-- key数组
gPet.keys = {101,102,103,104,105,106,501,201,202,203,204,205,301,302,303,304,305,306,502,401,402,403,404,405};




gPet[101] = {
	 -- 编号
	id =  101,
	 -- 名字
	name =  "岩灵",
	 -- 元素系
	element =  1,
	 -- 是否需要解锁
	isLock =  0,
	 -- 是否稀有宠物
	isRare =  0,
	 -- 技能组
	skillIdArr =  {10101,10102,10103,10104},
	 -- 加成属性类型
	attributeType =  {12,1,19,27,45},
	 -- 职业推荐
	recommend =  {1},
	 -- 背景图
	bg =  "uiTexture/pet/bg_phy.png",
	 -- 神宠背景图
	bgGod =  "",
	 -- 元素图标
	eleIcon =  "uiTexture/pet/element_phy.png",
	 -- 神宠元素图标
	eleIconGod =  ""
};

gPet[102] = {
	 -- 编号
	id =  102,
	 -- 名字
	name =  "岩化龙",
	 -- 元素系
	element =  1,
	 -- 是否需要解锁
	isLock =  0,
	 -- 是否稀有宠物
	isRare =  0,
	 -- 技能组
	skillIdArr =  {10201,10202,10203,10204},
	 -- 加成属性类型
	attributeType =  {12,1,18,28,45},
	 -- 职业推荐
	recommend =  {1,4},
	 -- 背景图
	bg =  "uiTexture/pet/bg_phy.png",
	 -- 神宠背景图
	bgGod =  "",
	 -- 元素图标
	eleIcon =  "uiTexture/pet/element_phy.png",
	 -- 神宠元素图标
	eleIconGod =  ""
};

gPet[103] = {
	 -- 编号
	id =  103,
	 -- 名字
	name =  "赤羽金凤",
	 -- 元素系
	element =  1,
	 -- 是否需要解锁
	isLock =  0,
	 -- 是否稀有宠物
	isRare =  0,
	 -- 技能组
	skillIdArr =  {10301,10302,10303,10304},
	 -- 加成属性类型
	attributeType =  {12,1,26,17,45},
	 -- 职业推荐
	recommend =  {1,4},
	 -- 背景图
	bg =  "uiTexture/pet/bg_phy.png",
	 -- 神宠背景图
	bgGod =  "",
	 -- 元素图标
	eleIcon =  "uiTexture/pet/element_phy.png",
	 -- 神宠元素图标
	eleIconGod =  ""
};

gPet[104] = {
	 -- 编号
	id =  104,
	 -- 名字
	name =  "大口鳄",
	 -- 元素系
	element =  1,
	 -- 是否需要解锁
	isLock =  0,
	 -- 是否稀有宠物
	isRare =  0,
	 -- 技能组
	skillIdArr =  {10401,10402,10403,10404},
	 -- 加成属性类型
	attributeType =  {12,1,26,16,45},
	 -- 职业推荐
	recommend =  {1},
	 -- 背景图
	bg =  "uiTexture/pet/bg_phy.png",
	 -- 神宠背景图
	bgGod =  "",
	 -- 元素图标
	eleIcon =  "uiTexture/pet/element_phy.png",
	 -- 神宠元素图标
	eleIconGod =  ""
};

gPet[105] = {
	 -- 编号
	id =  105,
	 -- 名字
	name =  "太虚鲲",
	 -- 元素系
	element =  1,
	 -- 是否需要解锁
	isLock =  0,
	 -- 是否稀有宠物
	isRare =  1,
	 -- 技能组
	skillIdArr =  {10501,10502,10503,10504},
	 -- 加成属性类型
	attributeType =  {12,1,19,17,45,21},
	 -- 职业推荐
	recommend =  {1},
	 -- 背景图
	bg =  "uiTexture/pet/bg_phy.png",
	 -- 神宠背景图
	bgGod =  "uiTexture/pet/bg_god.png",
	 -- 元素图标
	eleIcon =  "uiTexture/pet/element_phy.png",
	 -- 神宠元素图标
	eleIconGod =  "uiTexture/pet/element_god.png"
};

gPet[106] = {
	 -- 编号
	id =  106,
	 -- 名字
	name =  "闪光鼠",
	 -- 元素系
	element =  1,
	 -- 是否需要解锁
	isLock =  0,
	 -- 是否稀有宠物
	isRare =  0,
	 -- 技能组
	skillIdArr =  {10601,10602,10603,10604},
	 -- 加成属性类型
	attributeType =  {12,1,17,29,45},
	 -- 职业推荐
	recommend =  {5},
	 -- 背景图
	bg =  "uiTexture/pet/bg_phy.png",
	 -- 神宠背景图
	bgGod =  "",
	 -- 元素图标
	eleIcon =  "uiTexture/pet/element_phy.png",
	 -- 神宠元素图标
	eleIconGod =  ""
};

gPet[501] = {
	 -- 编号
	id =  501,
	 -- 名字
	name =  "人鱼公主",
	 -- 元素系
	element =  1,
	 -- 是否需要解锁
	isLock =  0,
	 -- 是否稀有宠物
	isRare =  1,
	 -- 技能组
	skillIdArr =  {50101,50102,50103,50104},
	 -- 加成属性类型
	attributeType =  {12,1,19,28,45,17},
	 -- 职业推荐
	recommend =  {1,2},
	 -- 背景图
	bg =  "uiTexture/pet/bg_phy.png",
	 -- 神宠背景图
	bgGod =  "uiTexture/pet/bg_god.png",
	 -- 元素图标
	eleIcon =  "uiTexture/pet/element_phy.png",
	 -- 神宠元素图标
	eleIconGod =  "uiTexture/pet/element_god.png"
};

gPet[201] = {
	 -- 编号
	id =  201,
	 -- 名字
	name =  "火灵",
	 -- 元素系
	element =  2,
	 -- 是否需要解锁
	isLock =  0,
	 -- 是否稀有宠物
	isRare =  0,
	 -- 技能组
	skillIdArr =  {20101,20102,20103,20104},
	 -- 加成属性类型
	attributeType =  {13,1,28,19,45},
	 -- 职业推荐
	recommend =  {1},
	 -- 背景图
	bg =  "uiTexture/pet/bg_fire.png",
	 -- 神宠背景图
	bgGod =  "",
	 -- 元素图标
	eleIcon =  "uiTexture/pet/element_fire.png",
	 -- 神宠元素图标
	eleIconGod =  ""
};

gPet[202] = {
	 -- 编号
	id =  202,
	 -- 名字
	name =  "熔焰三宝",
	 -- 元素系
	element =  2,
	 -- 是否需要解锁
	isLock =  0,
	 -- 是否稀有宠物
	isRare =  0,
	 -- 技能组
	skillIdArr =  {20201,20202,20203,20204},
	 -- 加成属性类型
	attributeType =  {13,1,19,26,45},
	 -- 职业推荐
	recommend =  {1,2},
	 -- 背景图
	bg =  "uiTexture/pet/bg_fire.png",
	 -- 神宠背景图
	bgGod =  "",
	 -- 元素图标
	eleIcon =  "uiTexture/pet/element_fire.png",
	 -- 神宠元素图标
	eleIconGod =  ""
};

gPet[203] = {
	 -- 编号
	id =  203,
	 -- 名字
	name =  "焰尾狐",
	 -- 元素系
	element =  2,
	 -- 是否需要解锁
	isLock =  0,
	 -- 是否稀有宠物
	isRare =  0,
	 -- 技能组
	skillIdArr =  {20301,20302,20303,20304},
	 -- 加成属性类型
	attributeType =  {13,1,16,19,45},
	 -- 职业推荐
	recommend =  {1,2},
	 -- 背景图
	bg =  "uiTexture/pet/bg_fire.png",
	 -- 神宠背景图
	bgGod =  "",
	 -- 元素图标
	eleIcon =  "uiTexture/pet/element_fire.png",
	 -- 神宠元素图标
	eleIconGod =  ""
};

gPet[204] = {
	 -- 编号
	id =  204,
	 -- 名字
	name =  "火龙",
	 -- 元素系
	element =  2,
	 -- 是否需要解锁
	isLock =  0,
	 -- 是否稀有宠物
	isRare =  0,
	 -- 技能组
	skillIdArr =  {20401,20402,20403,20404},
	 -- 加成属性类型
	attributeType =  {13,1,16,29,45},
	 -- 职业推荐
	recommend =  {1,2},
	 -- 背景图
	bg =  "uiTexture/pet/bg_fire.png",
	 -- 神宠背景图
	bgGod =  "",
	 -- 元素图标
	eleIcon =  "uiTexture/pet/element_fire.png",
	 -- 神宠元素图标
	eleIconGod =  ""
};

gPet[205] = {
	 -- 编号
	id =  205,
	 -- 名字
	name =  "醒狮",
	 -- 元素系
	element =  2,
	 -- 是否需要解锁
	isLock =  0,
	 -- 是否稀有宠物
	isRare =  1,
	 -- 技能组
	skillIdArr =  {20501,20502,20503,20504},
	 -- 加成属性类型
	attributeType =  {13,1,28,27,45,17},
	 -- 职业推荐
	recommend =  {1},
	 -- 背景图
	bg =  "uiTexture/pet/bg_fire.png",
	 -- 神宠背景图
	bgGod =  "uiTexture/pet/bg_god.png",
	 -- 元素图标
	eleIcon =  "uiTexture/pet/element_fire.png",
	 -- 神宠元素图标
	eleIconGod =  "uiTexture/pet/element_god.png"
};

gPet[301] = {
	 -- 编号
	id =  301,
	 -- 名字
	name =  "猫鹫",
	 -- 元素系
	element =  3,
	 -- 是否需要解锁
	isLock =  0,
	 -- 是否稀有宠物
	isRare =  0,
	 -- 技能组
	skillIdArr =  {30101,30102,30103,30104},
	 -- 加成属性类型
	attributeType =  {14,1,16,29,45},
	 -- 职业推荐
	recommend =  {2,3},
	 -- 背景图
	bg =  "uiTexture/pet/bg_ice.png",
	 -- 神宠背景图
	bgGod =  "",
	 -- 元素图标
	eleIcon =  "uiTexture/pet/element_ice.png",
	 -- 神宠元素图标
	eleIconGod =  ""
};

gPet[302] = {
	 -- 编号
	id =  302,
	 -- 名字
	name =  "雪铃鹿",
	 -- 元素系
	element =  3,
	 -- 是否需要解锁
	isLock =  0,
	 -- 是否稀有宠物
	isRare =  0,
	 -- 技能组
	skillIdArr =  {30201,30202,30203,30204},
	 -- 加成属性类型
	attributeType =  {14,1,29,18,45},
	 -- 职业推荐
	recommend =  {3},
	 -- 背景图
	bg =  "uiTexture/pet/bg_ice.png",
	 -- 神宠背景图
	bgGod =  "",
	 -- 元素图标
	eleIcon =  "uiTexture/pet/element_ice.png",
	 -- 神宠元素图标
	eleIconGod =  ""
};

gPet[303] = {
	 -- 编号
	id =  303,
	 -- 名字
	name =  "御麟龙",
	 -- 元素系
	element =  3,
	 -- 是否需要解锁
	isLock =  0,
	 -- 是否稀有宠物
	isRare =  0,
	 -- 技能组
	skillIdArr =  {30301,30302,30303,30304},
	 -- 加成属性类型
	attributeType =  {14,1,18,27,45},
	 -- 职业推荐
	recommend =  {2,3},
	 -- 背景图
	bg =  "uiTexture/pet/bg_ice.png",
	 -- 神宠背景图
	bgGod =  "",
	 -- 元素图标
	eleIcon =  "uiTexture/pet/element_ice.png",
	 -- 神宠元素图标
	eleIconGod =  ""
};

gPet[304] = {
	 -- 编号
	id =  304,
	 -- 名字
	name =  "融冰雪人",
	 -- 元素系
	element =  3,
	 -- 是否需要解锁
	isLock =  0,
	 -- 是否稀有宠物
	isRare =  0,
	 -- 技能组
	skillIdArr =  {30401,30402,30403,30404},
	 -- 加成属性类型
	attributeType =  {14,1,29,27,45},
	 -- 职业推荐
	recommend =  {3},
	 -- 背景图
	bg =  "uiTexture/pet/bg_ice.png",
	 -- 神宠背景图
	bgGod =  "",
	 -- 元素图标
	eleIcon =  "uiTexture/pet/element_ice.png",
	 -- 神宠元素图标
	eleIconGod =  ""
};

gPet[305] = {
	 -- 编号
	id =  305,
	 -- 名字
	name =  "白虎",
	 -- 元素系
	element =  3,
	 -- 是否需要解锁
	isLock =  0,
	 -- 是否稀有宠物
	isRare =  1,
	 -- 技能组
	skillIdArr =  {30501,30502,30503,30504},
	 -- 加成属性类型
	attributeType =  {14,1,29,26,45,19},
	 -- 职业推荐
	recommend =  {3},
	 -- 背景图
	bg =  "uiTexture/pet/bg_ice.png",
	 -- 神宠背景图
	bgGod =  "uiTexture/pet/bg_god.png",
	 -- 元素图标
	eleIcon =  "uiTexture/pet/element_ice.png",
	 -- 神宠元素图标
	eleIconGod =  "uiTexture/pet/element_god.png"
};

gPet[306] = {
	 -- 编号
	id =  306,
	 -- 名字
	name =  "冰灵",
	 -- 元素系
	element =  3,
	 -- 是否需要解锁
	isLock =  0,
	 -- 是否稀有宠物
	isRare =  0,
	 -- 技能组
	skillIdArr =  {30601,30602,30603,30604},
	 -- 加成属性类型
	attributeType =  {14,1,19,27,45},
	 -- 职业推荐
	recommend =  {2,5},
	 -- 背景图
	bg =  "uiTexture/pet/bg_ice.png",
	 -- 神宠背景图
	bgGod =  "",
	 -- 元素图标
	eleIcon =  "uiTexture/pet/element_ice.png",
	 -- 神宠元素图标
	eleIconGod =  ""
};

gPet[502] = {
	 -- 编号
	id =  502,
	 -- 名字
	name =  "彩虹马",
	 -- 元素系
	element =  3,
	 -- 是否需要解锁
	isLock =  0,
	 -- 是否稀有宠物
	isRare =  1,
	 -- 技能组
	skillIdArr =  {50201,50202,50203,50204},
	 -- 加成属性类型
	attributeType =  {14,1,18,29,45,26},
	 -- 职业推荐
	recommend =  {3,5},
	 -- 背景图
	bg =  "uiTexture/pet/bg_ice.png",
	 -- 神宠背景图
	bgGod =  "uiTexture/pet/bg_god.png",
	 -- 元素图标
	eleIcon =  "uiTexture/pet/element_ice.png",
	 -- 神宠元素图标
	eleIconGod =  "uiTexture/pet/element_god.png"
};

gPet[401] = {
	 -- 编号
	id =  401,
	 -- 名字
	name =  "巨耳灵",
	 -- 元素系
	element =  4,
	 -- 是否需要解锁
	isLock =  0,
	 -- 是否稀有宠物
	isRare =  0,
	 -- 技能组
	skillIdArr =  {40101,40102,40103,40104},
	 -- 加成属性类型
	attributeType =  {15,1,18,28,45},
	 -- 职业推荐
	recommend =  {3,4},
	 -- 背景图
	bg =  "uiTexture/pet/bg_poi.png",
	 -- 神宠背景图
	bgGod =  "",
	 -- 元素图标
	eleIcon =  "uiTexture/pet/element_poi.png",
	 -- 神宠元素图标
	eleIconGod =  ""
};

gPet[402] = {
	 -- 编号
	id =  402,
	 -- 名字
	name =  "绿茵",
	 -- 元素系
	element =  4,
	 -- 是否需要解锁
	isLock =  0,
	 -- 是否稀有宠物
	isRare =  0,
	 -- 技能组
	skillIdArr =  {40201,40202,40203,40204},
	 -- 加成属性类型
	attributeType =  {15,1,28,17,45},
	 -- 职业推荐
	recommend =  {4},
	 -- 背景图
	bg =  "uiTexture/pet/bg_poi.png",
	 -- 神宠背景图
	bgGod =  "",
	 -- 元素图标
	eleIcon =  "uiTexture/pet/element_poi.png",
	 -- 神宠元素图标
	eleIconGod =  ""
};

gPet[403] = {
	 -- 编号
	id =  403,
	 -- 名字
	name =  "长绒风狼",
	 -- 元素系
	element =  4,
	 -- 是否需要解锁
	isLock =  0,
	 -- 是否稀有宠物
	isRare =  0,
	 -- 技能组
	skillIdArr =  {40301,40302,40303,40304},
	 -- 加成属性类型
	attributeType =  {15,1,19,29,45},
	 -- 职业推荐
	recommend =  {3,4},
	 -- 背景图
	bg =  "uiTexture/pet/bg_poi.png",
	 -- 神宠背景图
	bgGod =  "",
	 -- 元素图标
	eleIcon =  "uiTexture/pet/element_poi.png",
	 -- 神宠元素图标
	eleIconGod =  ""
};

gPet[404] = {
	 -- 编号
	id =  404,
	 -- 名字
	name =  "百面灵猴",
	 -- 元素系
	element =  4,
	 -- 是否需要解锁
	isLock =  0,
	 -- 是否稀有宠物
	isRare =  0,
	 -- 技能组
	skillIdArr =  {40401,40402,40403,40404},
	 -- 加成属性类型
	attributeType =  {15,1,28,27,45},
	 -- 职业推荐
	recommend =  {3,4},
	 -- 背景图
	bg =  "uiTexture/pet/bg_poi.png",
	 -- 神宠背景图
	bgGod =  "",
	 -- 元素图标
	eleIcon =  "uiTexture/pet/element_poi.png",
	 -- 神宠元素图标
	eleIconGod =  ""
};

gPet[405] = {
	 -- 编号
	id =  405,
	 -- 名字
	name =  "青龙",
	 -- 元素系
	element =  4,
	 -- 是否需要解锁
	isLock =  0,
	 -- 是否稀有宠物
	isRare =  1,
	 -- 技能组
	skillIdArr =  {40501,40502,40503,40504},
	 -- 加成属性类型
	attributeType =  {15,1,18,17,45,20},
	 -- 职业推荐
	recommend =  {4},
	 -- 背景图
	bg =  "uiTexture/pet/bg_poi.png",
	 -- 神宠背景图
	bgGod =  "uiTexture/pet/bg_god.png",
	 -- 元素图标
	eleIcon =  "uiTexture/pet/element_poi.png",
	 -- 神宠元素图标
	eleIconGod =  "uiTexture/pet/element_god.png"
};

return gPet
