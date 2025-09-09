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
        else if (Input.GetKeyDown(KeyCode.Q))
        {
            fireBullet();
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
    
    /// <summary>
    /// 发射子弹
    /// </summary>
    public void fireBullet()
    {
        var bullet = BattleObjectPool.instance.getFromPool(BattleManager.instance.bulletPrefab);
        bullet.transform.position = Vector2.zero;

        var monsterArr = BattleManager.instance.GetComponentsInChildren<Monster>();
        if (monsterArr.Length <= 0)
        {
            Ctrl.log("未找到怪物信息");
            return;
        }
        
        var targetObj = monsterArr[Random.Range(0, monsterArr.Length)].gameObject;
        bullet.GetComponent<Bullet>().targetObj = targetObj;
        bullet.GetComponent<Bullet>().speed = 10F;
        bullet.GetComponent<Bullet>().maxTime = Time.time + 3;
    }
}