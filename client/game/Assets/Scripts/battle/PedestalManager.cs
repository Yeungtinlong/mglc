using System;
using UnityEngine;

public class PedestalManager : MonoBehaviour
{
    private void Start()
    {
        var pedestalArr = GetComponentsInChildren<Pedestal>();
        for (int i = 0; i < pedestalArr.Length; i++)
        {
            var pedestal = pedestalArr[i];
            var id = pedestal.id;
            var turretType = pedestal.turretType;
            if (turretType > 0)
            {
                BattleManager.instance.battleDataManager.pedestalDict.Add(id, new PedestalItemData()
                {
                    id = id,
                    terretType = turretType,
                });

                // 创建一个战斗单位
                BattleManager.instance.heroUnitManager.createHeroUnit(new CreateBattleUnitParam()
                {
                    unitObj = pedestal.gameObject,
                    unitId = 0,
                });
            }
        }
    }
}
