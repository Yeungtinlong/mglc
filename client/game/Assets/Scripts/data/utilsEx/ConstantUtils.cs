using UnityEngine;

/// <summary>
/// 常量
/// </summary>
public class ConstantUtils
{
    /// <summary>
    /// 按钮缩放系数
    /// </summary>
    public const float btnScale = 0.9F;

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

    // 战斗相机比率
    public static float cameraBattleRate = 1.11579F;
    // 主界面
    public static float cameraMainRate = 1.5742129F;// 10.5 / (7.5/2*camera.aspect)  camera.aspect 是 width/height

    // 相机进站时间
    public static float cameraEnterStationTime = 2.5F;
    
    public static float cameraStationLeaveTime = 1.5F;

    // 战斗站台位置
    public static float battleStationPosY = -1.855F;
    // 主界面站台位置
    public static float mainStationPosY = -0.6F;

    // 战斗车厢位置
    public static float battleCarriagePosY = -1F;
    // 主界面车厢位置
    public static float mainCarriagePosY = -3.5F;

    // 主界面火车移动时间
    public static float mainTrainMoveTime = 3F;

    // 主界面英雄缩放比例
    public static float mainHeroScaleRate = GConstant.HeroZoom;

    // 主界面气泡缩放
    public static float mainRageTextScaleRate = GConstant.MonsterPlatformZoom;
    
    // 怪物缩放比例
    public static float mainMonsterScaleRate = GConstant.MonsterZoom;
    
    // 列车关窗/开窗时间
    public static float trainWindowTime = 1.333F;
    
    // 列车行驶前时间(UI效果使用的)
    public static float trainBeforeMoveTime = 0.5F;
    // 准备进站时间(调整相机位置)
    public static float trainPrepareEnterStationTime = 2.5F;
    // 进站时间
    public static float trainEnterStationTime = 12F;
    public static float trainEnterStationTime1 = 0.5F;
    
    // 列车进站前时间, 开窗之后的时间，轮子动画停止(UI效果使用的)
    public static float trainBeforeEnterStationTime = 0.5F;
    // 子弹最大存活时间
    public static float bulletMaxTime = 10F;

    // 射程比例 
    public static float rangeRate = 0.406504065F; // 100/492 图片是492*492的

    // 技能释放检查时间
    public static float skillCastCheckTime = 1F;
    
    public static float skillCastCheckTime3 = 3F;
    
    // 技能未找到攻击目标时间(如果该释放技能了，但未找到攻击目标，下次释放延迟时间，防止每帧都检查攻击目标)
    public static float skillNoAtkTargetCheckTime = 1F;

    // 最大卡牌数
    public static int maxCardCount = 3;

    // 笔仙(思密达修士) 子弹隐藏时间(最小显示时间)
    public static float bxBulletHideTime = 1F;

    // 笔仙(思密达修士) 子弹缩放时间
    public static float bxBulletScaleTime = 0.25F;

    // 宝箱鬼吐动画时间
    public static float bxgTuAniTime = 2F;
    public static float bxgTuAniMinTime = 0.5F;
    // 特效层
    public static int effectLayerId = LayerMask.NameToLayer("Effect");

    public static string sortLayerEffect = "Effect";
    public static string sortLayerReliveEffect = "ReliveEffect";
    public static string sortLayerUISelectPedestal = "UISelectPedestal";
    
    #region 文本提示
    // 金币不足
    public static string goldNotEnoughTxt => GLanguageConfig.getText("jinbibuzu");
    // 碎片不足
    public static string pieceNotEnoughTxt => GLanguageConfig.getText("suipianbuzu");
    // 已达最大等级
    public static string hasMaxLevelTxt => GLanguageConfig.getText("yimanji");
    // 邀请有礼
    public static string inviteTxt => GLanguageConfig.getText("battleyaoqing");
    // 游戏圈
    public static string gameHubTxt => GLanguageConfig.getText("battleyouxiquan");
    // 礼包放送
    public static string giftTxt => GLanguageConfig.getText("battlehaoli");
    // 任务
    public static string taskTxt => GLanguageConfig.getText("battlerenwu");
    // 挑战赛
    public static string challengeTxt => GLanguageConfig.getText("battletiaozhansai");
    
