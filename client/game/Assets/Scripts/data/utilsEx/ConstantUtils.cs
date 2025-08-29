/// <summary>
/// 常量
/// </summary>
public class ConstantUtils
{
    /// <summary>
    /// 按钮缩放系数
    /// </summary>
    public const float btnScale = 0.9F;

    /// <summary>
    /// 长按时间
    /// </summary>
    public const float longPressTime = 0.3F;

    public const int hundredI = 100;
    public const float hundredF = 100F;
    public const double hundredD = 100D;

    public const int thousand = 1000;
    public const float thousandF = 1000F;
    
    /// <summary>
    /// 最小精灵鼠
    /// </summary>
    public const int minSpriteNum = 3;

    public const int no = 0;
    public const int yes = 1;

    /// <summary>
    /// Pvp同步时间间隔
    /// </summary>
    public const long pvpSyncTime = 2000;
    
    /// <summary>
    /// 最大天赋数
    /// </summary>
    public const int maxTalentNum = 6;

    public const int zero = 0;
    public const int one = 1;
    public const int two = 2;
    public const int three = 3;
    public const int four = 4;
    public const int five = 5;
    public const int ten = 10;

    /// <summary>
    /// 默认玩家名字
    /// </summary>
    public const string defaultName = "玩家";

    /// <summary>
    /// 数值误差范围
    /// </summary>
    public const float mistakeNum = 0.0001F;

    /// <summary>
    /// 最大标记Id
    /// </summary>
    public const int maxFlagId = 10;

    /// <summary>
    /// 默认标记Id(仅排序使用)
    /// </summary>
    public const int defaultSortFlagId = 9999;

    /// <summary>
    /// 自动战斗延迟操作时间
    /// </summary>
    public const int battleAutoDelayTime = 500;

    /// <summary>
    /// 不可领取 可领取 已领取
    /// </summary>
    public const int noReceive = 1;
    public const int canReceive = 2;
    public const int haveReceive = 3;
    
    /// <summary>
    /// 训练属性
    /// </summary>
    public static string[] trainNormalAttrArr = {"物理攻击", "火焰攻击", "冰霜攻击", "毒素攻击", "生命值", "生命恢复"};
    
    /// <summary>
    /// 宝石加成属性
    /// </summary>
    public static string[] stoneAttrArr = {"hp", "hpRecover", "physics", "fire", "ice", "poison", "damageAdd", "damageReduce"};

    /// <summary>
    /// 宝石融合需要数量
    /// </summary>
    public static int stoneMergeNum = 3;
    
    /// <summary>
    /// 每日商店商品数量
    /// </summary>
    public static int shopDailyNum = 6;

    // buff执行时机
    public static string seemonster = "seemonster";// 看到怪物时

    // 眩晕
    public static string dizziness = "dizziness";
    // 重伤
    public static string wound = "wound";
    // 禁锢
    public static string imprison = "imprison";
    // 沉默
    public static string silence = "silence";
    // 抑制
    public static string inhibition = "inhibition";
    
    // 免疫眩晕
    public static string immunityDizziness = "immunityDizziness";
    public static string immunityWound = "immunityWound";
    public static string immunityImprison = "immunityImprison";
    public static string immunitySilence = "immunitySilence";
    public static string immunityInhibition = "immunityInhibition";
   

    public static string battleHeroRes = "battle_hero_";
    public static string battleMonsterRes = "battle_monster_";

    // 解锁/未解锁透明度
    public static float lockAlpha = 0.5F;
    public static float unlockAlpha = 1F;

    public static string unopenMsg = "功能未开启，敬请期待";
    public static string unopenMsg1 = "敬请期待";

    // 普通模式战斗唯一标识
    public static long normalBattleSerialId = 1;
    
    // 默认一页几条数据
    public static int defaultPage = 1;
    public static int defaultPageNum = 10;
    // 竞技场最多显示多少页数据
    public static int arenaMaxPage = 10;
    
    // 默认宝箱品质
    public static int defaultBoxQuality = 3;
    
    // 微信游戏圈url
    public static string gameCircleUrl = "https://game.weixin.qq.com/cgi-bin/comm/openlink" +
                                         "?auth_appid=wx62d9035fd4fd2059&url=https%3A%2F%2Fgame.weixin.qq.com%2F" +
                                         "cgi-bin%2Fh5%2Fstatic%2Fcirclecenter%2Fmixed_circle.html%3F" +
                                         "tab_id%3D7%26appid%3Dwxf1bcf169f4508e85%26ssid%3D46%23wechat_redirect";
    // 特惠礼包体力商品配置表id
    public static int cheapGiftPowerConfigId = 209;
    public static int dayCheapGiftPowerConfigId = 109;
    
    // 钓鱼礼包相关id
    public static int fishGiftPackBuyId = 110;
    public static int fishGiftFreeId = 101;
    
    // 免费广告商品id
    public static int freeAdProductId = 119;

    // 动能appid
    public static int dnAppid = 39694;

    // 即时通信appid
    public static long IM_APPID = 1600006801;

    // 职业
    public static string[] profession = new[] {"", "肉盾","战士","法师","刺客","射手","辅助"};
    public static string[] professionTag = new[] {"", "承伤","破阵","切入","群攻","持续输出","爆发输出","召唤","治疗","增益","减益","控制","净化","驱散"};
    
    // 默认主角di
    public static int defauleMainHeroId = 1;
    
    // 战场单位posIndex
    public static int npcBatllePosStationIndex = 6;
    
    // 战斗最大可选择卡牌列表
    public static int battleMaxCardCount = 5;

    // 挂机奖励广告
    public static int adIdleQuick = 1;
}
