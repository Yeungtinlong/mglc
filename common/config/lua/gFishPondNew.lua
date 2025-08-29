
-- gFishPondNew.xlsx 渔场表
local gFishPondNew = {};

-- 数量
gFishPondNew.count = 5;

-- key数组
gFishPondNew.keys = {1,2,3,4,5};




gFishPondNew[1] = {
	 -- 键
	key =  1,
	 -- 渔场名字
	name =  "阳光海岸",
	 -- 背景特效上
	effectUp =  "effects/Prefabs/ui_fishPondWave_1_1.prefab",
	 -- 背景特效下
	effectDown =  "effects/Prefabs/ui_fishPondWave_1_2.prefab",
	 -- 背景图
	bg =  "uiTexture/fish/scene_1.png",
	 -- 解锁新鱼类
	fishNew =  {101,102,103,201,401,105,106,204,301,402,108,208,304,110,112},
	 -- 可钓出鱼品质1
	quality1 =  {101,102,103,201,401},
	 -- 可钓出鱼品质2
	quality2 =  {105,106,204,301,402},
	 -- 可钓出鱼品质3
	quality3 =  {108,208,304},
	 -- 可钓出鱼品质4
	quality4 =  {110},
	 -- 可钓出鱼品质5
	quality5 =  {112},
	 -- 可钓出鱼品质6
	quality6 =  {},
	 -- 品质权重
	qualityWeight =  {1000,800,400,200,40,0},
	 -- 解锁文本
	describe =  "当前【阳光海岸】渔场，所有鱼类等级上限开放到10级。",
	 -- 解锁条件1（通过冒险关卡）
	condition1 =  10101,
	 -- 描述1
	describe1 =  "玩家等级达到50级",
	 -- 解锁条件2（钓鱼次数）
	condition2 =  {},
	 -- 描述2
	describe2 =  "",
	 -- 解锁条件3（爬塔层数）
	condition3 =  0,
	 -- 描述3
	describe3 =  ""
};

gFishPondNew[2] = {
	 -- 键
	key =  2,
	 -- 渔场名字
	name =  "大河沼泽",
	 -- 背景特效上
	effectUp =  "effects/Prefabs/ui_fishPondWave_2_1.prefab",
	 -- 背景特效下
	effectDown =  "effects/Prefabs/ui_fishPondWave_2_2.prefab",
	 -- 背景图
	bg =  "uiTexture/fish/scene_2.png",
	 -- 解锁新鱼类
	fishNew =  {104,202,203,107,205,302,403,109,405,210,307,212,113},
	 -- 可钓出鱼品质1
	quality1 =  {101,102,103,201,401,104,202,203},
	 -- 可钓出鱼品质2
	quality2 =  {105,106,204,301,402,107,205,302,403},
	 -- 可钓出鱼品质3
	quality3 =  {108,208,304,109,405},
	 -- 可钓出鱼品质4
	quality4 =  {110,210,307},
	 -- 可钓出鱼品质5
	quality5 =  {112,212},
	 -- 可钓出鱼品质6
	quality6 =  {113},
	 -- 品质权重
	qualityWeight =  {1000,800,400,200,40,5},
	 -- 解锁文本
	describe =  "解锁【大河沼泽】渔场后，所有鱼类等级上限开放到20级。",
	 -- 解锁条件1（通过冒险关卡）
	condition1 =  12010,
	 -- 描述1
	describe1 =  "通过冒险关卡20-10",
	 -- 解锁条件2（钓鱼次数）
	condition2 =  {1,200},
	 -- 描述2
	describe2 =  "钓到200条[普通]鱼",
	 -- 解锁条件3（爬塔层数）
	condition3 =  100,
	 -- 描述3
	describe3 =  "通过信仰高塔100层"
};

