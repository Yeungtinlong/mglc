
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
        if (itemData.bxHeadObj != null)
        {
            itemData.bxHeadObj.SetActive(true);
            return;
        }
        
        var turretObj = BattleUIManager.instance.pedestalUIManager.getTurretObj(param.serialId);
        if (turretObj == null)
        {
            return;
        }
        
        BattleUIManager.instance.loadPrefab(ConstantUtils.effectTurretBxHeadEffect, prefabObj =>
        {
            if (itemData.bxHeadObj != null)
            {
                itemData.bxHeadObj.SetActive(true);
                return;
            }
            
            var headObj = Instantiate(prefabObj, turretObj.transform);
            var firePosObj = turretObj.GetComponentInChildren<TurretFirePos>();
            headObj.transform.position = firePosObj.transform.position;
            headObj.transform.localScale = Vector3.one / turretObj.transform.localScale.x;
            if (headObj.GetComponent<EffectUI>() == null)
            {
                headObj.AddComponent<EffectUI>();    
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
            itemData.bxHeadObj.SetActive(false);
        }
    }
}
