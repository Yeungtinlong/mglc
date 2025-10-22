using ShineEngine;
using UnityEngine;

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
        else if (param.type == Battle2SceneType.trainMove)
        {
            instance.bgMoveUIComp.canMove = true;  
            instance.cameraMoveUI.trainMove();    
        }
        else if (param.type == Battle2SceneType.trainStop)
        {
            trainStop();
            
            instance.uguiUIBattle.refreshStationBoss();
        }
        else if (param.type == Battle2SceneType.trainPrepareEnterStation)
        {
            instance.cameraMoveUI.trainStop();
        }
        else if (param.type == Battle2SceneType.trainCloseWindow) // 关窗
        {
            instance.trainUIManager.playLadderCompCloseAni();
            instance.trainUIManager.playWindowCloseAni();
        }
        else if (param.type == Battle2SceneType.trainWheelAniStart) // 车轮启动
        {
            instance.trainUIManager.playWheelStart();
        }
        else if (param.type == Battle2SceneType.trainOpenWindow) // 开窗
        {
            instance.bgMoveUIComp.canMove = false;
            instance.trainUIManager.playWindowOpenAni();
            instance.trainUIManager.playLadderOpenAni();
        }
        else if (param.type == Battle2SceneType.refreshExp) // 刷新经验值
        {
            instance.uguiUIBattle.refreshExp();
        }
        else if (param.type == Battle2SceneType.refreshMonsterNum) // 刷新怪物
        {
            instance.uguiUIBattle.refreshMonsterNumPro();
        }
        else if (param.type == Battle2SceneType.refreshHeroSkill) // 刷新英雄技能
        {
            instance.uguiUIBattle.refreshHeroSkill(param.id, param.intVal);
        }
        else if (param.type == Battle2SceneType.alterHelperState) // 状态机状态
        {
            _stateHelper.alterState(param.helperState);
        }
        else if (param.type == Battle2SceneType.refreshRes) // 刷新资源
        {
            instance.uguiUIBattle.refreshRes();
        }
    }

    /// <summary>
    /// 火车停下
    /// </summary>
    public void trainStop()
    {
        instance.trainUIManager.playWheelStop();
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

            // 惊吓
            RageTextUI rageTextUIComp = null;
            if (MathUtils.randomRange2(1, 100) <= GConstant.talkProbability && monsterConfig.talk.Length > 0)
            {
                var rageTextObj = getRageTextObj();
                rageTextUIComp = rageTextObj.GetComponent<RageTextUI>();
                rageTextUIComp.setText(monsterConfig.talk[MathUtils.randomRange(0, monsterConfig.talk.Length - 1)]);
            }
            
            // 创建怪物
            var obj = arg3 as GameObject;
            var monsterObj = BattleObjectPool.instance.getFromPool(obj);
            var monsterComp = monsterObj.GetComponent<Monster>();
            monsterComp.unitId = param.unitId;
            monsterComp.unitSerialId = param.serialId;
            monsterComp.preMonsterPosId = param.preMonsterPosId;
            monsterComp.hpBar = hpBarComp;
            monsterComp.rageTextUIComp = rageTextUIComp;
            monsterComp.resetData();
            monsterObj.transform.position = param.pos;
            monsterObj.transform.localScale = new Vector3(monsterConfig.scale, monsterConfig.scale, monsterConfig.scale);
            
            instance.objDict.Add(param.serialId, monsterObj);

            var shapeComp = monsterObj.GetComponent<ShapeUI>();
            // 设置怪物形状
            var battleParam = new Scene2BattleParam()
            {
                type = Scene2BattleType.setUnitShape,
                serialId = param.serialId,
                npcType = NPCType.monster,
                shapeData = new ObjShapeData()
                {
                    shapeType = shapeComp.shapeType,
                    radius = shapeComp.radius,
                    size = new Vector2(shapeComp.width * monsterConfig.scale, shapeComp.height * monsterConfig.scale),
                }
            };
            BattleManager.instance.scene2BattleAction?.Invoke(battleParam);
            
            monsterComp.offsetY = shapeComp.height * monsterConfig.scale / 2 - 0.3F * monsterConfig.scale; // 0.3是30/100 怪物有30像素的偏移
        });
    }

    /// <summary>
    /// 创建子弹
    /// </summary>
    /// <param name="param"></param>
    public void createBullet(Battle2SceneParam param)
    {
        var bulletConfig = GBattleBulletConfig.getG(param.bulletId);
        loadVersionAsset(bulletConfig.effect, (b, s, arg3) =>
        {
            if (!b || arg3 == null)
            {
                Ctrl.log("战斗资源加载失败", bulletConfig.effect);
                return;
            }
            
            var bulletPrefab = arg3 as GameObject;
            if (BattleManager.instance.emiterItemManager.emitItemDict.TryGetValue(param.serialId, out var itemData))
            {
                GameObject obj = BattleObjectPool.instance.getFromPool(bulletPrefab);
                obj.transform.position = itemData.itemPos;
                obj.transform.localScale = new Vector3(bulletConfig.scale, bulletConfig.scale, bulletConfig.scale);
                var bulletComp = obj.GetComponent<Bullet>();
                bulletComp.serialId = param.serialId;
            
                instance.objDict.Add(param.serialId, obj);
            
                // 设置子弹形状
                var shapeComp = obj.GetComponent<ShapeUI>();
                var battleParam = new Scene2BattleParam()
                {
                    type = Scene2BattleType.setBulletShape,
                    serialId = param.serialId,
                    shapeData = new ObjShapeData()
                    {
                        shapeType = shapeComp.shapeType,
                        radius = shapeComp.radius,
                        size = new Vector2(shapeComp.width, shapeComp.height),
                    }
                };
                BattleManager.instance.scene2BattleAction?.Invoke(battleParam);
            }
        });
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
                
                // 惊吓
                if (monsterComp.rageTextUIComp)
                {
                    monsterComp.rageTextUIComp.hide();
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
        if (param.npcType == NPCType.hero)
        {
            if (instance.objDict.TryGetValue(param.serialId, out var tmpObj))
            {
                var unitComp = tmpObj.GetComponent<UnitUI>();
                unitComp.playUnitSkillAni(param);
            }
        }
        else if (param.npcType == NPCType.turret)
        {
            instance.pedestalUIManager.playUnitSkillAni(param);
        }
    }
}