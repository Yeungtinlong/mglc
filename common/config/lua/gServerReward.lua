
-- gServerReward.xlsx 跨服竞技排名奖励
local gServerReward = {};

-- 数量
gServerReward.count = 60;

-- key数组
gServerReward.keys = {1,2,3,4,5,6,7,8,9,10,101,102,103,104,105,106,107,108,109,110,201,202,203,204,205,206,207,208,209,210,301,302,303,304,305,306,307,308,309,310,401,402,403,404,405,406,407,408,409,410,501,502,503,504,505,506,507,508,509,510};




gServerReward[1] = {
	 -- 键
	key =  1,
	 -- 奖励类型
	type =  0,
	 -- 职业
	professionId =  0,
	 -- 排名区间上
	rankUp =  1,
	 -- 排名区间下
	rankDown =  1,
	 -- 奖励物品ID组
	reward =  {{1,401,400},{1,2601,600}}
};

gServerReward[2] = {
	 -- 键
	key =  2,
	 -- 奖励类型
	type =  0,
	 -- 职业
	professionId =  0,
	 -- 排名区间上
	rankUp =  2,
	 -- 排名区间下
	rankDown =  2,
	 -- 奖励物品ID组
	reward =  {{1,401,350},{1,2601,500}}
};

gServerReward[3] = {
	 -- 键
	key =  3,
	 -- 奖励类型
	type =  0,
	 -- 职业
	professionId =  0,
	 -- 排名区间上
	rankUp =  3,
	 -- 排名区间下
	rankDown =  3,
	 -- 奖励物品ID组
	reward =  {{1,401,300},{1,2601,400}}
};

gServerReward[4] = {
	 -- 键
	key =  4,
	 -- 奖励类型
	type =  0,
	 -- 职业
	professionId =  0,
	 -- 排名区间上
	rankUp =  4,
	 -- 排名区间下
	rankDown =  4,
	 -- 奖励物品ID组
	reward =  {{1,401,250},{1,2601,300}}
};

gServerReward[5] = {
	 -- 键
	key =  5,
	 -- 奖励类型
	type =  0,
	 -- 职业
	professionId =  0,
	 -- 排名区间上
	rankUp =  5,
	 -- 排名区间下
	rankDown =  10,
	 -- 奖励物品ID组
	reward =  {{1,401,200},{1,2601,200}}
};

gServerReward[6] = {
	 -- 键
	key =  6,
	 -- 奖励类型
	type =  0,
	 -- 职业
	professionId =  0,
	 -- 排名区间上
	rankUp =  11,
	 -- 排名区间下
	rankDown =  20,
	 -- 奖励物品ID组
	reward =  {{1,401,100},{1,2601,100}}
};

gServerReward[7] = {
	 -- 键
	key =  7,
	 -- 奖励类型
	type =  0,
	 -- 职业
	professionId =  0,
	 -- 排名区间上
	rankUp =  21,
	 -- 排名区间下
	rankDown =  50,
	 -- 奖励物品ID组
	reward =  {{1,401,30},{1,2601,50}}
};

gServerReward[8] = {
	 -- 键
	key =  8,
	 -- 奖励类型
	type =  0,
	 -- 职业
	professionId =  0,
	 -- 排名区间上
	rankUp =  51,
	 -- 排名区间下
	rankDown =  100,
	 -- 奖励物品ID组
	reward =  {{1,401,15},{1,2601,25}}
};

gServerReward[9] = {
	 -- 键
	key =  9,
	 -- 奖励类型
	type =  0,
	 -- 职业
	professionId =  0,
	 -- 排名区间上
	rankUp =  101,
	 -- 排名区间下
	rankDown =  200,
	 -- 奖励物品ID组
	reward =  {{1,401,10},{1,2601,10}}
};

gServerReward[10] = {
	 -- 键
	key =  10,
	 -- 奖励类型
	type =  0,
	 -- 职业
	professionId =  0,
	 -- 排名区间上
	rankUp =  201,
	 -- 排名区间下
	rankDown =  1000,
	 -- 奖励物品ID组
	reward =  {{1,401,5},{1,2601,5}}
};

gServerReward[101] = {
	 -- 键
	key =  101,
	 -- 奖励类型
	type =  1,
	 -- 职业
	professionId =  1,
	 -- 排名区间上
	rankUp =  1,
	 -- 排名区间下
	rankDown =  1,
	 -- 奖励物品ID组
	reward =  {{1,401,3000},{1,2602,10},{2,4005,1},{7,401,1}}
};

