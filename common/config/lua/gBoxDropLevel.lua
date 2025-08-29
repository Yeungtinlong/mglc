
-- gBoxDropLevel.xlsx 宝箱等级掉落表
local gBoxDropLevel = {};

-- 数量
gBoxDropLevel.count = 8;

-- key数组
gBoxDropLevel.keys = {101,102,103,104,105,106,107,108};




gBoxDropLevel[101] = {
	 -- 键
	key =  101,
	 -- 宝箱等级
	level =  50,
	 -- 解锁掉落
	boxDropId =  1,
	 -- 每次开箱掉落概率
	rate =  0.08,
	 -- 每日掉落次数上限
	count =  10
};

gBoxDropLevel[102] = {
	 -- 键
	key =  102,
	 -- 宝箱等级
	level =  80,
	 -- 解锁掉落
	boxDropId =  2,
	 -- 每次开箱掉落概率
	rate =  0.08,
	 -- 每日掉落次数上限
	count =  15
};

gBoxDropLevel[103] = {
	 -- 键
	key =  103,
	 -- 宝箱等级
	level =  110,
	 -- 解锁掉落
	boxDropId =  3,
	 -- 每次开箱掉落概率
	rate =  0.08,
	 -- 每日掉落次数上限
	count =  20
};

gBoxDropLevel[104] = {
	 -- 键
	key =  104,
	 -- 宝箱等级
	level =  130,
	 -- 解锁掉落
	boxDropId =  4,
	 -- 每次开箱掉落概率
	rate =  0.08,
	 -- 每日掉落次数上限
	count =  25
};

gBoxDropLevel[105] = {
	 -- 键
	key =  105,
	 -- 宝箱等级
	level =  150,
	 -- 解锁掉落
	boxDropId =  5,
	 -- 每次开箱掉落概率
	rate =  0.08,
	 -- 每日掉落次数上限
	count =  30
};

gBoxDropLevel[106] = {
	 -- 键
	key =  106,
	 -- 宝箱等级
	level =  170,
	 -- 解锁掉落
	boxDropId =  6,
	 -- 每次开箱掉落概率
	rate =  0.08,
	 -- 每日掉落次数上限
	count =  30
};

gBoxDropLevel[107] = {
	 -- 键
	key =  107,
	 -- 宝箱等级
	level =  190,
	 -- 解锁掉落
	boxDropId =  7,
	 -- 每次开箱掉落概率
	rate =  0.08,
	 -- 每日掉落次数上限
	count =  30
};

gBoxDropLevel[108] = {
	 -- 键
	key =  108,
	 -- 宝箱等级
	level =  195,
	 -- 解锁掉落
	boxDropId =  8,
	 -- 每次开箱掉落概率
	rate =  0.08,
	 -- 每日掉落次数上限
	count =  30
};

return gBoxDropLevel