gFishPondNew[3] = {
	 -- 键
	key =  3,
	 -- 渔场名字
	name =  "冰封王座",
	 -- 背景特效上
	effectUp =  "effects/Prefabs/ui_fishPondWave_3_1.prefab",
	 -- 背景特效下
	effectDown =  "effects/Prefabs/ui_fishPondWave_3_2.prefab",
	 -- 背景图
	bg =  "uiTexture/fish/scene_3.png",
	 -- 解锁新鱼类
	fishNew =  {206,303,209,305,111,408,310,213},
	 -- 可钓出鱼品质1
	quality1 =  {101,102,103,201,401,104,202,203},
	 -- 可钓出鱼品质2
	quality2 =  {105,106,204,301,402,107,205,302,403,206,303},
	 -- 可钓出鱼品质3
	quality3 =  {108,208,304,109,405,209,305},
	 -- 可钓出鱼品质4
	quality4 =  {110,210,307,111,408},
	 -- 可钓出鱼品质5
	quality5 =  {112,212,310},
	 -- 可钓出鱼品质6
	quality6 =  {113,213},
	 -- 品质权重
	qualityWeight =  {1000,800,400,200,40,5},
	 -- 解锁文本
	describe =  "解锁【冰封王座】渔场后，所有鱼类等级上限开放到30级。",
	 -- 解锁条件1（通过冒险关卡）
	condition1 =  13010,
	 -- 描述1
	describe1 =  "通过冒险关卡30-10",
	 -- 解锁条件2（钓鱼次数）
	condition2 =  {3,200},
	 -- 描述2
	describe2 =  "钓到200条[精良]鱼",
	 -- 解锁条件3（爬塔层数）
	condition3 =  200,
	 -- 描述3
	describe3 =  "通过信仰高塔200层"
};

gFishPondNew[4] = {
	 -- 键
	key =  4,
	 -- 渔场名字
	name =  "荒漠绿洲",
	 -- 背景特效上
	effectUp =  "effects/Prefabs/ui_fishPondWave_4_1.prefab",
	 -- 背景特效下
	effectDown =  "effects/Prefabs/ui_fishPondWave_4_2.prefab",
	 -- 背景图
	bg =  "uiTexture/fish/scene_4.png",
	 -- 解锁新鱼类
	fishNew =  {207,404,306,406,211,308,410,312},
	 -- 可钓出鱼品质1
	quality1 =  {101,102,103,201,401,104,202,203},
	 -- 可钓出鱼品质2
	quality2 =  {105,106,204,301,402,107,205,302,403,206,303,207,404},
	 -- 可钓出鱼品质3
	quality3 =  {108,208,304,109,405,209,305,306,406},
	 -- 可钓出鱼品质4
	quality4 =  {110,210,307,111,408,211,308},
	 -- 可钓出鱼品质5
	quality5 =  {112,212,310,410},
	 -- 可钓出鱼品质6
	quality6 =  {113,213,312},
	 -- 品质权重
	qualityWeight =  {1000,800,400,200,40,5},
	 -- 解锁文本
	describe =  "解锁【荒漠绿洲】渔场后，所有鱼类等级上限开放到40级。",
	 -- 解锁条件1（通过冒险关卡）
	condition1 =  13810,
	 -- 描述1
	describe1 =  "通过冒险关卡38-10",
	 -- 解锁条件2（钓鱼次数）
	condition2 =  {4,200},
	 -- 描述2
	describe2 =  "钓到200条[史诗]鱼",
	 -- 解锁条件3（爬塔层数）
	condition3 =  250,
	 -- 描述3
	describe3 =  "通过信仰高塔250层"
};

gFishPondNew[5] = {
	 -- 键
	key =  5,
	 -- 渔场名字
	name =  "炎狱魔海",
	 -- 背景特效上
	effectUp =  "effects/Prefabs/ui_fishPondWave_5_1.prefab",
	 -- 背景特效下
	effectDown =  "effects/Prefabs/ui_fishPondWave_5_2.prefab",
	 -- 背景图
	bg =  "uiTexture/fish/scene_5.png",
	 -- 解锁新鱼类
	fishNew =  {407,309,409,311,411,412},
	 -- 可钓出鱼品质1
	quality1 =  {101,102,103,201,401,104,202,203},
	 -- 可钓出鱼品质2
	quality2 =  {105,106,204,301,402,107,205,302,403,206,303,207,404},
	 -- 可钓出鱼品质3
	quality3 =  {108,208,304,109,405,209,305,306,406,407},
	 -- 可钓出鱼品质4
	quality4 =  {110,210,307,111,408,211,308,309,409},
	 -- 可钓出鱼品质5
	quality5 =  {112,212,310,410,311,411},
	 -- 可钓出鱼品质6
	quality6 =  {113,213,312,412},
	 -- 品质权重
	qualityWeight =  {1000,800,400,200,40,5},
	 -- 解锁文本
	describe =  "解锁【炎狱魔海】渔场后，所有鱼类等级上限开放到60级。",
	 -- 解锁条件1（通过冒险关卡）
	condition1 =  14510,
	 -- 描述1
	describe1 =  "通过冒险关卡45-10",
	 -- 解锁条件2（钓鱼次数）
	condition2 =  {4,400},
	 -- 描述2
	describe2 =  "钓到400条[史诗]鱼",
	 -- 解锁条件3（爬塔层数）
	condition3 =  300,
	 -- 描述3
	describe3 =  "通过信仰高塔300层"
};

return gFishPondNew