    // 返回选择
    public static string returnSelectCardTxt => GLanguageConfig.getText("chakanzkqx");
    
    // 查看战斗信息
    public static string viewBattleInfoTxt => GLanguageConfig.getText("chakanzk");
    
    // 伤害
    public static string atkTxt => "伤害";
    
    // 攻速
    public static string speedTxt => "攻速";
    
    // 范围
    public static string rangeTxt => "范围";
    
    // 灵魂球不足
    public static string soulNumNotEnoughTxt => "灵魂球不足";
    
    // 未开启
    public static string funcNoOpenTxt => "功能未开启";
    
    // 战斗进行中
    public static string battleingTxt => "战斗进行中";
    // 防御塔等级
    public static string turretLevelTxt => "$1级";
    // 未找到攻击目标
    public static string noAtkTargetTxt => "nomonster";
    // 恭喜获得
    public static string rewardGetTxt => GLanguageConfig.getText("gongxihuode");
    
    // 抵达终点站
    public static string arriveTxt => GLanguageConfig.getText("tongguandz1");

    // 完美通关
    public static string perfectTxt => GLanguageConfig.getText("tongguantq1");
    
    // 逃跑
    public static string monsterLeftTxt => GLanguageConfig.getText("tongguandz2");
    
    // 消灭全部敌人
    public static string killAllMonsterTxt => GLanguageConfig.getText("tongguantq2");

    // 参数错误
    public static string paramErrorTxt => "参数错误";
    // 奖励已领取
    public static string rewardError1Txt => "奖励已领取";
    // 奖励不可领取
    public static string rewardError2Txt => "奖励不可领取";

    // 对空
    public static string skyTargetTxt => "空";
    // 对地
    public static string groundTargetTxt => "地";
    #endregion
    

    #region 动画名称索引缓存
    // 行走
    public static readonly int walk = Animator.StringToHash("walk");
    public static readonly int walkUp = Animator.StringToHash("walk_up");
    public static readonly int walkDown = Animator.StringToHash("walk_down");
    public static readonly int walkLeft = Animator.StringToHash("walk_left");
    public static readonly int walkLeftUp = Animator.StringToHash("walk_left_up");
    public static readonly int walkLeftDown = Animator.StringToHash("walk_left_down");
    public static readonly int walkRight = Animator.StringToHash("walk_right");
    public static readonly int walkRightUp = Animator.StringToHash("walk_right_up");
    public static readonly int walkRightDown = Animator.StringToHash("walk_right_down");
    
    // 惊吓
    public static readonly int rageLeft = Animator.StringToHash("rage_left");
    public static readonly int rageRight = Animator.StringToHash("rage_right");
    
    // 奔跑
    public static readonly int runLeft = Animator.StringToHash("run_left");
    public static readonly int runRight = Animator.StringToHash("run_right");
    
    // 休闲
    public static readonly int idleLeft = Animator.StringToHash("idle_left");
    public static readonly int idleRight = Animator.StringToHash("idle_right");
    #endregion


    #region 特效
    // 英雄大招可释放
    public static string effectHeroSkill = "effect/Prefab/1403001.prefab";
    
    // 复活
    public static string effectRelive = "effect/Prefab/1401020.prefab";
    
    // 笔仙(思密达修士)头特效
    public static string effectTurretBxHeadEffect = "effect/Prefab/1402042_2.prefab";
    
    // 转场特效
    public static string effectLoading = "effect/Prefab/1404002.prefab";

    // 卡牌特效
    public static string effectCardPurple = "effect/Prefab/1403003_1.prefab";
    public static string effectCardOrange = "effect/Prefab/1403003_2.prefab";
    public static string effectCardRed = "effect/Prefab/1403003_3.prefab";

    #endregion
}
