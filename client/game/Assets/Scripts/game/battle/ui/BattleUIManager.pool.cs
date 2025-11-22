using UnityEngine;

/// <summary>
/// 战斗UI管理器
/// </summary>
public partial class BattleUIManager
{
    [Header("对象池")]
    [Tooltip("血条对象池")]
    public BattleGameObjectPool hpPool;
    
    [Tooltip("Boss血条对象池")]
    public BattleGameObjectPool hpBossPool;
    
    [Tooltip("飘字对象池")]
    public BattleGameObjectPool popupTextPool;
    
    [Tooltip("惊吓对象池")]
    public BattleGameObjectPool rageTextPool;
    
    [Tooltip("灵魂球对象池")]
    public BattleGameObjectPool soulPool;
    
    /// <summary>
    /// 血条对象
    /// </summary>
    /// <returns></returns>
    public GameObject getHpObj()
    {
        var hpObj = hpPool.getFromPool();
        hpObj.SetActive(false);
        return hpObj;
    }
    public void backHpObj(GameObject obj)
    {
        hpPool.backToPool(obj);
    }
    
    /// <summary>
    /// Boss血条对象
    /// </summary>
    /// <returns></returns>
    public GameObject getHpBossObj()
    {
        var hpObj = hpBossPool.getFromPool();
        hpObj.SetActive(false);
        return hpObj;
    }
    public void backHpBossObj(GameObject obj)
    {
        hpBossPool.backToPool(obj);
    }
    
    /// <summary>
    /// 飘字对象
    /// </summary>
    /// <returns></returns>
    public GameObject getPopupTextObj()
    {
        return popupTextPool.getFromPool();
    }
    public void backPopupTextObj(GameObject obj)
    {
        popupTextPool.backToPool(obj);
    }

    /// <summary>
    /// 惊吓对象
    /// </summary>
    /// <returns></returns>
    public GameObject getRageTextObj()
    {
        var rageTextObj = rageTextPool.getFromPool();
        rageTextObj.SetActive(false);
        return rageTextObj;
    }
    public void backRageTextObj(GameObject obj)
    {
        rageTextPool.backToPool(obj);
    }
    
    /// <summary>
    /// 灵魂球对象
    /// </summary>
    /// <returns></returns>
    public GameObject getSoulObj()
    {
        var soulObj = soulPool.getFromPool();
        soulObj.SetActive(false);
        return soulObj;
    }
    public void backSoulObj(GameObject obj)
    {
        soulPool.backToPool(obj);
    }
    
    /// <summary>
    /// 池对象销毁
    /// </summary>
    public void poolDestroyBattle()
    {
        hpPool.destroy();
        hpBossPool.destroy();
        popupTextPool.destroy();
        rageTextPool.destroy();
        soulPool.destroy();
    }
}