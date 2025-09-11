using System.Collections.Generic;
using ShineEngine;
using UnityEngine;

public class PedestalManager : MonoBehaviour
{
    private void Start()
    {
        if (BattleManager.instance.pedestalManager == null)
        {
            BattleManager.instance.pedestalManager = this;    
        }
        
        var pedestalArr = GetComponentsInChildren<Pedestal>();
        for (int i = 0; i < pedestalArr.Length; i++)
        {
            var pedestal = pedestalArr[i];
            var id = pedestal.id;
            var turretType = pedestal.turretType;
            
            BattleManager.instance.battleDataManager.pedestalDict.Add(id, new PedestalItemData()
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
    public void createTurretObj(int id, int turretType)
    {
        if (!BattleManager.instance.battleDataManager.pedestalDict.TryGetValue(id, out var pedestalItemData))
        {
            return;
        }
        
        if (pedestalItemData.turretType > 0)
        {
            if (BattleManager.instance.isShowLog)
            {
                Ctrl.log("战斗--基座已有炮台，不能创建", id, turretType);
            }
            return;
        }
        
        GameObject obj = null;
        if (turretType == TurretType.Gun)
        {
            obj = Object.Instantiate(BattleManager.instance.turretGunPrefab, transform);
        }

        if (obj == null) return;

        obj.transform.position = pedestalItemData.pos;
        var pedestalComp = obj.GetComponent<Pedestal>();
        pedestalComp.id = id;
        pedestalComp.turretType = turretType;
        
        var attrKvList = new List<AttributeKVData>();
        attrKvList.Add(new AttributeKVData() {tag = GAttributeType.Physics, value = 20});
        attrKvList.Add(new AttributeKVData() {tag = GAttributeType.Hp, value = 100});
        
        // 创建一个战斗单位
        var unit = BattleManager.instance.heroUnitManager.createHeroUnit(new CreateBattleUnitParam()
        {
            unitObj = obj,
            unitId = 0,
            attrKvList = attrKvList,
        });
        
        var emiterComp = obj.GetComponent<BaseEmiter>();
        emiterComp.unit = unit;
        
        // 炮台数据
        pedestalItemData.turretType = turretType;
        pedestalItemData.unitSerialId = unit.unitSerialId;
        
        // 炮台Id
        if (!BattleManager.instance.battleDataManager.turretIdList.Contains(turretType))
        {
            BattleManager.instance.battleDataManager.turretIdList.Add(turretType);    
        }
    }

    /// <summary>
    /// 移除炮台
    /// </summary>
    /// <param name="id">基座Id</param>
    public void removeTurretObj(int id)
    {
        if (BattleManager.instance.battleDataManager.pedestalDict.TryGetValue(id, out var pedestalItemData))
        {
            if (pedestalItemData.unitSerialId > 0)
            {
                BattleManager.instance.heroUnitManager.setDead(pedestalItemData.unitSerialId);    
            }
            pedestalItemData.turretType = 0;
            
            var obj = Object.Instantiate(BattleManager.instance.pedestalPrefab, transform);
            obj.transform.SetParent(transform);
            obj.transform.position = pedestalItemData.pos;
            var pedestalComp = obj.GetComponent<Pedestal>();
            pedestalComp.id = id;
            pedestalComp.turretType = 0;
        }
    }
}
