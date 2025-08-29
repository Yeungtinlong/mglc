/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System.Collections.Generic;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;

public partial class ItemBattleSpineEffectGroupLogic : ItemLogic
{
    private EffectSpinePoolContainer poolEffectContainer = new();

    /// <summary>
    /// 场景中的循环特效
    /// </summary>
    private List<EffectSpineAssetsObject> sceneEffectAssets = new();

    /// <summary>
    /// 单位身上的循环特效 <阵营，<单位id，特效集合>>
    /// </summary>
    private Dictionary<int, Dictionary<int, Dictionary<string, EffectSpineAssetsObject>>> unitEffectAssets = new();

    public override void onShow()
    {
        // Ctrl.log("[ItemBattleSpineEffectGroup] model 显示完成 ...");
    }

    /// <summary>
    /// 播放特效
    /// </summary>
    /// <param name="effectName"></param>
    /// <param name="position"></param>
    /// <param name="loop"></param>
    /// <param name="camp"></param>
    /// <param name="posStationIndex"></param>
    public void playEffect(string effectName, Vector3 position, bool loop, int camp, int posStationIndex,int direction,Vector3 startPos,float moveTime = 0)
    {
        var effectKey = effectName.Replace(".prefab", "");
        if (!poolEffectContainer.isHaveObj(effectKey))
        {
            loadVersionAsset(effectName, (state, url, obj) =>
            {
                if (obj != null)
                {
                    poolEffectContainer.registEffectPool(effectKey, effectName);
                    _playEffectAni(effectKey, position, loop, camp, posStationIndex,direction,startPos,moveTime);
                }
            });
        }
        else
        {
            _playEffectAni(effectKey, position, loop, camp, posStationIndex,direction,startPos,moveTime);
        }
    }

    private void _playEffectAni(string effectKey, Vector3 position, bool loop, int camp, int posStationIndex,int direction,Vector3 startPos,float moveTime = 0)
    {
        if (loop && camp > 0)
        {
            var obj = getUnitStateEffect(camp,posStationIndex,effectKey);
            if (obj != null)
            {
                return;
            }
        }

        var effectObj = poolEffectContainer.playEffect(effectKey);
        effectObj.initGraph(model, moveTime > 0? startPos : position, loop: loop);
        if (moveTime > 0)
        {
            direction = 1;
            effectObj.moveTo(position,moveTime,true,true);
        }
        effectObj.setObjScaleX(20 * direction, 20, true);

        if (loop && moveTime <= 0)
        {
            if (camp == 0)
            {
                sceneEffectAssets.Add(effectObj);
            }
            else
            {
                if (!unitEffectAssets.ContainsKey(camp))
                {
                    unitEffectAssets[camp] = new();
                }

                if (!unitEffectAssets[camp].ContainsKey(posStationIndex))
                {
                    unitEffectAssets[camp][posStationIndex] = new();
                }

                if (!unitEffectAssets[camp][posStationIndex].ContainsKey(effectKey))
                {
                    unitEffectAssets[camp][posStationIndex].Add(effectKey, effectObj);
                }
                else
                {
                    unitEffectAssets[camp][posStationIndex][effectKey] = effectObj;
                }
            }
        }
    }

    /// <summary>
    /// 清理指定特效
    /// </summary>
    /// <param name="effectName"></param>
    /// <param name="camp"></param>
    /// <param name="posStationIndex"></param>
    public void clearEffect(string effectName, int camp, int posStationIndex)
    {
        var effectKey = effectName.Replace(".prefab", "");
        if (camp == 0)
        {
            var len = sceneEffectAssets.Count;
            for (int i = 0; i < len; i++)
            {
                if (sceneEffectAssets[i].key == effectKey)
                {
                    poolEffectContainer.back(sceneEffectAssets[i]);
                    sceneEffectAssets.RemoveAt(i);
                    break;
                }
            }
        }
        else
        {
            var obj = getUnitStateEffect(camp,posStationIndex,effectKey);
            if (obj != null)
            {
                poolEffectContainer.back(obj);
                unitEffectAssets[camp][posStationIndex][effectKey] = null;
            }
        }
    }
    
    /// <summary>
    /// 清理指定特效
    /// </summary>
    /// <param name="effectName"></param>
    /// <param name="camp"></param>
    /// <param name="posStationIndex"></param>
    public void clearUnitEffect(int camp, int posStationIndex)
    {
        if (unitEffectAssets.ContainsKey(camp) && unitEffectAssets[camp].ContainsKey(posStationIndex))
        {
            foreach (var obj in unitEffectAssets[camp][posStationIndex])
            {
                if (obj.Value != null)
                {
                    poolEffectContainer.back(obj.Value);
                }
            }
            unitEffectAssets[camp][posStationIndex].Clear();
        }
    }

    public EffectSpineAssetsObject getUnitStateEffect(int camp, int posStationIndex, string effectKey)
    {
        if (unitEffectAssets.ContainsKey(camp) && unitEffectAssets[camp].ContainsKey(posStationIndex) &&
            unitEffectAssets[camp][posStationIndex].ContainsKey(effectKey))
        {
            return unitEffectAssets[camp][posStationIndex][effectKey];
        }
        return null;
    }

    public void clearAllEffect()
    {
        for (int i = 0; i < sceneEffectAssets.Count; i++)
        {
            poolEffectContainer.back(sceneEffectAssets[i]);
        }
        sceneEffectAssets.Clear();
        foreach (var campDic in unitEffectAssets)
        {
            foreach (var posDic in campDic.Value)
            {
                foreach (var obj in posDic.Value)
                {
                    if (obj.Value != null)
                    {
                        poolEffectContainer.back(obj.Value);
                    }
                }
            }
        }
        unitEffectAssets.Clear();
    }
}