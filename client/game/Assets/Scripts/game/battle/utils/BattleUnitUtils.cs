using System.Collections.Generic;
using ShineEngine;

public class BattleUnitUtils
{
    /// <summary>
    /// 创建炮台战斗单位
    /// </summary>
    /// <param name="id"></param>
    /// <param name="turretType"></param>
    /// <returns></returns>
    public static BaseUnit createTurretBattleUnit(CreateTurretParam param)
    {
        if (param.turretType == TurretType.Gun)
        {
            return createGunBattleUnit(param);
        }

        return null;
    }
    
    /// <summary>
    /// 机枪战斗单位
    /// </summary>
    /// <param name="param"></param>
    /// <returns></returns>
    public static BaseUnit createGunBattleUnit(CreateTurretParam param)
    {
        var attrKvList = new List<AttributeKVData>();
        attrKvList.Add(new AttributeKVData() {tag = GAttributeType.Physics, value = 20});
        attrKvList.Add(new AttributeKVData() {tag = GAttributeType.Hp, value = 100});

        SList<BaseEmiter> emiterList = new SList<BaseEmiter>();
        if (param.firePosArr != null)
        {
            foreach (var firePos in param.firePosArr)
            {
                var emiter = new GunEmiter()
                {
                    fireRate = 0.2F,
                    firePos = firePos,
                };
                emiterList.add(emiter);
            }
        }
        
        // 创建一个战斗单位
        var unit = BattleManager.instance.heroUnitManager.createHeroUnit(new CreateBattleUnitParam()
        {
            unitId = 0,
            attrKvList = attrKvList,
            emiterArr = emiterList.toArray(),
        });

        return unit;
    }
}