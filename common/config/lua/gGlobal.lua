
-- gGlobal.xlsx 全局配置表
local gGlobal = {};

-- 每个账号一个区服可拥有的角色数目(合服不影响每个被合区服的拥有角色数目)
gGlobal.ownPlayerNum = 1;

-- 角色名字上限数目(机器字)
gGlobal.playerNameLength = 14;

-- 角色名字是否使用区服ID作为前缀,如(s1.张三)
gGlobal.isNameUseAreaIDAsFront = 1;

-- 角色名字是否可以重名
gGlobal.canPlayerNameRepeat = 0;

-- 客户端离线事务，每日可修改时间的次数
gGlobal.clientOfflineWorkTimeChangeDailyNum = 1;

-- 显示网络延迟圈圈最小间隔(ms)
gGlobal.showNetDelayMinTime = 1000;

-- 显示网络延迟圈圈最大超时时间(ms)
gGlobal.showNetDelayMaxTime = 10000;

-- 激活码长度
gGlobal.activationCodeLength = 11;

-- 激活码是否使用批次(每批次每个玩家只能用一次)
gGlobal.activationCodeUseBatch = 0;

-- 游戏信息日志保留时间(玩家自身)(day)
gGlobal.infoLogKeepTime = 7;

-- 游戏信息日志保留数目(玩家自身)
gGlobal.infoLogKeepNum = 200;

-- 客户端随机种子数目
gGlobal.clientRandomSeedNum = 100;

-- 翻页显示插件每页CD(s)
gGlobal.pageToolShowCD = 5;

-- 大Float数字每段位数(3为千,4为万)
gGlobal.bigFloatWei = 3;

-- 测试多语言
gGlobal.strtest = "asdfasfad";


return gGlobal
