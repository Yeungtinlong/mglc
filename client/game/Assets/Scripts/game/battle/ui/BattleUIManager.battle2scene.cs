using System;
using UnityEngine;

public partial class BattleUIManager
{
    // 战斗2场景事件
    public Action<Battle2SceneParam> battle2SceneAction => handleBattleEvent;
    
    /// <summary>
    /// 处理战斗事件
    /// </summary>
    /// <param name="param"></param>
    public void handleBattleEvent(Battle2SceneParam param)
    {
        if (param.type == Battle2SceneType.createMonster)
        {
            createMonster(param);
        }
        else if (param.type == Battle2SceneType.destoryMonster)
        {
        }
        else if (param.type == Battle2SceneType.createBullet)
        {
            createBullet(param);
        }
        else if (param.type == Battle2SceneType.destroyBullet)
        {
            destroyBullet(param);
        }
        else if (param.type == Battle2SceneType.beAtk)
        {
            beAtk(param);
        }
    }

    /// <summary>
    /// 创建一个怪
    /// </summary>
    public void createMonster(Battle2SceneParam param)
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

        instance.objDict.Add(param.serialId, monsterObj);
    }

    /// <summary>
    /// 创建子弹
    /// </summary>
    /// <param name="param"></param>
    public void createBullet(Battle2SceneParam param)
    {
        if (BattleManager.instance.emiterItemManager.emitItemDict.TryGetValue(param.serialId, out var itemData))
        {
            GameObject obj = BattleObjectPool.instance.getFromPool(instance.bulletPrefab);
            obj.transform.position = itemData.itemPos;
            var bulletComp = obj.GetComponent<Bullet>();
            bulletComp.serialId = param.serialId;
            
            instance.objDict.Add(param.serialId, obj);
        }
    }
    
    /// <summary>
    /// 销毁子弹
    /// </summary>
    /// <param name="param"></param>
    public void destroyBullet(Battle2SceneParam param)
    {
        if (instance.objDict.TryGetValue(param.serialId, out var tmpObj))
        {
            BattleObjectPool.instance.backToPool(tmpObj);
            instance.objDict.Remove(param.serialId);
        }
    }

    /// <summary>
    /// 被攻击
    /// </summary>
    /// <param name="param"></param>
    public void beAtk(Battle2SceneParam param)
    {
        if (instance.objDict.TryGetValue(param.serialId, out var tmpObj))
        {
            var monsterComp = tmpObj.GetComponent<Monster>();
            monsterComp.hpBar.changeHp(param.curHp);
            var popupTextObj = BattleObjectPool.instance.getFromPool(instance.popupTextPrefab);
            popupTextObj.GetComponent<PopupText>().resetData((int)param.val);
            popupTextObj.transform.position = tmpObj.transform.position;

            if (param.isDie)
            {
                instance.objDict.Remove(param.serialId);
                BattleObjectPool.instance.backToPool(tmpObj);
                
                // 播放死亡动画
            }
        }
    }
}