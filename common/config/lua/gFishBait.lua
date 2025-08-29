
-- gFishBait.xlsx 鱼饵表
local gFishBait = {};

-- 数量
gFishBait.count = 16;

-- key数组
gFishBait.keys = {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16};




gFishBait[1] = {
	 -- 键
	key =  1,
	 -- 鱼饵名字
	name =  "普通鱼饵",
	 -- 图标
	icon =  "uiTexture/fish/bait_1.png",
	 -- 图标缩放比例
	scale =  1,
	 -- 品质
	quality =  1,
	 -- 类型
	type =  1,
	 -- 参数
	para =  {},
	 -- 指定渔场不可用
	condition =  0,
	 -- 描述
	desc =  "十分常见的鱼饵，可以无限使用，没有特殊效果。",
	 -- 购买类型
	buyType =  1,
	 -- 10个价格（钻石）
	price =  0,
	 -- 获取途径
	way =  ""
};

gFishBait[2] = {
	 -- 键
	key =  2,
	 -- 鱼饵名字
	name =  "海藻饵",
	 -- 图标
	icon =  "uiTexture/fish/bait_4.png",
	 -- 图标缩放比例
	scale =  1,
	 -- 品质
	quality =  3,
	 -- 类型
	type =  2,
	 -- 参数
	para =  {95,0,5},
	 -- 指定渔场不可用
	condition =  0,
	 -- 描述
	desc =  "钓鱼时必定不会钓到[杂物]。",
	 -- 购买类型
	buyType =  2,
	 -- 10个价格（钻石）
	price =  8,
	 -- 获取途径
	way =  ""
};

gFishBait[3] = {
	 -- 键
	key =  3,
	 -- 鱼饵名字
	name =  "龙虾饵",
	 -- 图标
	icon =  "uiTexture/fish/bait_6.png",
	 -- 图标缩放比例
	scale =  1,
	 -- 品质
	quality =  3,
	 -- 类型
	type =  2,
	 -- 参数
	para =  {75,15,10},
	 -- 指定渔场不可用
	condition =  0,
	 -- 描述
	desc =  "钓鱼时获得[装备]的概率大幅度提升。",
	 -- 购买类型
	buyType =  2,
	 -- 10个价格（钻石）
	price =  8,
	 -- 获取途径
	way =  ""
};

gFishBait[4] = {
	 -- 键
	key =  4,
	 -- 鱼饵名字
	name =  "甲虫饵",
	 -- 图标
	icon =  "uiTexture/fish/bait_7.png",
	 -- 图标缩放比例
	scale =  1,
	 -- 品质
	quality =  4,
	 -- 类型
	type =  3,
	 -- 参数
	para =  {4,1},
	 -- 指定渔场不可用
	condition =  0,
	 -- 描述
	desc =  "钓鱼时获得[史诗]品质鱼的概率大幅度提升。",
	 -- 购买类型
	buyType =  2,
	 -- 10个价格（钻石）
	price =  13,
	 -- 获取途径
	way =  ""
};

gFishBait[5] = {
	 -- 键
	key =  5,
	 -- 鱼饵名字
	name =  "飞蛾饵",
	 -- 图标
	icon =  "uiTexture/fish/bait_8.png",
	 -- 图标缩放比例
	scale =  1,
	 -- 品质
	quality =  5,
	 -- 类型
	type =  3,
	 -- 参数
	para =  {5,2},
	 -- 指定渔场不可用
	condition =  0,
	 -- 描述
	desc =  "钓鱼时获得[传说]品质鱼的概率大幅度提升。",
	 -- 购买类型
	buyType =  2,
	 -- 10个价格（钻石）
	price =  25,
	 -- 获取途径
	way =  ""
};

