using ShineEngine;
using UnityEngine;
using Object = System.Object;

public partial class BattleUIManager
{
    // 预制体对象
    public SMap<string, GameObject> prefabMap = new();
    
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
        else if (param.type == Battle2SceneType.playUnitSkillAni)
        {
            playUnitSkillAni(param);
        }
    }

    /// <summary>
    /// 创建一个怪
    /// </summary>
    public void createMonster(Battle2SceneParam param)
    {
        var monsterConfig = GMonsterConfig.getG(param.unitId);
        var monsterModel = monsterConfig.model;
        var modelConfig = GModelConfig.getG(monsterModel);

        loadVersionAsset(modelConfig.model, (b, s, arg3) =>
        {
            if (!b || arg3 == null)
            {
                Ctrl.log("战斗资源加载失败", modelConfig.model);
                return;
            }

            // 创建血条
            var hpObj = getHpObj();
            var hpBarComp = hpObj.GetComponent<HpBar>();
            hpBarComp.unitSerialId = param.serialId;
            hpBarComp.setHp(param.curHp, param.maxHp);
            
            // 创建怪物
            var obj = arg3 as GameObject;
            var monsterObj = BattleObjectPool.instance.getFromPool(obj);
            var monsterComp = monsterObj.GetComponent<Monster>();
            monsterComp.unitId = param.unitId;
            monsterComp.unitSerialId = param.serialId;
            monsterComp.hpBar = hpBarComp;
            monsterComp.dir = PathPosDir.NONE;
            monsterObj.transform.position = param.pos;
            monsterObj.transform.localScale = new Vector3(monsterConfig.scale, monsterConfig.scale, monsterConfig.scale);
            
            // 偏移
            var monsterRenderComp = monsterObj.GetComponent<SpriteRenderer>();
            var monsterBounds = monsterRenderComp.bounds;
            var minY = monsterBounds.min.y;
            var maxY = monsterBounds.max.y;
            var offsetY = (maxY - minY) / 2;
            hpBarComp.offsetY = offsetY;
            monsterComp.offsetY = offsetY;
            
            instance.objDict.Add(param.serialId, monsterObj);

            // var circleObj = Instantiate(instance.posCirclePrefab);
            // circleObj.transform.position =
            //     BattleManager.instance.monsterUnitManager.unitMap[param.serialId].targetParam.pos;
        });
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
            var popupTextObj = getPopupTextObj();
            popupTextObj.GetComponent<PopupText>().resetData((int)param.val);
            popupTextObj.transform.position = tmpObj.transform.position;

            if (param.isDie)
            {
                // 血条
                if (monsterComp.hpBar.gameObject)
                {
                    backHpObj(monsterComp.hpBar.gameObject);
                }
                
                // 怪物
                instance.objDict.Remove(param.serialId);
                BattleObjectPool.instance.backToPool(tmpObj);
                
                // 播放死亡动画
            }
        }
    }
    
    /// <summary>
    /// 播放技能动画
    /// </summary>
    /// <param name="param"></param>
    public void playUnitSkillAni(Battle2SceneParam param)
    {
        if (instance.objDict.TryGetValue(param.serialId, out var tmpObj))
        {
            var unitComp = tmpObj.GetComponent<UnitUI>();
            unitComp.playUnitSkillAni(param);
        }
    }
}