gServerReward[102] = {
	 -- 键
	key =  102,
	 -- 奖励类型
	type =  1,
	 -- 职业
	professionId =  1,
	 -- 排名区间上
	rankUp =  2,
	 -- 排名区间下
	rankDown =  2,
	 -- 奖励物品ID组
	reward =  {{1,401,2000},{1,2602,8},{2,4004,2},{7,405,1}}
};

gServerReward[103] = {
	 -- 键
	key =  103,
	 -- 奖励类型
	type =  1,
	 -- 职业
	professionId =  1,
	 -- 排名区间上
	rankUp =  3,
	 -- 排名区间下
	rankDown =  3,
	 -- 奖励物品ID组
	reward =  {{1,401,1500},{1,2602,7},{2,4004,1},{7,409,1}}
};

gServerReward[104] = {
	 -- 键
	key =  104,
	 -- 奖励类型
	type =  1,
	 -- 职业
	professionId =  1,
	 -- 排名区间上
	rankUp =  4,
	 -- 排名区间下
	rankDown =  4,
	 -- 奖励物品ID组
	reward =  {{1,401,1000},{1,2602,6},{2,4004,1}}
};

gServerReward[105] = {
	 -- 键
	key =  105,
	 -- 奖励类型
	type =  1,
	 -- 职业
	professionId =  1,
	 -- 排名区间上
	rankUp =  5,
	 -- 排名区间下
	rankDown =  10,
	 -- 奖励物品ID组
	reward =  {{1,401,800},{1,2602,5}}
};

gServerReward[106] = {
	 -- 键
	key =  106,
	 -- 奖励类型
	type =  1,
	 -- 职业
	professionId =  1,
	 -- 排名区间上
	rankUp =  11,
	 -- 排名区间下
	rankDown =  20,
	 -- 奖励物品ID组
	reward =  {{1,401,600},{1,2602,4}}
};

gServerReward[107] = {
	 -- 键
	key =  107,
	 -- 奖励类型
	type =  1,
	 -- 职业
	professionId =  1,
	 -- 排名区间上
	rankUp =  21,
	 -- 排名区间下
	rankDown =  50,
	 -- 奖励物品ID组
	reward =  {{1,401,300},{1,2602,3}}
};

gServerReward[108] = {
	 -- 键
	key =  108,
	 -- 奖励类型
	type =  1,
	 -- 职业
	professionId =  1,
	 -- 排名区间上
	rankUp =  51,
	 -- 排名区间下
	rankDown =  100,
	 -- 奖励物品ID组
	reward =  {{1,401,200},{1,2602,2}}
};

gServerReward[109] = {
	 -- 键
	key =  109,
	 -- 奖励类型
	type =  1,
	 -- 职业
	professionId =  1,
	 -- 排名区间上
	rankUp =  101,
	 -- 排名区间下
	rankDown =  200,
	 -- 奖励物品ID组
	reward =  {{1,401,100},{1,2602,1}}
};

gServerReward[110] = {
	 -- 键
	key =  110,
	 -- 奖励类型
	type =  1,
	 -- 职业
	professionId =  1,
	 -- 排名区间上
	rankUp =  201,
	 -- 排名区间下
	rankDown =  1000,
	 -- 奖励物品ID组
	reward =  {{1,401,50},{1,2602,1}}
};

gServerReward[201] = {
	 -- 键
	key =  201,
	 -- 奖励类型
	type =  1,
	 -- 职业
	professionId =  2,
	 -- 排名区间上
	rankUp =  1,
	 -- 排名区间下
	rankDown =  1,
	 -- 奖励物品ID组
	reward =  {{1,401,3000},{1,2602,10},{2,4005,1},{7,402,1}}
};

gServerReward[202] = {
	 -- 键
	key =  202,
	 -- 奖励类型
	type =  1,
	 -- 职业
	professionId =  2,
	 -- 排名区间上
	rankUp =  2,
	 -- 排名区间下
	rankDown =  2,
	 -- 奖励物品ID组
	reward =  {{1,401,2000},{1,2602,8},{2,4004,2},{7,406,1}}
};

gServerReward[203] = {
	 -- 键
	key =  203,
	 -- 奖励类型
	type =  1,
	 -- 职业
	professionId =  2,
	 -- 排名区间上
	rankUp =  3,
	 -- 排名区间下
	rankDown =  3,
	 -- 奖励物品ID组
	reward =  {{1,401,1500},{1,2602,7},{2,4004,1},{7,410,1}}
};

