using ShineEngine;
using UnityEngine;

/// <summary>
/// 怪物生成管理器
/// </summary>
public class BattleMonsterSpawnManager : MonoBehaviour
{
    // 怪物预制体
    public GameObject[] monsterPrefabArr;

    private void Update()
    {
        onUpdate(Time.deltaTime);
    }

    /// <summary>
    /// 帧刷新
    /// </summary>
    /// <param name="delay"></param>
    public void onUpdate(float delay)
    {
        if (Input.GetKeyDown(KeyCode.A))
        {
            spawnMonster();
        }
    }

    /// <summary>
    /// 生成怪物
    /// </summary>
    public void spawnMonster()
    {
        var index = MathUtils.randomRange(0, monsterPrefabArr.Length);
        var monsterPrefab = monsterPrefabArr[index];

        var startPosParam = BattleManager.instance.getStartPosParam(0);
        var startPos = new Vector3(startPosParam.pos.x, startPosParam.pos.y, 0);
        var monsterObj = Instantiate(monsterPrefab, startPos, Quaternion.identity, transform);
        var baseUnit = BattleManager.instance.monsterUnitManager.createMonsterUnit(new CreateBattleUnitParam()
        {
            unitId = 1,
            unitObj = monsterObj,
            posParam = startPosParam,
            targetPosParam = BattleManager.instance.getNextPosParam(startPosParam),
        });
        monsterObj.GetComponent<Monster>().setUnitSerialId(baseUnit.unitSerialId);
    }
}