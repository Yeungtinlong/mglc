using System.Collections.Generic;

public partial class UnitManager : IManager
{
    /// <summary>
    /// 基础buff列表（恢复，击杀回血，连击回血，暴击回血，格挡回血，闪避回血）
    /// </summary>
    public static int[] BaseBuffIDList = new int[] { 101, 102, 103, 104, 105,106 };
    
    /// <summary>
    /// 单位
    /// </summary>
    public Dictionary<long, ChaState> unitCharacters = new Dictionary<long, ChaState>();
    
    /// <summary>
    /// 无法被选中的中立单位
    /// </summary>
    public ChaState npcPlayer;
    
    /// <summary>
    /// 获取 SceneVariants
    /// </summary>
    public SceneVariants sceneVariants;
    
    /// <summary>
    /// 设置所有单位为战斗状态
    /// </summary>
    public void setAllUnitIsBattleing(bool isPause)
    {
        if (npcPlayer != null)
        {
            npcPlayer.dynamicData.isBattleing = !isPause;
        }
        
        foreach (var keyValuePair in unitCharacters)
        {
            keyValuePair.Value.dynamicData.isBattleing = !isPause;
        }
    }

    /// <summary>
    /// 设置所有单位开始战斗
    /// </summary>
    public void setAllUnitStartBattle()
    {
        foreach (var keyValuePair in unitCharacters)
        {
            keyValuePair.Value.simpleAI.startBattle();
        }
    }

    /// <summary>
    /// 帧刷新
    /// </summary>
    /// <param name="delay"></param>
    public void onUpdate(float delay)
    {
        if (npcPlayer != null)
        {
            npcPlayer.onUpdate(delay);
        }
        
        foreach (var keyValuePair in unitCharacters)
        {
            keyValuePair.Value.onUpdate(delay);
        }
    }

    /// <summary>
    /// 获取距离最近目标
    /// </summary>
    /// <returns></returns>
    public ChaState getDistanceNearestTarget(ChaState unit)
    {
        ChaState target = null;
        foreach (var keyValuePair in unitCharacters)
        {
            if (keyValuePair.Value.dynamicData.dead == false)
            {
                if (target == null)
                {
                    target = keyValuePair.Value;
                }
                else
                {
                    var dis1 = BattleUtils.getDistance(unit, target);
                    var dis2 = BattleUtils.getDistance(unit, keyValuePair.Value);
                    if (dis1 > dis2)
                    {
                        target = keyValuePair.Value;
                    }
                }
            }
        }
        
        return target;
    }
    
    /// <summary>
    /// 执行指定buff
    /// </summary>
    /// <param name="role"></param>
    /// <param name="backPoint"></param>SceneVariants
    public void executeBuff(string[] backPoints)
    {
        foreach (var keyValuePair in unitCharacters)
        {
            keyValuePair.Value.executeBuff(backPoints);
        }
    }

    /// <summary>
    /// 是否所有单位死亡
    /// </summary>
    /// <returns></returns>
    public bool isAllDead()
    {
        foreach (var keyValuePair in unitCharacters)
        {
            if (keyValuePair.Value.dynamicData.dead == false)
            {
                return false;
            }
        }

        return true;
    }

    /// <summary>
    /// 单位是否死亡
    /// </summary>
    /// <param name="heroId"></param>
    /// <returns></returns>
    public bool isDead(int heroId)
    {
        foreach (var keyValuePair in unitCharacters)
        {
            if (keyValuePair.Value.unitId == heroId)
            {
                return keyValuePair.Value.dynamicData.dead;
            }
        }

        return false;
    }

    /// <summary>
    /// 销毁单位
    /// </summary>
    /// <param name="slot"></param>
    public void clear()
    {
        foreach (var keyValuePair in unitCharacters)
        {
            keyValuePair.Value.onDestory();
        }
        unitCharacters.Clear();


        if (npcPlayer != null)
        {
            npcPlayer.onDestory();
            npcPlayer = null;
        }
    }
    
}
