
-- gGiftFish.xlsx 钓鱼礼包表
local gGiftFish = {};

-- 数量
gGiftFish.count = 5;

-- key数组
gGiftFish.keys = {101,102,103,104,110};




gGiftFish[101] = {
	 -- 键
	key =  101,
	 -- 名称
	name =  "钓鱼体力礼包",
	 -- 页签名
	tab =  "免费礼包",
	 -- 价格
	price =  0,
	 -- 超值比例
	valueRate =  5,
	 -- 奖励
	reward =  {{1,401,10},{1,3201,5}},
	 -- 每日限购次数
	count =  1
};

gGiftFish[102] = {
	 -- 键
	key =  102,
	 -- 名称
	name =  "钓鱼体力礼包",
	 -- 页签名
	tab =  "特惠礼包",
	 -- 价格
	price =  6,
	 -- 超值比例
	valueRate =  5,
	 -- 奖励
	reward =  {{1,401,60},{1,3201,40}},
	 -- 每日限购次数
	count =  1
};

gGiftFish[103] = {
	 -- 键
	key =  103,
	 -- 名称
	name =  "钓鱼体力礼包",
	 -- 页签名
	tab =  "进阶礼包",
	 -- 价格
	price =  30,
	 -- 超值比例
	valueRate =  5,
	 -- 奖励
	reward =  {{1,401,300},{1,3201,160}},
	 -- 每日限购次数
	count =  1
};

gGiftFish[104] = {
	 -- 键
	key =  104,
	 -- 名称
	name =  "钓鱼体力礼包",
	 -- 页签名
	tab =  "豪华礼包",
	 -- 价格
	price =  68,
	 -- 超值比例
	valueRate =  5,
	 -- 奖励
	reward =  {{1,401,680},{1,3201,340}},
	 -- 每日限购次数
	count =  1
};

gGiftFish[110] = {
	 -- 键
	key =  110,
	 -- 名称
	name =  "",
	 -- 页签名
	tab =  "打包购买",
	 -- 价格
	price =  98,
	 -- 超值比例
	valueRate =  6,
	 -- 奖励
	reward =  {},
	 -- 每日限购次数
	count =  1
};

return gGiftFish
