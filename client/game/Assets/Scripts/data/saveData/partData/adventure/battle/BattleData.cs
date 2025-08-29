using MemoryPack;
using ShineEngine;

/// <summary>
/// 战斗数据
/// </summary>
[MemoryPackable,UnityEngine.Scripting.Preserve]
public partial class BattleData : BaseSerialData
{
    /// <summary>
    /// 战斗模式（关卡模式，塔模式，深渊模式，等）
    /// </summary>
    public int mode;

    /// <summary>
    /// 战斗 adventure placeId
    /// </summary>
    public int placeId;
    
    /// <summary>
    /// 当前进度
    /// </summary>
    public int progress;
    
    /// <summary>
    /// 战斗开始时间(毫秒)
    /// </summary>
    public long startTime;

    /// <summary>
    /// 上一场战斗是否胜利(不需要持久化，仅客户端使用)
    /// </summary>
    public bool isLastBattleWin = false;

    /// <summary>
    /// 上一场战斗状态 -1特殊状态(页面显示) 0失败 1成功 领取奖励的时候赋值
    /// </summary>
    public int lastBattleState = -1;

    /// <summary>
    /// 英雄招募时间
    /// </summary>
    public long heroEmployTime = 0;

    /// <summary>
    /// 是否是回放
    /// </summary>
    public bool isPlayback;
    
    
    /// <summary>
    /// ready状态 
    /// </summary>
    /// <returns></returns>
    public bool isReady()
    {
        return progress == -1;
    }
    
    /// <summary>
    /// 首场战斗失败
    /// </summary>
    /// <returns></returns>
    public bool isFirstLevelFail()
    {
        return progress == 0 && (DYBattleData.serialData(serialID).sysState == EnumSysBattleState.none || DYBattleData.serialData(serialID).sysState >= EnumSysBattleState.finish);
    }
    
    /// <summary>
    /// 是否结算
    /// </summary>
    /// <returns></returns>
    public bool isFinish()
    {
        return isFirstLevelFail() || progress > 0 && (DYBattleData.serialData(serialID).sysState == EnumSysBattleState.none || DYBattleData.serialData(serialID).sysState == EnumSysBattleState.finish);
    }
    
    /// <summary>
    /// 是否结算
    /// </summary>
    /// <returns></returns>
    public bool isWin()
    {
        return !isFirstLevelFail() && progress >= 1;
    }  
    
    /// <summary>
    /// 是否深渊结算结算
    /// </summary>
    /// <returns></returns>
    public bool isAbyssWin()
    {
        return !isFirstLevelFail() && progress >= 1;
    }
    
    /// <summary>
    /// 是否战斗中
    /// </summary>
    /// <returns></returns>
    public bool isBattle()
    {
        return DYBattleData.serialData(serialID).sysState > EnumSysBattleState.init && DYBattleData.serialData(serialID).sysState < EnumSysBattleState.finish;
    }
    
    /// <summary>
    /// 是否待机状态
    /// </summary>
    /// <returns></returns>
    public bool isInit()
    {
        return DYBattleData.serialData(serialID).sysState == EnumSysBattleState.init;
    }

    /// <summary>
    /// 是否普通模式
    /// </summary>
    /// <returns></returns>
    public bool isNormal()
    {
        return mode == EnumBattleMode.normal;
    }
    
}