gServerReward[204] = {
	 -- 键
	key =  204,
	 -- 奖励类型
	type =  1,
	 -- 职业
	professionId =  2,
	 -- 排名区间上
	rankUp =  4,
	 -- 排名区间下
	rankDown =  4,
	 -- 奖励物品ID组
	reward =  {{1,401,1000},{1,2602,6},{2,4004,1}}
};

gServerReward[205] = {
	 -- 键
	key =  205,
	 -- 奖励类型
	type =  1,
	 -- 职业
	professionId =  2,
	 -- 排名区间上
	rankUp =  5,
	 -- 排名区间下
	rankDown =  10,
	 -- 奖励物品ID组
	reward =  {{1,401,800},{1,2602,5}}
};

gServerReward[206] = {
	 -- 键
	key =  206,
	 -- 奖励类型
	type =  1,
	 -- 职业
	professionId =  2,
	 -- 排名区间上
	rankUp =  11,
	 -- 排名区间下
	rankDown =  20,
	 -- 奖励物品ID组
	reward =  {{1,401,600},{1,2602,4}}
};

gServerReward[207] = {
	 -- 键
	key =  207,
	 -- 奖励类型
	type =  1,
	 -- 职业
	professionId =  2,
	 -- 排名区间上
	rankUp =  21,
	 -- 排名区间下
	rankDown =  50,
	 -- 奖励物品ID组
	reward =  {{1,401,300},{1,2602,3}}
};

gServerReward[208] = {
	 -- 键
	key =  208,
	 -- 奖励类型
	type =  1,
	 -- 职业
	professionId =  2,
	 -- 排名区间上
	rankUp =  51,
	 -- 排名区间下
	rankDown =  100,
	 -- 奖励物品ID组
	reward =  {{1,401,200},{1,2602,2}}
};

gServerReward[209] = {
	 -- 键
	key =  209,
	 -- 奖励类型
	type =  1,
	 -- 职业
	professionId =  2,
	 -- 排名区间上
	rankUp =  101,
	 -- 排名区间下
	rankDown =  200,
	 -- 奖励物品ID组
	reward =  {{1,401,100},{1,2602,1}}
};

gServerReward[210] = {
	 -- 键
	key =  210,
	 -- 奖励类型
	type =  1,
	 -- 职业
	professionId =  2,
	 -- 排名区间上
	rankUp =  201,
	 -- 排名区间下
	rankDown =  1000,
	 -- 奖励物品ID组
	reward =  {{1,401,50},{1,2602,1}}
};

gServerReward[301] = {
	 -- 键
	key =  301,
	 -- 奖励类型
	type =  1,
	 -- 职业
	professionId =  3,
	 -- 排名区间上
	rankUp =  1,
	 -- 排名区间下
	rankDown =  1,
	 -- 奖励物品ID组
	reward =  {{1,401,3000},{1,2602,10},{2,4005,1},{7,403,1}}
};

gServerReward[302] = {
	 -- 键
	key =  302,
	 -- 奖励类型
	type =  1,
	 -- 职业
	professionId =  3,
	 -- 排名区间上
	rankUp =  2,
	 -- 排名区间下
	rankDown =  2,
	 -- 奖励物品ID组
	reward =  {{1,401,2000},{1,2602,8},{2,4004,2},{7,407,1}}
};

gServerReward[303] = {
	 -- 键
	key =  303,
	 -- 奖励类型
	type =  1,
	 -- 职业
	professionId =  3,
	 -- 排名区间上
	rankUp =  3,
	 -- 排名区间下
	rankDown =  3,
	 -- 奖励物品ID组
	reward =  {{1,401,1500},{1,2602,7},{2,4004,1},{7,411,1}}
};

gServerReward[304] = {
	 -- 键
	key =  304,
	 -- 奖励类型
	type =  1,
	 -- 职业
	professionId =  3,
	 -- 排名区间上
	rankUp =  4,
	 -- 排名区间下
	rankDown =  4,
	 -- 奖励物品ID组
	reward =  {{1,401,1000},{1,2602,6},{2,4004,1}}
};

gServerReward[305] = {
	 -- 键
	key =  305,
	 -- 奖励类型
	type =  1,
	 -- 职业
	professionId =  3,
	 -- 排名区间上
	rankUp =  5,
	 -- 排名区间下
	rankDown =  10,
	 -- 奖励物品ID组
	reward =  {{1,401,800},{1,2602,5}}
};

