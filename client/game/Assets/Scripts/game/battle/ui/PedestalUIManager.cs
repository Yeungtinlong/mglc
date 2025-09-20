using System.Collections.Generic;
using UnityEngine;

public class PedestalUIManager : MonoBehaviour
{
    // 基座数据
    [HideInInspector]
    public Dictionary<int, PedestalItemData> pedestalDict = new Dictionary<int, PedestalItemData>();
    
    // 炮台Id
    [HideInInspector]
    public List<int> turretIdList = new List<int>();
    
    private void Start()
    {
        var pedestalUIManager = GetComponent<PedestalUIManager>();
        BattleUIManager.instance.pedestalUIManager = pedestalUIManager;
        
        var pedestalArr = GetComponentsInChildren<PedestalUI>();
        for (int i = 0; i < pedestalArr.Length; i++)
        {
            var pedestal = pedestalArr[i];
            var id = pedestal.id;
            var turretType = pedestal.turretType;
            
            pedestalDict.Add(id, new PedestalItemData()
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
    /// <param name="id"></param>
    /// <param name="turretType"></param>
    public void createTurretObj(CreateTurretParam createParam)
    {
        int id = createParam.id;
        int turretType = createParam.turretType;
        
        if (!pedestalDict.TryGetValue(id, out var pedestalItemData))
        {
            return;
        }
        if (pedestalItemData.turretType > 0)
        {
            return;
        }
        
        GameObject obj = null;
        if (turretType == TurretType.Gun)
        {
            obj = Instantiate(BattleUIManager.instance.turretGunPrefab2, transform);
        }

        if (obj == null) return;

        obj.transform.position = pedestalItemData.pos;
        var pedestalComp = obj.GetComponent<PedestalUI>();
        pedestalComp.id = id;
        pedestalComp.turretType = turretType;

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
        };
        BattleManager.instance.scene2BattleAction?.Invoke(param);
        
        // 炮台数据
        pedestalItemData.turretType = turretType;
        pedestalItemData.unitSerialId = param.unit.unitSerialId;
        
        // 炮台Id
        if (!turretIdList.Contains(turretType))
        {
            turretIdList.Add(turretType);    
        }
    }

    /// <summary>
    /// 移除炮台
    /// </summary>
    /// <param name="id">基座Id</param>
    public void removeTurretObj(int id)
    {
        if (pedestalDict.TryGetValue(id, out var pedestalItemData))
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
}
