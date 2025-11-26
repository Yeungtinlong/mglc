
using UnityEngine;

/// <summary>
/// 笔仙(思密达修士)
/// </summary>
public partial class PedestalUIManager
{
    public GameObject bxHeadObj;
    
    /// <summary>
    /// 笔仙(思密达修士)头显示
    /// </summary>
    /// <param name="param"></param>
    public void bxHeadShow(Battle2SceneParam param)
    {
        DYBattleData.shareData().pedestalMap.forEachValue(itemData =>
        {
            if (itemData.unitSerialId == param.serialId)
            {
                bxHeadShow(param, itemData);
            }
        });
    }

    /// <summary>
    /// 笔仙(思密达修士)头显示
    /// </summary>
    /// <param name="param"></param>
    /// <param name="itemData"></param>
    public void bxHeadShow(Battle2SceneParam param, BattlePedestalItemData itemData)
    {
        var turretObj = BattleUIManager.instance.pedestalUIManager.getTurretObj(param.serialId);
        if (turretObj == null)
        {
            return;
        }
        
        BattleUIManager.instance.loadPrefab(ConstantUtils.effectTurretBxHeadEffect, prefabObj =>
        {
            var headObj = BattleObjectPool.instance.getFromPool(prefabObj);
            var firePosObj = turretObj.GetComponentInChildren<TurretFirePos>();
            headObj.transform.position = firePosObj.transform.position;
            if (headObj.GetComponent<EffectUI>() == null)
            {
                headObj.AddComponent<EffectUI>();    
            }

            if (itemData.bxHeadObj != null)
            {
                BattleObjectPool.instance.backToPool(itemData.bxHeadObj);
            }
            itemData.bxHeadObj = headObj;
        });
    }

    /// <summary>
    /// 笔仙(思密达修士)头隐藏
    /// </summary>
    /// <param name="param"></param>
    public void bxHeadHide(Battle2SceneParam param)
    {
        DYBattleData.shareData().pedestalMap.forEachValue(itemData =>
        {
            if (itemData.unitSerialId == param.serialId)
            {
                bxHeadHide(param, itemData);
            }
        });
    }
    
    /// <summary>
    /// 笔仙(思密达修士)头隐藏
    /// </summary>
    /// <param name="param"></param>
    /// <param name="itemData"></param>
    public void bxHeadHide(Battle2SceneParam param, BattlePedestalItemData itemData)
    {
        if (itemData.bxHeadObj != null)
        {
            BattleObjectPool.instance.backToPool(itemData.bxHeadObj);
            itemData.bxHeadObj = null;
        }
    }
}