gFishBait[6] = {
	 -- 键
	key =  6,
	 -- 鱼饵名字
	name =  "飞蝗饵",
	 -- 图标
	icon =  "uiTexture/fish/bait_9.png",
	 -- 图标缩放比例
	scale =  1,
	 -- 品质
	quality =  6,
	 -- 类型
	type =  3,
	 -- 参数
	para =  {6,3},
	 -- 指定渔场不可用
	condition =  1,
	 -- 描述
	desc =  "钓鱼时获得[神话]品质鱼的概率大幅度提升。",
	 -- 购买类型
	buyType =  2,
	 -- 10个价格（钻石）
	price =  42,
	 -- 获取途径
	way =  ""
};

gFishBait[7] = {
	 -- 键
	key =  7,
	 -- 鱼饵名字
	name =  "赤尾饵",
	 -- 图标
	icon =  "uiTexture/fish/fish_small_12.png",
	 -- 图标缩放比例
	scale =  1.1,
	 -- 品质
	quality =  5,
	 -- 类型
	type =  4,
	 -- 参数
	para =  {160,112},
	 -- 指定渔场不可用
	condition =  0,
	 -- 描述
	desc =  "可以在任何渔场钓出[传说][凤尾鱼]，并大幅度提升获得的概率。",
	 -- 购买类型
	buyType =  2,
	 -- 10个价格（钻石）
	price =  50,
	 -- 获取途径
	way =  ""
};

gFishBait[8] = {
	 -- 键
	key =  8,
	 -- 鱼饵名字
	name =  "多目饵",
	 -- 图标
	icon =  "uiTexture/fish/fish_middle_12.png",
	 -- 图标缩放比例
	scale =  0.85,
	 -- 品质
	quality =  5,
	 -- 类型
	type =  4,
	 -- 参数
	para =  {160,212},
	 -- 指定渔场不可用
	condition =  0,
	 -- 描述
	desc =  "可以在任何渔场钓出[传说][比目鱼]，并大幅度提升获得的概率。",
	 -- 购买类型
	buyType =  2,
	 -- 10个价格（钻石）
	price =  50,
	 -- 获取途径
	way =  ""
};

gFishBait[9] = {
	 -- 键
	key =  9,
	 -- 鱼饵名字
	name =  "魔鬼饵",
	 -- 图标
	icon =  "uiTexture/fish/fish_big_10.png",
	 -- 图标缩放比例
	scale =  0.7,
	 -- 品质
	quality =  5,
	 -- 类型
	type =  4,
	 -- 参数
	para =  {160,310},
	 -- 指定渔场不可用
	condition =  0,
	 -- 描述
	desc =  "可以在任何渔场钓出[传说][鳐鱼]，并大幅度提升获得的概率。",
	 -- 购买类型
	buyType =  2,
	 -- 10个价格（钻石）
	price =  50,
	 -- 获取途径
	way =  ""
};

gFishBait[10] = {
	 -- 键
	key =  10,
	 -- 鱼饵名字
	name =  "游龙饵",
	 -- 图标
	icon =  "uiTexture/fish/fish_big_11.png",
	 -- 图标缩放比例
	scale =  0.7,
	 -- 品质
	quality =  5,
	 -- 类型
	type =  4,
	 -- 参数
	para =  {160,311},
	 -- 指定渔场不可用
	condition =  0,
	 -- 描述
	desc =  "可以在任何渔场钓出[传说][龙骨鱼]，并大幅度提升获得的概率。",
	 -- 购买类型
	buyType =  2,
	 -- 10个价格（钻石）
	price =  50,
	 -- 获取途径
	way =  ""
};

gFishBait[11] = {
	 -- 键
	key =  11,
	 -- 鱼饵名字
	name =  "长寿饵",
	 -- 图标
	icon =  "uiTexture/fish/fish_life_10.png",
	 -- 图标缩放比例
	scale =  0.9,
	 -- 品质
	quality =  5,
	 -- 类型
	type =  4,
	 -- 参数
	para =  {160,410},
	 -- 指定渔场不可用
	condition =  0,
	 -- 描述
	desc =  "可以在任何渔场钓出[传说][蝾螈]，并大幅度提升获得的概率。",
	 -- 购买类型
	buyType =  2,
	 -- 10个价格（钻石）
	price =  50,
	 -- 获取途径
	way =  ""
};

