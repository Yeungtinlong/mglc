using UnityEngine;

public partial class BattleUIManager
{
    /// <summary>
    /// 显示buff
    /// </summary>
    /// <param name="param"></param>
    public void handleShowBuff(Battle2SceneParam param)
    {
        var vfxConfig = GVfxTypeConfig.getG(param.id);
        
        loadPrefab(vfxConfig.effect, prefabObj =>
        {
            if (!monsterDict.TryGetValue(param.unitSerialId, out var monsterObj))
            {
                return;
            }
            
            var obj = BattleObjectPool.instance.getFromPool(prefabObj);
            obj.transform.localScale = new Vector3(vfxConfig.scale, vfxConfig.scale, vfxConfig.scale);
            
            var buffUI = obj.GetComponent<BuffUI>();
            if (buffUI == null)
            {
                buffUI = obj.AddComponent<BuffUI>();
            }

            buffUI.effectId = vfxConfig.id;
            buffUI.unitSerialId = param.unitSerialId;
            buffUI.monsterComp = null;
            buffUI.updateBuffPos();
            buffUI.playAni();
            
            buffObjDict.Add(param.serialId, obj);
        });
    }
    
    /// <summary>
    /// 隐藏buff
    /// </summary>
    /// <param name="param"></param>
    public void handleHideBuff(Battle2SceneParam param)
    {
        if (buffObjDict.TryGetValue(param.serialId, out var obj))
        {
            BattleObjectPool.instance.backToPool(obj);
            buffObjDict.Remove(param.serialId);
        }
    }
}