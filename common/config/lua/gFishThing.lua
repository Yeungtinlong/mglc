
-- gFishThing.xlsx 钓鱼杂物表
local gFishThing = {};

-- 数量
gFishThing.count = 5;

-- key数组
gFishThing.keys = {1,2,3,4,5};




gFishThing[1] = {
	 -- 键
	key =  1,
	 -- 杂物名称
	name =  "树枝",
	 -- 图标
	icon =  "uiTexture/fish/thing_1.png",
	 -- 动画
	animation =  "",
	 -- 图标缩放比例
	scale =  1.2,
	 -- 品质
	quality =  1,
	 -- 掉落权重
	weight =  100,
	 -- 食物数量
	foodNum =  1,
	 -- 详情描述
	describe =  "还能钓到这个？",
	 -- 钓鱼动画
	animationName =  "fishPoleAnimation_1"
};

gFishThing[2] = {
	 -- 键
	key =  2,
	 -- 杂物名称
	name =  "断剑",
	 -- 图标
	icon =  "uiTexture/fish/thing_2.png",
	 -- 动画
	animation =  "",
	 -- 图标缩放比例
	scale =  1.2,
	 -- 品质
	quality =  1,
	 -- 掉落权重
	weight =  100,
	 -- 食物数量
	foodNum =  1,
	 -- 详情描述
	describe =  "断剑上面刻着：使用时长两年半……",
	 -- 钓鱼动画
	animationName =  "fishPoleAnimation_1"
};

gFishThing[3] = {
	 -- 键
	key =  3,
	 -- 杂物名称
	name =  "漂流瓶",
	 -- 图标
	icon =  "uiTexture/fish/thing_3.png",
	 -- 动画
	animation =  "",
	 -- 图标缩放比例
	scale =  1.2,
	 -- 品质
	quality =  1,
	 -- 掉落权重
	weight =  100,
	 -- 食物数量
	foodNum =  1,
	 -- 详情描述
	describe =  "打不开的瓶子，里面好像封印着邪神。",
	 -- 钓鱼动画
	animationName =  "fishPoleAnimation_1"
};

gFishThing[4] = {
	 -- 键
	key =  4,
	 -- 杂物名称
	name =  "航海日记",
	 -- 图标
	icon =  "uiTexture/fish/thing_4.png",
	 -- 动画
	animation =  "",
	 -- 图标缩放比例
	scale =  1.2,
	 -- 品质
	quality =  2,
	 -- 掉落权重
	weight =  80,
	 -- 食物数量
	foodNum =  1,
	 -- 详情描述
	describe =  "里面画了奇怪的舞，标题写着科目三。",
	 -- 钓鱼动画
	animationName =  "fishPoleAnimation_1"
};

gFishThing[5] = {
	 -- 键
	key =  5,
	 -- 杂物名称
	name =  "古董",
	 -- 图标
	icon =  "uiTexture/fish/thing_5.png",
	 -- 动画
	animation =  "",
	 -- 图标缩放比例
	scale =  1.2,
	 -- 品质
	quality =  4,
	 -- 掉落权重
	weight =  40,
	 -- 食物数量
	foodNum =  2,
	 -- 详情描述
	describe =  "微波炉专用……",
	 -- 钓鱼动画
	animationName =  "fishPoleAnimation_2"
};

return gFishThing
