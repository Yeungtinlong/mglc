using System.Collections.Generic;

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
        var attrKvList = new List<AttributeKVData>();
        attrKvList.Add(new AttributeKVData() {tag = GAttributeType.Physics, value = 20});
        attrKvList.Add(new AttributeKVData() {tag = GAttributeType.Hp, value = 100});
        
        // 创建一个战斗单位
        var unit = BattleManager.instance.heroUnitManager.createHeroUnit(new CreateBattleUnitParam()
        {
            unitId = 0,
            attrKvList = attrKvList,
            emiter = param.emiter,
        });

        return unit;
    }
}