using ShineEngine;
using UnityEngine;

/// <summary>
/// 英雄大招立绘
/// </summary>
public class HeroDzLhUI : MonoBehaviour
{
    [Tooltip("大招立绘位置")]
    public GameObject[] posObjArr;

    // 位置状态 0空闲 1使用中
    [HideInInspector]
    public int[] posStateArr;
    
    /// <summary>
    /// 播放英雄大招立绘
    /// </summary>
    /// <param name="heroId"></param>
    public void playDzLhEffect(int heroId)
    {
        if (posStateArr == null || posStateArr.Length != posObjArr.Length)
        {
            posStateArr = new int[posObjArr.Length];
        }

        var posIndex = -1;
        if (posStateArr[1] == 0)
        {
            posIndex = 1;
        }
        else if (posStateArr[0] == 0)
        {
            posIndex = 0;
        }
        else if (posStateArr[2] == 0)
        {
            posIndex = 2;
        }

        if (posIndex == -1)
        {
            Ctrl.log("英雄大招立绘播放中, 未找到合适的位置");
            return;
        }
        
        var heroConfig = GHeroConfig.getG(heroId);
        var vfxConfig = GVfxTypeConfig.getG(heroConfig.lh);
        BattleUIManager.instance.loadPrefab(vfxConfig.effect, prefabObj =>
        {
            var obj = BattleObjectPool.instance.getFromPool(prefabObj);
            obj.transform.position = posObjArr[posIndex].transform.position;
            obj.transform.localScale = Vector3.one * vfxConfig.scale;
            var effectUI = obj.GetComponent<EffectUI>();
            if (effectUI == null)
            {
                effectUI = obj.AddComponent<EffectUI>();
            }
            effectUI.effectId = vfxConfig.id;
            effectUI.isAutoUse = true;
            effectUI.overCb = () =>
            {
                posStateArr[posIndex] = 0;
            };
            effectUI.init();
            posStateArr[posIndex] = 1;
        });
    }
}