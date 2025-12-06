using MemoryPack;
using ShineEngine;

/// <summary>
/// 枚举工具类
/// </summary>
public partial class EnumUtils
{
}



public class AttributeItemData
{
    public int tag;
    public float srcValue;
}

public class EquipAttributeItemData
{
    public AttributeItemData attributeItemData;

    public float rate;
}

/// <summary>
/// 属性计算方式 TODO:修改到配置表
/// </summary>
public class EnumAttrbuteMergeCalcType
{
    public const string mulValue = "mulValue"; //乘改变当前值
    public const string addValue = "addValue"; //加改变当前值
    public const string subValue = "subValue"; //减改变当前值
    public const string mulMax = "mulMax"; //乘法最大值
    public const string addMax = "addMax"; //加法最大值
}

/// <summary>
/// 关联属性关联类型 TODO:修改到配置表
/// </summary>
public class EnumAttributeLinkType
{
    public const string own = "own";
    public const string other = "other";
}

/// <summary>
/// 战斗模式
/// </summary>
public class EnumBattleMode
{
    // 未选择
    public const int none = 0;

    // 关卡
    public const int level = 1;

    /// <summary>
    /// 是否关卡模式
    /// </summary>
    /// <param name="mode"></param>
    /// <returns></returns>
    public static bool isLevel(int mode)
    {
        return mode == level;
    }
}

/// <summary>
/// 战斗状态
/// </summary>
public static class EnumBattleState
{
    public const int none = 0;
    
    // 初始化
    public const int init = 1;
    
    // 加载
    public const int load = 2;
    
    // 初始化场景
    public const int initScene = 3;
    
    // 开始战斗
    public const int beginBattle = 5;
    
    // 战斗中
    public const int battleIn = 6;
    
    // 
    public const int endBattle = 7;
    public const int end = 8;
    public const int inEvent = 9;
    
    // 三选一
    public const int selectCard = 10;
    
    // 建造炮台
    public const int newTurret = 11;

    // 查看战斗信息
    public const int viewBattleInfo = 12;
    
    // 选基座
    public const int selectPedestal = 13;
    
    // 销毁战斗
    public const int destory = 14;
    
    // 暂停
    public const int pauseBattle = 15;

    // 显示怪物
    public const int showMonster = 16;
    
    // 显示新怪物
    public const int showNewMonster = 17;
    
    // 起始站台查看
    public const int startStationView = 18;
    
    // 起始站台查看结束，移动相机
    public const int startStationCameraMove = 19;
    
    // 复活
    public const int relive = 20;
    
    // 主界面
    public const int main = 21;
    
    // 主界面隐藏
    public const int mainUIHide = 22;
    
    // 主界面火车移动
    public const int mainTrainMove = 23;
}

#if UNITY_EDITOR
public class EnumBattleStateStr
{
    public static SMap<int, string> desDict = new SMap<int, string>()
    {
        {EnumBattleState.init, "初始化"},
        {EnumBattleState.load, "加载"},
        {EnumBattleState.initScene, "初始化场景"},
        {EnumBattleState.battleIn, "节点中"},
        {EnumBattleState.beginBattle, "节点开始"},
        {EnumBattleState.end, "结算"},
    };
}
#endif


/// 角色类型
/// </summary>
public class NPCType
{
    public const int none = 0;

    // 英雄
    public const int hero = 1;
    
    // 怪物
    public const int monster = 2;
    
    // 炮台
    public const int turret = 3;
}

/// <summary>
/// 战斗结果状态
/// </summary>
public class EnumBattleResultState
{
    public const int none = 0;

    // 战斗中
    public const int battleing = 1;

    // 战斗失败
    public const int fail = 2;

    // 胜利
    public const int victory = 3;

    // 中途退出
    public const int exit = 4;

    // 时间结束
    public const int timeOver = 5;
}

/// <summary>
/// 客户端平台类型
/// </summary>
public class EnumPlatformType
{
    // 安卓
    public const int android = 1;

