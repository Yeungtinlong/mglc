using System.Collections;
using System.Collections.Generic;
using DesignerScripts;
using DesingerTables;
using ShineEngine;


public partial class SceneVariants : IManager
{
    private static SceneVariants _instance = null;

    public static SceneVariants getInstance()
    {
        _instance = new SceneVariants();
        return _instance;
    }

    public LGCRandom curRandom = new LGCRandom();

    public HeroManager heroManager = null;

    public MonsterManager monsterManager = null;

    public DamageManager damageManager = null;

    public TimelineManager timeLManager = null;

    private int _timerIndex;
    
    public static long battleUseTime = 0;

    private float _runTime = 0;
    private float _lastRunTime = 0;

    public static void init()
    {
        TimelineTables.InitTable();
    }

    public static SceneVariants createSceneVariants()
    {
        return new SceneVariants();
    }

    private SceneVariants()
    {
        TimelineTables.InitTable();
        heroManager = new HeroManager(this);
        monsterManager = new MonsterManager(this);
        damageManager = new DamageManager(this);
        timeLManager = new TimelineManager(this);
    }
 


    public void onUpdate(float dt)
    {
        heroManager.onUpdate(dt);
        monsterManager.onUpdate(dt);
        damageManager.onUpdate(dt);
        timeLManager.onUpdate(dt);
    }

    /// <summary>
    /// 重置随机数种子
    /// </summary>
    /// <param name="seed"></param>
    public void resetRandom(uint seed)
    {
        curRandom = new LGCRandom(seed);
    }

    /// <summary>
    /// 随机获取一个 0 - 1 的浮点数，不包括1
    /// </summary>
    /// <returns></returns>
    public float randomFloat()
    {
        return curRandom.rand(0, 100000) * 0.00001f;
    }
    
    public float random(int min, int max)
    {
        return curRandom.rand(min, max);
    }

    /// <summary>
    /// 战斗是否结束（其中之一死亡）
    /// </summary>
    /// <param name="slot"></param>
    /// <returns></returns>
    public bool isFinishBattle()
    {
        if (heroManager != null && heroManager.isAllDead())
        {
            return true;
        }

        if (monsterManager != null && monsterManager.isAllDead())
        {
            return true;
        }

        return false;
    }

    ///<summary>
    ///添加一个timeline
    ///<param name="timelineModel">要添加的timeline的model</param>
    ///<param name="caster">timeline的负责人</param>
    ///<param name="source">添加的源数据，比如技能就是skillObj</param>
    ///</summary>
    public void CreateTimeline(TimelineModel timelineModel, ChaState caster, ChaState defender, SkillObj source,int index)
    {
        timeLManager.AddTimeline(timelineModel, caster, defender, source,index);
    }

    // ReSharper disable Unity.PerformanceAnalysis
    ///<summary>
    ///添加一个timeline
    ///<param name="timelineObj">要添加的timeline</param>
    ///</summary>
    public void CreateTimeline(TimelineObj timeline)
    {
        timeLManager.AddTimeline(timeline);
    }

    public void CreateTimeline(int timeLineID, ChaState caster, ChaState defender,int index)
    {
        var timelineCfg = GBattleTimeLineConfig.getG(timeLineID);
        if (timelineCfg == null)
        {
            Ctrl.errorLog("找不到 GBattleTimeLineConfig 配置 key:" + timeLineID);
        }
        SList<TimelineNode> timelineNodes = new SList<TimelineNode>();
        if (timelineCfg.pointArr != null && timelineCfg.pointArr.Length > 0)
        {
            
            for (var i = 0; i < timelineCfg.pointArr.Length; i++)
            {
                var timelinePointCfg = GBattleTimeLinePointConfig.getG(timelineCfg.pointArr[i]);
                if (timelinePointCfg == null)
                {
                    Ctrl.errorLog("找不到 GBattleTimeLinePointConfig 配置 key:" + timelineCfg.pointArr[i]);
                }
                
                timelineNodes.add(new TimelineNode(timelinePointCfg.time, timelinePointCfg.Name,
                    timelinePointCfg.id,timelinePointCfg.paramArr));
            }
        }

        TimelineModel model = new TimelineModel(timeLineID.ToString(), timelineNodes.toArray(), timelineNodes[^1].timeElapsed, TimelineGoTo.Null);
        timeLManager.AddTimeline(model, caster, defender, null,index);
    }

