
-- gGuildBlessBuff.xlsx 祈福加持表
local gGuildBlessBuff = {};

-- 数量
gGuildBlessBuff.count = 5;

-- key数组
gGuildBlessBuff.keys = {1,2,3,4,5};




gGuildBlessBuff[1] = {
	 -- 加持层数
	floor =  1,
	 -- 需要祈福人数
	num =  4,
	 -- 加持参数
	para =  {{1,1}}
};

gGuildBlessBuff[2] = {
	 -- 加持层数
	floor =  2,
	 -- 需要祈福人数
	num =  8,
	 -- 加持参数
	para =  {{1,1},{2,1}}
};

gGuildBlessBuff[3] = {
	 -- 加持层数
	floor =  3,
	 -- 需要祈福人数
	num =  12,
	 -- 加持参数
	para =  {{1,1},{2,1},{3,1}}
};

gGuildBlessBuff[4] = {
	 -- 加持层数
	floor =  4,
	 -- 需要祈福人数
	num =  16,
	 -- 加持参数
	para =  {{1,2},{2,2},{3,2}}
};

gGuildBlessBuff[5] = {
	 -- 加持层数
	floor =  5,
	 -- 需要祈福人数
	num =  20,
	 -- 加持参数
	para =  {{1,3},{2,3},{3,3}}
};

return gGuildBlessBuff