    // iOS
    public const int ios = 2;

    // 其他
    public const int other = 3;
}

/// <summary>
/// 奖励类型
/// </summary>
public class EnumRewardType
{
    // 资源
    public const int res = 1;
    
    // 道具
    public const int item = 2;
    
    // 体力
    public const int energy = 3;
}


/// <summary>
/// 道具类型
/// </summary>
public class EnumItemType
{
    // 碎片
    public const int heroPiece = 1;
}

/// <summary>
/// 资源类型
/// </summary>
public class EnumResType
{
    // 金币
    public const int gold = 1;

    // 钻石
    public const int diamond = 2;
    
    // 广告券
    public const int adTicket = 3;

    // 体力(车票)
    public const int energy = 4;
    
    // 齿轮
    public const int gear = 5;

    // 碎片
    public const int piece = 10;

    public const int pieceHero1 = 101;
    public const int pieceHero2 = 102;
    public const int pieceHero3 = 103;
    public const int pieceHero4 = 104;
    public const int pieceHero5 = 105;
    
    // 星星(仅供刷新使用)
    public const int star = 10000;

    public static bool isHeroPiece(int resId)
    {
        return resId == pieceHero1 ||
               resId == pieceHero2 ||
               resId == pieceHero3 ||
               resId == pieceHero4 ||
               resId == pieceHero5;
    }
}

/// <summary>
/// 货币类型
/// </summary>
public class EnumCurrencyType
{
    // 广告
    public const int ad = 1;
    
    // 钻石
    public const int diamond = 2;
}

/// <summary>
/// 底部导航类型
/// </summary>
public class EnumNavType
{
    public const int none = 0;

    // 商店
    public const int shop = 1;
    
    // 防御塔
    public const int turret = 2;
    
    // 战斗
    public const int battle = 3;
    
    // 车头
    public const int train = 4;
    
    // 英雄
    public const int hero = 5;
}

/// <summary>
/// 卡牌加成类型
/// </summary>
public class CardAddType
{
    public const int none = 0;
    
    // 吞噬速度提升
    public const int digest = 1;
    
    // 伤害增加
    public const int damage = 2;
    
    // 穿透
    public const int ct = 3;
    
    // 定身
    public const int ds = 4;
    
    // 消化上限
    public const int digestMax = 5;
    
    // 变身1(模型替换)
    public const int bs1 = 6;
    
    // 变身2(模型替换并重置技能)
    public const int bs2 = 7;

    // 射程
    public const int range = 8;
    
    // 子弹数
    public const int bulletNum = 9;
}

/// <summary>
/// 成就类型
/// </summary>
public class AchievementType
{
    // none
    public const int none = 0;

    // 登录游戏
    public const int login = 1;
    
    // 挂机
    public const int idle = 2;
    
    // 通关主线关卡
    public const int level = 3;
    
    // 快速挂机
    public const int quickIdle = 4;

    // 购买商品
    public const int buyShop = 5;
    
    // 杀怪
    public const int monster = 6;
    
    // 看广告
    public const int ad = 7;
    
    // 消耗体力
    public const int energy = 8;
}

/// <summary>
/// 奖励状态
/// </summary>
public class RewardState
{
    // none
    public const int none = 0;
    
    // 可领取
    public const int can = 1;
    
    // 不可领取
    public const int no = 2;
    
    // 已领取
    public const int yes = 3;
}

/// <summary>
/// 奖励状态
/// </summary>
public class RewardItemDataState
{
    // 状态
    public int state;

    // id
    public int id;
}

public class EffectIdType
{
    public const int effectId1403002 = 1403002;
    public const int effectId1404001 = 1404001;
    
    // 眩晕buff
    public const int effectId1405001 = 1405001;
    
    // 灼烧
    public const int effectId1405002 = 1405002;
}

/// <summary>
/// 前往类型
/// </summary>
public class WayGoType
{
    public const int none = 0;
    
    // 商店
    public const int navShop = 1;
    
    // 战斗
    public const int navBattle = 2;
}