gServerReward[306] = {
	 -- 键
	key =  306,
	 -- 奖励类型
	type =  1,
	 -- 职业
	professionId =  3,
	 -- 排名区间上
	rankUp =  11,
	 -- 排名区间下
	rankDown =  20,
	 -- 奖励物品ID组
	reward =  {{1,401,600},{1,2602,4}}
};

gServerReward[307] = {
	 -- 键
	key =  307,
	 -- 奖励类型
	type =  1,
	 -- 职业
	professionId =  3,
	 -- 排名区间上
	rankUp =  21,
	 -- 排名区间下
	rankDown =  50,
	 -- 奖励物品ID组
	reward =  {{1,401,300},{1,2602,3}}
};

gServerReward[308] = {
	 -- 键
	key =  308,
	 -- 奖励类型
	type =  1,
	 -- 职业
	professionId =  3,
	 -- 排名区间上
	rankUp =  51,
	 -- 排名区间下
	rankDown =  100,
	 -- 奖励物品ID组
	reward =  {{1,401,200},{1,2602,2}}
};

gServerReward[309] = {
	 -- 键
	key =  309,
	 -- 奖励类型
	type =  1,
	 -- 职业
	professionId =  3,
	 -- 排名区间上
	rankUp =  101,
	 -- 排名区间下
	rankDown =  200,
	 -- 奖励物品ID组
	reward =  {{1,401,100},{1,2602,1}}
};

gServerReward[310] = {
	 -- 键
	key =  310,
	 -- 奖励类型
	type =  1,
	 -- 职业
	professionId =  3,
	 -- 排名区间上
	rankUp =  201,
	 -- 排名区间下
	rankDown =  1000,
	 -- 奖励物品ID组
	reward =  {{1,401,50},{1,2602,1}}
};

gServerReward[401] = {
	 -- 键
	key =  401,
	 -- 奖励类型
	type =  1,
	 -- 职业
	professionId =  4,
	 -- 排名区间上
	rankUp =  1,
	 -- 排名区间下
	rankDown =  1,
	 -- 奖励物品ID组
	reward =  {{1,401,3000},{1,2602,10},{2,4005,1},{7,404,1}}
};

gServerReward[402] = {
	 -- 键
	key =  402,
	 -- 奖励类型
	type =  1,
	 -- 职业
	professionId =  4,
	 -- 排名区间上
	rankUp =  2,
	 -- 排名区间下
	rankDown =  2,
	 -- 奖励物品ID组
	reward =  {{1,401,2000},{1,2602,8},{2,4004,2},{7,408,1}}
};

gServerReward[403] = {
	 -- 键
	key =  403,
	 -- 奖励类型
	type =  1,
	 -- 职业
	professionId =  4,
	 -- 排名区间上
	rankUp =  3,
	 -- 排名区间下
	rankDown =  3,
	 -- 奖励物品ID组
	reward =  {{1,401,1500},{1,2602,7},{2,4004,1},{7,412,1}}
};

gServerReward[404] = {
	 -- 键
	key =  404,
	 -- 奖励类型
	type =  1,
	 -- 职业
	professionId =  4,
	 -- 排名区间上
	rankUp =  4,
	 -- 排名区间下
	rankDown =  4,
	 -- 奖励物品ID组
	reward =  {{1,401,1000},{1,2602,6},{2,4004,1}}
};

gServerReward[405] = {
	 -- 键
	key =  405,
	 -- 奖励类型
	type =  1,
	 -- 职业
	professionId =  4,
	 -- 排名区间上
	rankUp =  5,
	 -- 排名区间下
	rankDown =  10,
	 -- 奖励物品ID组
	reward =  {{1,401,800},{1,2602,5}}
};

gServerReward[406] = {
	 -- 键
	key =  406,
	 -- 奖励类型
	type =  1,
	 -- 职业
	professionId =  4,
	 -- 排名区间上
	rankUp =  11,
	 -- 排名区间下
	rankDown =  20,
	 -- 奖励物品ID组
	reward =  {{1,401,600},{1,2602,4}}
};

gServerReward[407] = {
	 -- 键
	key =  407,
	 -- 奖励类型
	type =  1,
	 -- 职业
	professionId =  4,
	 -- 排名区间上
	rankUp =  21,
	 -- 排名区间下
	rankDown =  50,
	 -- 奖励物品ID组
	reward =  {{1,401,300},{1,2602,3}}
};

gServerReward[408] = {
	 -- 键
	key =  408,
	 -- 奖励类型
	type =  1,
	 -- 职业
	professionId =  4,
	 -- 排名区间上
	rankUp =  51,
	 -- 排名区间下
	rankDown =  100,
	 -- 奖励物品ID组
	reward =  {{1,401,200},{1,2602,2}}
};

