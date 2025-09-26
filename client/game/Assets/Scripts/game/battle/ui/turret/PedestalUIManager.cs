using System.Collections.Generic;
using ShineEngine;
using UnityEngine;

public class PedestalUIManager : MonoBehaviour
{
    // 基座数据
    [HideInInspector]
    public SMap<int, PedestalItemUIData> pedestalUIDict = new ();

    // 炮台
    [HideInInspector]
    public SMap<int, GameObject> turretObjMap = new();
    
    private void Start()
    {
        BattleUIManager.instance.pedestalUIManager = this;
        
        var pedestalArr = GetComponentsInChildren<PedestalUI>();
        for (int i = 0; i < pedestalArr.Length; i++)
        {
            var pedestal = pedestalArr[i];
            var id = pedestal.id;
            var turretType = pedestal.turretType;
            
            pedestalUIDict.Add(id, new PedestalItemUIData()
            {
                id = id,
                turretType = turretType,
                pos = pedestal.transform.position,
            });
        }
    }

    /// <summary>
    /// 创建一个炮台
    /// </summary>
    /// <param name="createParam">炮台参数</param>
    public void createTurretObj(CreateTurretParam createParam)
    {
        int id = createParam.id;
        int turretType = createParam.turretType;
        
        if (!pedestalUIDict.tryGetValue(id, out var itemUIData))
        {
            return;
        }
        if (itemUIData.turretType > 0)
        {
            return;
        }

        var turretConfig = GTurretConfig.getG(turretType);
        var modelConfig = GModelConfig.getG(turretConfig.model);
        BattleUIManager.instance.loadVersionAsset(modelConfig.model, (b, s, arg3) =>
        {
            if (!b || arg3 == null)
            {
                Ctrl.log("战斗资源加载失败", modelConfig.model);
                return;
            }
            
            var prefabObj = arg3 as GameObject;
            var turretObj = Instantiate(prefabObj, transform);
            turretObj.transform.position = itemUIData.pos;
            turretObj.transform.localScale = new Vector3(turretConfig.scale, turretConfig.scale, turretConfig.scale);
            var pedestalComp = turretObj.GetComponent<PedestalUI>();
            pedestalComp.id = id;
            pedestalComp.turretType = turretType;

            // 开火点
            var posArr = new Vector2[pedestalComp.firePosArr.Length];
            for (int i = 0; i < pedestalComp.firePosArr.Length; i++)
            {
                posArr[i] = pedestalComp.firePosArr[i].position;
            }
        
            // 通知战斗建造炮台
            var param = new Scene2BattleParam()
            {
                type = Scene2BattleType.createTurret,
                turretId = id,
                turretType = turretType,
                firePosArr = posArr,
                pos = turretObj.transform.position,
            };
            BattleManager.instance.scene2BattleAction?.Invoke(param);
        
            // 炮台数据
            itemUIData.turretType = turretType;
            itemUIData.unitSerialId = param.unit.unitSerialId;

            var battleData = DYBattleData.shareData();
            // 炮台Id
            if (!battleData.turretIdList.contains(turretType))
            {
                battleData.turretIdList.Add(turretType);
            }
            
            turretObjMap[param.unit.unitSerialId] = turretObj; 
                
            // 休闲动画
            pedestalComp.playIdleAni();
        });
    }

    /// <summary>
    /// 移除炮台
    /// </summary>
    /// <param name="id">基座Id</param>
    public void removeTurretObj(int id)
    {
        if (pedestalUIDict.tryGetValue(id, out var pedestalItemData))
        {
            if (pedestalItemData.unitSerialId > 0)
            {
                BattleManager.instance.heroUnitManager.setDead(pedestalItemData.unitSerialId);    
            }
            pedestalItemData.turretType = 0;
            
            var obj = Object.Instantiate(BattleUIManager.instance.pedestalPrefab, transform);
            obj.transform.SetParent(transform);
            obj.transform.position = pedestalItemData.pos;
            var pedestalComp = obj.GetComponent<PedestalUI>();
            pedestalComp.id = id;
            pedestalComp.turretType = 0;
        }
    }

    /// <summary>
    /// 播放单位技能动画
    /// </summary>
    public void playUnitSkillAni(Battle2SceneParam param)
    {
        if (turretObjMap.tryGetValue(param.serialId, out var tmpObj))
        {
            var pedestalComp = tmpObj.GetComponent<PedestalUI>();
            pedestalComp.playUnitSkillAni();
        }
    }
    
    /// <summary>
    /// 销毁战斗
    /// </summary>
    public void destroyBattle()
    {
        if (pedestalUIDict != null)
        {
            pedestalUIDict.clear();
        }

        if (turretObjMap != null)
        {
            turretObjMap.clear();
        }
    }
}
