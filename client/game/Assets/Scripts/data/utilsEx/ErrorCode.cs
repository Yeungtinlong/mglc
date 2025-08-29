public static class ErrorCode
{
    // 默认错误码
    public const int ERROR_CODE_DEFAUTL = -1;
    
    // 正常
    public const int ERROR_CODE_OK = 0;
    
    // 资源不足
    public const int ERROR_CODE_RES_NOT_ENOUGH = 1;

    // 参数错误
    public const int ERROR_CODE_PARAM_INVALID = 2;

    // 倒计时未结束
    public const int ERROR_CODE_TIME_NOT_ENOUGH = 3;
    
    // 次数不够
    public const int ERROR_CODE_COUNT_NOT_ENOUGH = 4;
    
    // 兑换码无效
    public const int ERROR_CODE_PACK_INVALID = 5;
    
    // 兑换码已使用
    public const int ERROR_CODE_PACK_USED = 6;
    
    // 超过最大等级
    public const int ERROR_CODE_MAX_LEVEL = 7;
    
    // 资源不存在
    public const int ERROR_CODE_RES_NOT_EXIST = 8;
    
    // 超过最大限制次数
    public const int ERROR_CODE_MAX_NUM = 9;
    
    // 活动未开启
    public const int ERROR_CODE_ACTIVITY_NOT_OPEN = 12;
    
    // 数据改变
    public const int ERROR_CODE_DATA_CHANGE = 13;
    
    // 背包
    // 背包空间不足
    public const int ERROR_CODE_BAG_NOT_ENOUGH = 10300;
    
    // 英雄
    // 天赋点数不足
    public const int ERROR_CODE_HERO_TALENT_NOT_ENOUGH = 10401;
    
    // 没有满足条件的宝石可镶嵌
    public const int ERROR_CODE_HERO_STONE_NOT_ENOUTH = 10403;
    
    // 没有更高等级的宝石
    public const int ERROR_CODE_HERO_STONE_LEVEL_LOW = 10404;
    
    // 宝石槽位已满
    public const int ERROR_CODE_HERO_STONE_FULL = 10405;
    
    // 天赋未解锁
    public const int ERROR_CODE_HERO_TALENT_UNLOCK = 10406;
    
    // 天赋超过属性最大等级
    public const int ERROR_CODE_HERO_TALENT_EXCEED_ATTR_LEVEL = 10407;
    
    // 宝石锁定数超过最大值
    public const int ERROR_CODE_HERO_STONE_LOCK_EXCEED_NUM = 10408;
    
    // 天赋左侧达到最大值
    public const int ERROR_CODE_HERO_TALENT_LEFT_MAX = 10409;
    
    //宝箱升级最高英雄等级限制
    public const int ERROR_CODE_BOX_FREE_TIME_NOT_ENOUGH = 10201;
    public const int ERROR_CODE_BOX_MAX_HERO_LEVEL = 10202;
    
    // 战斗 
    // 英雄在战斗中
    public const int ERROR_CODE_BATTLE_IN_HERO = 10700;
    // 地点在战斗中
    public const int ERROR_CODE_BATTLE_IN_PLACE = 10701;
    // 爬塔已达最大层数
    public const int ERROR_CODE_BATTLE_TOWER_MAX_FLOOR = 10702;
    // 战斗服错误
    public const int ERROR_CODE_BATTLE_ERROR = 10705;
    // 竞技场保护时间
    public const int ERROR_CODE_ARENA_PROTECT = 10706;

    // 宠物栏位不足
    public const int ERROR_CODE_PET_NOT_ENOUGH = 10900;
}