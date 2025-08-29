using System;
using ShineEngine;
using SprotoType;

public partial class GServerDataControl
{
    // 竞技场每日数据刷新
    public const int GS2C_TYPE_ARENA_DAY_REFRESH = 100000;

    // 冒险战斗加速
    public const int GS2C_TYPE_ADVENTURE_SPEED = 100001;
    
    // 新的一天
    public const int GS2C_TYPE_NEW_DAY = 100002;
    
    // 统计资源产出/消耗
    public const int GS2C_TYPE_STAT_RES = 100003;
    
    // 签到数据
    public const int GS2C_TYPE_SIGN= 100004;
    
    // 支付总金额
    public const int GS2C_TYPE_MONEY= 100005;
    
    // 竞技场挑战券在线时间刷新
    public const int GS2C_TYPE_ARENA_ONLINETIME_REFRESH= 100006;
    
    // 广播消息
    public const int GS2C_TYPE_BROADCAST = 100007;
    
    // 工会体力消息
    public const int UNION_ENERGY_DATA = 100008;
    
    // 新版工会体力消息
    public const int UNION_ENERGY_NEW_DATA = 100009;
    
    // 工会排名奖励消息
    public const int UNION_RANK_REWARD_DATA = 100010;
    
    // 玩家数据
    public const int GS2C_TYPE_PLAYER_DATA = 100011;
    
    // 天赋数据
    public const int GS2C_TYPE_HERO_TALENT_DATA = 100012;
    
    // 庆典活动
    public const int GS2C_TYPE_NATIONAL_DAY_DATA = 100013;
    
    // 转盘数据
    public const int GS2C_TYPE_ROULETTE_DATA = 100014;
    
    // 累计充值
    public const int GS2C_TYPE_TOTAL_RECHARGE_DATA = 100015;
    
    // 跨服竞技场被打日志
    public const int GS2C_TYPE_KFARENA_RECORD_DATA = 100016;
    
    // 每日充值
    public const int GS2C_TYPE_DAY_RECHARGE_DATA = 100017;
    
    // 玩家公会数据
    public const int GS2C_TYPE_PLAYER_GUILD_DATA = 100018;
    
    // 传奇竞技场
    public const int GS2C_TYPE_LEGEND_ARENA_GUILD_DATA = 100019;
    
    // 公会战
    public const int GS2C_TYPE_GUILD_BATTLE_DATA = 100020;
    
    // 春节累充
    public const int GS2C_TYPE_NEW_YEAR_RECHARGE_DATA = 100021;
    
    // 多服排位赛
    public const int GS2C_TYPE_RANK_CONTEST_DATA = 100023;
    
    // 多服排位赛--日志数据
    public const int GS2C_TYPE_RANK_CONTEST_RECORD_DATA = 100024;
    
    // 多服排位赛--轮结束
    public const int GS2C_TYPE_RANK_CONTEST_LOOP_END_DATA = 100025;
    
    // 翅膀--翅膀数据
    public const int GS2C_TYPE_WING_DATA = 100026;
    
    // 魔王讨伐数据
    public const int GS2C_TYPE_BREAK_MONSTER_DATA = 100027;
    
    // 塔罗牌
    public const int GS2C_TYPE_TAROT_DATA = 100028;
    
    // 商店皮肤
    public const int GS2C_TYPE_SKIN_DATA = 100029;
}