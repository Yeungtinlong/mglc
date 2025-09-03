using System.Collections.Generic;

public partial class UnitManager : IManager
{
    /// <summary>
    /// 单位
    /// </summary>
    public Dictionary<long, ChaState> unitCharacters = new Dictionary<long, ChaState>();
    
    /// <summary>
    /// 获取 SceneVariants
    /// </summary>
    public SceneVariants sceneVariants;
    
    /// <summary>
    /// 设置所有单位为战斗状态
    /// </summary>
    public void setAllUnitIsBattleing(bool isPause)
    {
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
        }
    }

    /// <summary>
    /// 帧刷新
    /// </summary>
    /// <param name="delay"></param>
    public void onUpdate(float delay)
    {
        foreach (var keyValuePair in unitCharacters)
        {
            keyValuePair.Value.onUpdate(delay);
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
    }
}
