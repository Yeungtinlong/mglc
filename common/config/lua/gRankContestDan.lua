
-- gRankContestDan.xlsx 古神战场段位表
local gRankContestDan = {};

-- 数量
gRankContestDan.count = 6;

-- key数组
gRankContestDan.keys = {1,2,3,4,5,6};




gRankContestDan[1] = {
	 -- 键
	id =  1,
	 -- 段位
	dan =  1,
	 -- 段位名字
	name =  "传奇第一",
	 -- 单组人数
	playersNum =  1,
	 -- 前几晋级
	upPlayer =  0,
	 -- 第几名开始降级
	downPlayer =  0,
	 -- 结算后下降几个段位
	reDan =  3
};

gRankContestDan[2] = {
	 -- 键
	id =  2,
	 -- 段位
	dan =  2,
	 -- 段位名字
	name =  "传奇",
	 -- 单组人数
	playersNum =  6,
	 -- 前几晋级
	upPlayer =  1,
	 -- 第几名开始降级
	downPlayer =  5,
	 -- 结算后下降几个段位
	reDan =  2
};

gRankContestDan[3] = {
	 -- 键
	id =  3,
	 -- 段位
	dan =  3,
	 -- 段位名字
	name =  "星耀",
	 -- 单组人数
	playersNum =  8,
	 -- 前几晋级
	upPlayer =  3,
	 -- 第几名开始降级
	downPlayer =  7,
	 -- 结算后下降几个段位
	reDan =  1
};

gRankContestDan[4] = {
	 -- 键
	id =  4,
	 -- 段位
	dan =  4,
	 -- 段位名字
	name =  "翡翠",
	 -- 单组人数
	playersNum =  8,
	 -- 前几晋级
	upPlayer =  3,
	 -- 第几名开始降级
	downPlayer =  7,
	 -- 结算后下降几个段位
	reDan =  1
};

gRankContestDan[5] = {
	 -- 键
	id =  5,
	 -- 段位
	dan =  5,
	 -- 段位名字
	name =  "黄金",
	 -- 单组人数
	playersNum =  10,
	 -- 前几晋级
	upPlayer =  3,
	 -- 第几名开始降级
	downPlayer =  8,
	 -- 结算后下降几个段位
	reDan =  1
};

gRankContestDan[6] = {
	 -- 键
	id =  6,
	 -- 段位
	dan =  6,
	 -- 段位名字
	name =  "白银",
	 -- 单组人数
	playersNum =  12,
	 -- 前几晋级
	upPlayer =  5,
	 -- 第几名开始降级
	downPlayer =  13,
	 -- 结算后下降几个段位
	reDan =  0
};

return gRankContestDan
