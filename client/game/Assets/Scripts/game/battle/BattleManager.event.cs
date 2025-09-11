using System;
using System.Collections.Generic;
using UnityEngine;

public partial class BattleManager
{
    // 战斗场景事件
    [HideInInspector]
    public Action<BattleSceneEventParam> battleSceneEventAction;
    
    /// <summary>
    /// 初始化战斗场景事件
    /// </summary>
    public void initBattleSceneEventAction()
    {
        battleSceneEventAction = param =>
        {
            handleBattleEvent(param);
        };
    }
    
    /// <summary>
    /// 处理战斗事件
    /// </summary>
    /// <param name="param"></param>
    public void handleBattleEvent(BattleSceneEventParam param)
    {
        if (param.eventType == BattleSceneEventType.createMonster)
        {
            createMonster(param);
        }
        else if (param.eventType == BattleSceneEventType.destoryMonster)
        {
            
        }
        else if (param.eventType == BattleSceneEventType.createBullet)
        {
            createBullet(param);
        }
        else if (param.eventType == BattleSceneEventType.destroyBullet)
        {
            destroyBullet(param);
        }
        else if (param.eventType == BattleSceneEventType.beAtk)
        {
            beAtk(param);
        }
    }

    /// <summary>
    /// 创建一个怪
    /// </summary>
    public void createMonster(BattleSceneEventParam param)
    {
        var tmpMonsterPrefab = monsterPrefab[0];
        if (param.unitId == 1001)
        {
            tmpMonsterPrefab = monsterPrefab[0];
        }
        else if (param.unitId == 1002)
        {
            tmpMonsterPrefab = monsterPrefab[1];
        }
        else if (param.unitId == 1003)
        {
            tmpMonsterPrefab = monsterPrefab[2];
        }
        else if (param.unitId == 1004)
        {
            tmpMonsterPrefab = monsterPrefab[3];
        }

        var monsterObj = BattleObjectPool.instance.getFromPool(tmpMonsterPrefab);
        var monsterComp = monsterObj.GetComponent<Monster>();
        monsterComp.unitId = param.unitId;
        monsterComp.unitSerialId = param.serialId;
        monsterObj.transform.position = param.pos;
        monsterComp.initHp(param.curHp, param.maxHp);

        instance.battleDataManager.objDict.Add(param.serialId, monsterObj);
        
        // 测试使用
        if (isBattleOnly)
        {
            if (monsterUnitManager.unitMap.TryGetValue(param.serialId, out var baseUnit))
            {
                baseUnit.unitObj = monsterObj;
            }
        }
    }

    /// <summary>
    /// 创建子弹
    /// </summary>
    /// <param name="param"></param>
    public void createBullet(BattleSceneEventParam param)
    {
        if (BattleManager.instance.battleDataManager.emitItemDict.TryGetValue(param.serialId, out var itemData))
        {
            GameObject obj = BattleObjectPool.instance.getFromPool(param.prefab);
            obj.transform.position = itemData.itemPos;
            var bulletComp = obj.GetComponent<Bullet>();
            bulletComp.serialId = param.serialId;
            
            instance.battleDataManager.objDict.Add(param.serialId, obj);
        }
    }
    
    /// <summary>
    /// 销毁子弹
    /// </summary>
    /// <param name="param"></param>
    public void destroyBullet(BattleSceneEventParam param)
    {
        if (instance.battleDataManager.objDict.TryGetValue(param.serialId, out var tmpObj))
        {
            BattleObjectPool.instance.backToPool(tmpObj);
            instance.battleDataManager.objDict.Remove(param.serialId);
        }
    }

    /// <summary>
    /// 被攻击
    /// </summary>
    /// <param name="param"></param>
    public void beAtk(BattleSceneEventParam param)
    {
        if (instance.battleDataManager.objDict.TryGetValue(param.serialId, out var tmpObj))
        {
            var monsterComp = tmpObj.GetComponent<Monster>();
            monsterComp.hpBar.changeHp(param.curHp);
            var popupTextObj = BattleObjectPool.instance.getFromPool(BattleManager.instance.popupTextPrefab);
            popupTextObj.GetComponent<PopupText>().resetData((int)param.val);
            popupTextObj.transform.position = tmpObj.transform.position;

            if (param.isDie)
            {
                instance.battleDataManager.objDict.Remove(param.serialId);
                BattleObjectPool.instance.backToPool(tmpObj);
                
                // 播放死亡动画
            }
        }
    }
}

/// <summary>
/// 战斗场景事件类型
/// </summary>
public class BattleSceneEventType
{
    public const int none = 0;
    
    // 创建怪物
    public const int createMonster = 1;
    // 怪物销毁
    public const int destoryMonster = 2;

    // 创建子弹
    public const int createBullet = 100;
    // 销毁子弹
    public const int destroyBullet = 101;

    // 被攻击
    public const int beAtk = 200;
}

/// <summary>
/// 战斗场景事件参数
/// </summary>
public class BattleSceneEventParam
{
    // 事件类型
    public int eventType;

    // 单位Id
    public int unitId;

    // 唯一标识
    public int serialId;

    // 位置
    public Vector3 pos;

    // 预制体
    public GameObject prefab;

    // 血量
    public int maxHp;
    public int curHp;

    // 值
    public float val;
    
    // 是否死亡
    public bool isDie;
}