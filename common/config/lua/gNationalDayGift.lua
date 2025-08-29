
-- gNationalDayGift.xlsx 国庆活动礼包表
local gNationalDayGift = {};

-- 数量
gNationalDayGift.count = 7;

-- key数组
gNationalDayGift.keys = {1,2,3,4,5,6,7};




gNationalDayGift[1] = {
	 -- 编号
	key =  1,
	 -- 礼包奖励
	reward =  {{1,401,20},{1,1901,10}},
	 -- 限购次数
	count =  1,
	 -- 解锁条件（积分）
	condition =  0,
	 -- 价格（RMB）
	price =  0
};

gNationalDayGift[2] = {
	 -- 编号
	key =  2,
	 -- 礼包奖励
	reward =  {{1,401,120},{1,3201,50}},
	 -- 限购次数
	count =  2,
	 -- 解锁条件（积分）
	condition =  0,
	 -- 价格（RMB）
	price =  6
};

gNationalDayGift[3] = {
	 -- 编号
	key =  3,
	 -- 礼包奖励
	reward =  {{1,401,360},{2,4004,2}},
	 -- 限购次数
	count =  2,
	 -- 解锁条件（积分）
	condition =  10,
	 -- 价格（RMB）
	price =  18
};

gNationalDayGift[4] = {
	 -- 编号
	key =  4,
	 -- 礼包奖励
	reward =  {{1,401,600},{2,7401,3}},
	 -- 限购次数
	count =  2,
	 -- 解锁条件（积分）
	condition =  10,
	 -- 价格（RMB）
	price =  30
};

gNationalDayGift[5] = {
	 -- 编号
	key =  5,
	 -- 礼包奖励
	reward =  {{1,401,1360},{1,901,888}},
	 -- 限购次数
	count =  2,
	 -- 解锁条件（积分）
	condition =  10,
	 -- 价格（RMB）
	price =  68
};

gNationalDayGift[6] = {
	 -- 编号
	key =  6,
	 -- 礼包奖励
	reward =  {{1,401,2560},{2,4005,7}},
	 -- 限购次数
	count =  3,
	 -- 解锁条件（积分）
	condition =  10,
	 -- 价格（RMB）
	price =  128
};

gNationalDayGift[7] = {
	 -- 编号
	key =  7,
	 -- 礼包奖励
	reward =  {{1,401,6560},{2,7402,4}},
	 -- 限购次数
	count =  3,
	 -- 解锁条件（积分）
	condition =  10,
	 -- 价格（RMB）
	price =  328
};

return gNationalDayGift
