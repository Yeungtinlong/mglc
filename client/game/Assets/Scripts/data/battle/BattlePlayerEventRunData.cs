using System;
using System.Collections.Generic;
#if NETCOREAPP
using System.Numerics;
#else
using UnityEngine;
#endif

/// <summary>
/// 战斗播放器运行时生成的数据
/// </summary>
public class BattlePlayerEventRunData
{
    public long serialId;
    public int unitId;
    public int posStationIndex;
    public Vector2 pos;
    public Vector2 targetPos;
    public int roleId;
    public int npcType;
    public double hp;
    public double maxHp;
    public double mp;
    public double maxMp;
    public int configType;
    public double shield;
    public int haloId;
    public int haloLevelConfigId;
    public int magicHeroId;
    public double[] mainAttrValues;
    public int wingId;

    ///<summary>
    ///角色身上的buff
    ///</summary>
    public Dictionary<int,List<BattlePlayerEventRunBuffObj>> buffs = new ();
    
    ///<summary>
    ///角色身上的skill
    ///</summary>
    public List<BattlePlayerEventRunSkillObj> skilList = new ();

    /// <summary>
    /// 宠物
    /// </summary>
    public BattlePlayerEventRunPetObj petObj = null;

    /// <summary>
    /// 单位急速 用于技能倒计时
    /// </summary>
    public float skillTimeScaleVal;

    /// <summary>
    /// 大招技能冷却时间
    /// </summary>
    public float bigSkillTimeScaleVal;

    public void reset()
    {
        serialId = 0;
        unitId = 0;
        pos = Vector2.zero;
        roleId = 0;
        npcType = 0;
        hp = 0;
        maxHp = 0;
        mp = 0;
        maxMp = 0;
        configType = 0;
        buffs.Clear();
        skilList.Clear();
        petObj = null;
        skillTimeScaleVal = 0;
    }

    /// <summary>
    /// 更新玩家buff 、技能cd时间
    /// </summary>
    public void updateHeroCDInfo(int playModeTime)
    {
        foreach (var buffObjs in buffs)
        {
            foreach (var buffObj in buffObjs.Value)
            {
                buffObj.getTime -= playModeTime;
            }
        }
        foreach (var skillObj in skilList)
        {
            skillObj.triggerTime -= playModeTime;
        }
    }
}

public class BattlePlayerEventRunBuffObj
{
    /// <summary>
    /// 配置id
    /// </summary>
    public int id;

    /// <summary>
    /// 何时获取到的
    /// </summary>
    public int getTime;

    ///<summary>
    ///倒计时总时间
    ///</summary>
    public int duration;

    ///<summary>
    ///是否是一个永久的buff，永久的duration不会减少，但是timeElapsed还会增加
    ///</summary>
    public int permanent;

    /// <summary>
    /// 是否在界面显示
    /// </summary>
    public int isShow;
    
    /// <summary>
    /// 是否在界面显示
    /// </summary>
    public int stack;
}

public class BattlePlayerEventRunSkillObj
{
    /// <summary>
    /// 配置id
    /// </summary>
    public int id;

    /// <summary>
    /// 何时释放过这个技能
    /// </summary>
    public int triggerTime;

    ///<summary>
    ///倒计时总时间  cd时间
    ///</summary>
    public int duration;

    /// <summary>
    /// 消耗蓝量
    /// </summary>
    public double costMp;
}


public class BattlePlayerEventRunPetObj
{
    /// <summary>
    /// 配置id
    /// </summary>
    public int id;
    
    /// <summary>
    /// 品质
    /// </summary>
    public int quality;
}


public class EnumBattlePlayerEventType
{
    /// <summary>
    /// 初始化事件
    /// </summary>
    public const int InitHandleType = 1;

    /// <summary>
    /// 伤害事件
    /// </summary>
    public const int BeHitHandleType = 2;

    /// <summary>
    /// 生命值变化
    /// </summary>
    public const int ChangeHpHandleType = 3;

    /// <summary>
    /// 法力值变化
    /// </summary>
    public const int ChangeMpHandleType = 4;

    /// <summary>
    /// 护盾值变化
    /// </summary>
    public const int ChangeShieldHandleType = 5;

    /// <summary>
    /// 播放动画回调
    /// </summary>
    public const int PlayAnimHandleType = 6;

    /// <summary>
    /// 播放动效
    /// </summary>
    public const int PlayEffectHandleType = 7;

    /// <summary>
    /// 清除特效
    /// </summary>
    public const int ClearEffectHandleType = 8;

    /// <summary>
    /// 添加buff
    /// </summary>
    public const int AddBuffHandleType = 9;
    
    /// <summary>
    /// 更新buff
    /// </summary>
    public const int UpdateBuffHandleType = 10;
    
    /// <summary>
    /// 移除buff
    /// </summary>
    public const int RemoveBuffHandleType = 11;
    
    /// <summary>
    /// 更新技能列表
    /// </summary>
    public const int UpdateSkillHandleType = 12;
    
    /// <summary>
    /// 播放音效
    /// </summary>
    public const int PlaySoundHandleType = 13;
    
    /// <summary>
    /// 暂停播放 [切换角色使用]
    /// </summary>
    public const int PausePlayingHandleType = 14;
    
    /// <summary>
    /// 更新技能列表
    /// </summary>
    public const int UpdateMainAttrHandleType = 15;
    
    /// <summary>
    /// 更新位置
    /// </summary>
    public const int UpdateUnitPosHandleType = 16;

    public const int len = 16;
}