gServerReward[409] = {
	 -- 键
	key =  409,
	 -- 奖励类型
	type =  1,
	 -- 职业
	professionId =  4,
	 -- 排名区间上
	rankUp =  101,
	 -- 排名区间下
	rankDown =  200,
	 -- 奖励物品ID组
	reward =  {{1,401,100},{1,2602,1}}
};

gServerReward[410] = {
	 -- 键
	key =  410,
	 -- 奖励类型
	type =  1,
	 -- 职业
	professionId =  4,
	 -- 排名区间上
	rankUp =  201,
	 -- 排名区间下
	rankDown =  1000,
	 -- 奖励物品ID组
	reward =  {{1,401,50},{1,2602,1}}
};

gServerReward[501] = {
	 -- 键
	key =  501,
	 -- 奖励类型
	type =  1,
	 -- 职业
	professionId =  5,
	 -- 排名区间上
	rankUp =  1,
	 -- 排名区间下
	rankDown =  1,
	 -- 奖励物品ID组
	reward =  {{1,401,3000},{1,2602,10},{2,4005,1},{7,413,1}}
};

gServerReward[502] = {
	 -- 键
	key =  502,
	 -- 奖励类型
	type =  1,
	 -- 职业
	professionId =  5,
	 -- 排名区间上
	rankUp =  2,
	 -- 排名区间下
	rankDown =  2,
	 -- 奖励物品ID组
	reward =  {{1,401,2000},{1,2602,8},{2,4004,2},{7,414,1}}
};

gServerReward[503] = {
	 -- 键
	key =  503,
	 -- 奖励类型
	type =  1,
	 -- 职业
	professionId =  5,
	 -- 排名区间上
	rankUp =  3,
	 -- 排名区间下
	rankDown =  3,
	 -- 奖励物品ID组
	reward =  {{1,401,1500},{1,2602,7},{2,4004,1},{7,415,1}}
};

gServerReward[504] = {
	 -- 键
	key =  504,
	 -- 奖励类型
	type =  1,
	 -- 职业
	professionId =  5,
	 -- 排名区间上
	rankUp =  4,
	 -- 排名区间下
	rankDown =  4,
	 -- 奖励物品ID组
	reward =  {{1,401,1000},{1,2602,6},{2,4004,1}}
};

gServerReward[505] = {
	 -- 键
	key =  505,
	 -- 奖励类型
	type =  1,
	 -- 职业
	professionId =  5,
	 -- 排名区间上
	rankUp =  5,
	 -- 排名区间下
	rankDown =  10,
	 -- 奖励物品ID组
	reward =  {{1,401,800},{1,2602,5}}
};

gServerReward[506] = {
	 -- 键
	key =  506,
	 -- 奖励类型
	type =  1,
	 -- 职业
	professionId =  5,
	 -- 排名区间上
	rankUp =  11,
	 -- 排名区间下
	rankDown =  20,
	 -- 奖励物品ID组
	reward =  {{1,401,600},{1,2602,4}}
};

gServerReward[507] = {
	 -- 键
	key =  507,
	 -- 奖励类型
	type =  1,
	 -- 职业
	professionId =  5,
	 -- 排名区间上
	rankUp =  21,
	 -- 排名区间下
	rankDown =  50,
	 -- 奖励物品ID组
	reward =  {{1,401,300},{1,2602,3}}
};

gServerReward[508] = {
	 -- 键
	key =  508,
	 -- 奖励类型
	type =  1,
	 -- 职业
	professionId =  5,
	 -- 排名区间上
	rankUp =  51,
	 -- 排名区间下
	rankDown =  100,
	 -- 奖励物品ID组
	reward =  {{1,401,200},{1,2602,2}}
};

gServerReward[509] = {
	 -- 键
	key =  509,
	 -- 奖励类型
	type =  1,
	 -- 职业
	professionId =  5,
	 -- 排名区间上
	rankUp =  101,
	 -- 排名区间下
	rankDown =  200,
	 -- 奖励物品ID组
	reward =  {{1,401,100},{1,2602,1}}
};

gServerReward[510] = {
	 -- 键
	key =  510,
	 -- 奖励类型
	type =  1,
	 -- 职业
	professionId =  5,
	 -- 排名区间上
	rankUp =  201,
	 -- 排名区间下
	rankDown =  1000,
	 -- 奖励物品ID组
	reward =  {{1,401,50},{1,2602,1}}
};

return gServerReward
