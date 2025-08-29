
-- gGameHubTask.xlsx 游戏圈任务表
local gGameHubTask = {};

-- 数量
gGameHubTask.count = 3;

-- key数组
gGameHubTask.keys = {1,2,3};




gGameHubTask[1] = {
	 -- 编号
	key =  1,
	 -- 任务描述
	describe =  "加入游戏圈",
	 -- 是否重置
	reset =  0,
	 -- 任务条件
	condition =  {1},
	 -- 目标数量
	num =  1,
	 -- 奖励
	reward =  {{1,401,100},{1,4201,3}}
};

gGameHubTask[2] = {
	 -- 编号
	key =  2,
	 -- 任务描述
	describe =  "每日进入游戏圈",
	 -- 是否重置
	reset =  1,
	 -- 任务条件
	condition =  {},
	 -- 目标数量
	num =  1,
	 -- 奖励
	reward =  {{1,401,30}}
};

gGameHubTask[3] = {
	 -- 编号
	key =  3,
	 -- 任务描述
	describe =  "每日在游戏圈评论/点赞/发帖",
	 -- 是否重置
	reset =  1,
	 -- 任务条件
	condition =  {4,5,6},
	 -- 目标数量
	num =  1,
	 -- 奖励
	reward =  {{1,401,30}}
};

return gGameHubTask
