using ShineEngine;
using UnityEngine;

/// <summary>
/// 复活
/// </summary>
public class SceneBattleReliveStateObj : BaseUIBattleStateObj
{
    public GameObject reliveEffectObj;
    
    public override void onEnter()
    {
        base.onEnter();
        
        BattleUIManager.instance.loadPrefab(ConstantUtils.effectRelive, prefab =>
        {
            reliveEffectObj = Object.Instantiate(prefab);
            reliveEffectObj.transform.localScale = new Vector3(1, 1, 1);
            var effectUI = reliveEffectObj.GetComponent<ReliveEffectUI>();
            if (effectUI == null)
            {
                effectUI = reliveEffectObj.AddComponent<ReliveEffectUI>();
            }
            effectUI.init();
            reliveEffectObj.SetActive(true);

            TimeDriver.instance.setTimeOut(() =>
            {
                AudioUtils.playReliveSound();    
            }, 500);
        });
    }

    public override void onExit()
    {
        base.onExit();

        if (reliveEffectObj != null)
        {
            Object.Destroy(reliveEffectObj);
        }
    }
}