    ///<summary>
    ///添加一个damageInfo ,普通攻击
    ///<param name="attacker">攻击者，可以为null</param>
    ///<param name="target">挨打对象</param>
    ///<param name="damage">基础伤害值</param>
    ///<param name="damageDegree">伤害的角度</param>
    ///<param name="criticalRate">暴击率，0-1</param>
    ///<param name="tags">伤害信息类型</param>
    ///</summary>
    public void createDamage(ChaState attacker, ChaState target, int damageOrigin_param, DamageInfoTag[] tags)
    {
        damageManager.DoDamage(attacker, target, damageOrigin_param, tags);
    }

    //添加一个附加攻击 
    public void createDamage(ChaState attacker, ChaState target, Damage damage, int damageOrgin,
        DamageInfoTag[] tags)
    {
        damageManager.DoDamage(attacker, target, damage, damageOrgin, tags);
    }

    /// <summary>
    /// 创建战斗单元
    /// </summary>
    /// <param name="createChaBattleData"></param>
    /// <param name="eventList"></param>
    /// <param name="startTimePiece"></param>
    /// <returns></returns>
    public ChaState CreateUnit(CreateChaBattleData createChaBattleData, List<BattlePlayerEventData> eventList = null, float startTimePiece = 0)
    {
        if (createChaBattleData.npcType == NPCType.hero)
        {
            return heroManager.createHeroUnit(this, createChaBattleData, eventList, startTimePiece);
        }
        else
        {
            return monsterManager.createMonsterUnit(this, createChaBattleData, eventList, startTimePiece);
        }
    }
    
    public ChaState CreateNpc(CreateChaBattleData createChaBattleData,List<BattlePlayerEventData> eventList = null,float startTimePiece = 0)
    {
        if (createChaBattleData.npcType == NPCType.hero)
        {
            return heroManager.createNpcUnit(this, createChaBattleData,eventList,startTimePiece);
        }
        else
        {
            return monsterManager.createNpcUnit(this, createChaBattleData,eventList,startTimePiece);
        }
    }
    

    /// <summary>
    /// 设置逻辑状态
    /// </summary>
    /// <param name="slot"></param>
    /// <param name="isPause"></param>
    public void setSlotPause(bool isPause)
    {
        if (heroManager != null)
        {
            heroManager.setAllUnitIsBattleing(isPause);
        }

        if (monsterManager != null)
        {
            monsterManager.setAllUnitIsBattleing(isPause);
        }
    }

    /// <summary>
    /// 开始战斗
    /// </summary>
    /// <param name="slot"></param>
    /// <param name="npcType"></param>
    public void startBattle()
    {
        if (heroManager != null)
        {
            heroManager.setAllUnitStartBattle();
        }

        if (monsterManager != null)
        {
            monsterManager.setAllUnitStartBattle();
        }
    }


    /// <summary>
    /// 执行指定buff
    /// </summary>
    /// <param name="role"></param>
    /// <param name="backPoint"></param>
    public void executeBuff(string backPoint)
    {
        var backPoints = new[] { backPoint };
        if (heroManager != null)
        {
            heroManager.executeBuff(backPoints);
        }

        if (monsterManager != null)
        {
            monsterManager.executeBuff(backPoints);
        }
    }

    public void clear()
    {
        heroManager.clear();
        monsterManager.clear();
        damageManager.clear();
        timeLManager.clear();
    }
}