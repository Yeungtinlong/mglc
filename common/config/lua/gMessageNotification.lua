
-- gMessageNotification.xlsx 通知表
local gMessageNotification = {};

-- 数量
gMessageNotification.count = 3;

-- key数组
gMessageNotification.keys = {1,2,3};




gMessageNotification[1] = {
	 -- 键
	key =  1,
	 -- 模板ID
	template =  "xV_yofsKB2ogcfQJAgDeLONvzgePDB2IhH0EQawEP2o",
	 -- 标题
	title =  "英雄体力回满",
	 -- 内容
	content =  "",
	 -- 触发时机
	type =  0,
	 -- 触发类型
	para =  0,
	 -- 再次触发间隔时间
	IntervalTime =  0
};

gMessageNotification[2] = {
	 -- 键
	key =  2,
	 -- 模板ID
	template =  "bLmcuzI31VCsU9N4J3b1jFRxLSJwbHbPNbAcSZLdshM",
	 -- 标题
	title =  "离线达到最大时间",
	 -- 内容
	content =  "",
	 -- 触发时机
	type =  0,
	 -- 触发类型
	para =  0,
	 -- 再次触发间隔时间
	IntervalTime =  0
};

gMessageNotification[3] = {
	 -- 键
	key =  3,
	 -- 模板ID
	template =  "OIqUNoZdbkceYe2XZeSkumhtjmiIfOr8jOy2h2vRYBY",
	 -- 标题
	title =  "古神战场新一轮开启",
	 -- 内容
	content =  "",
	 -- 触发时机
	type =  0,
	 -- 触发类型
	para =  0,
	 -- 再次触发间隔时间
	IntervalTime =  0
};

return gMessageNotification