gFishBait[12] = {
	 -- 键
	key =  12,
	 -- 鱼饵名字
	name =  "智慧饵",
	 -- 图标
	icon =  "uiTexture/fish/fish_life_11.png",
	 -- 图标缩放比例
	scale =  0.8,
	 -- 品质
	quality =  5,
	 -- 类型
	type =  4,
	 -- 参数
	para =  {160,411},
	 -- 指定渔场不可用
	condition =  0,
	 -- 描述
	desc =  "可以在任何渔场钓出[传说][海豚]，并大幅度提升获得的概率。",
	 -- 购买类型
	buyType =  2,
	 -- 10个价格（钻石）
	price =  50,
	 -- 获取途径
	way =  ""
};

gFishBait[13] = {
	 -- 键
	key =  13,
	 -- 鱼饵名字
	name =  "修仙饵",
	 -- 图标
	icon =  "uiTexture/fish/fish_small_13.png",
	 -- 图标缩放比例
	scale =  1.1,
	 -- 品质
	quality =  6,
	 -- 类型
	type =  4,
	 -- 参数
	para =  {35,113},
	 -- 指定渔场不可用
	condition =  0,
	 -- 描述
	desc =  "可以在任何渔场钓出[神话][神仙鱼]，并大幅度提升获得的概率。",
	 -- 购买类型
	buyType =  2,
	 -- 10个价格（钻石）
	price =  83,
	 -- 获取途径
	way =  "通过活动或限时礼包获得"
};

gFishBait[14] = {
	 -- 键
	key =  14,
	 -- 鱼饵名字
	name =  "好运饵",
	 -- 图标
	icon =  "uiTexture/fish/fish_middle_13.png",
	 -- 图标缩放比例
	scale =  0.85,
	 -- 品质
	quality =  6,
	 -- 类型
	type =  4,
	 -- 参数
	para =  {35,213},
	 -- 指定渔场不可用
	condition =  0,
	 -- 描述
	desc =  "可以在任何渔场钓出[神话][锦鲤]，并大幅度提升获得的概率。",
	 -- 购买类型
	buyType =  2,
	 -- 10个价格（钻石）
	price =  83,
	 -- 获取途径
	way =  "通过活动或限时礼包获得"
};

gFishBait[15] = {
	 -- 键
	key =  15,
	 -- 鱼饵名字
	name =  "霸王饵",
	 -- 图标
	icon =  "uiTexture/fish/fish_big_12.png",
	 -- 图标缩放比例
	scale =  0.7,
	 -- 品质
	quality =  6,
	 -- 类型
	type =  4,
	 -- 参数
	para =  {35,312},
	 -- 指定渔场不可用
	condition =  0,
	 -- 描述
	desc =  "可以在任何渔场钓出[神话][大白鲨]，并大幅度提升获得的概率。",
	 -- 购买类型
	buyType =  2,
	 -- 10个价格（钻石）
	price =  83,
	 -- 获取途径
	way =  "通过活动或限时礼包获得"
};

gFishBait[16] = {
	 -- 键
	key =  16,
	 -- 鱼饵名字
	name =  "主宰饵",
	 -- 图标
	icon =  "uiTexture/fish/fish_life_12.png",
	 -- 图标缩放比例
	scale =  0.75,
	 -- 品质
	quality =  6,
	 -- 类型
	type =  4,
	 -- 参数
	para =  {35,412},
	 -- 指定渔场不可用
	condition =  0,
	 -- 描述
	desc =  "可以在任何渔场钓出[神话][虎鲸]，并大幅度提升获得的概率。",
	 -- 购买类型
	buyType =  2,
	 -- 10个价格（钻石）
	price =  83,
	 -- 获取途径
	way =  "通过活动或限时礼包获得"
};

return gFishBait
