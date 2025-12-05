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
            handleCreateBullet(param);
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
            if (param.isLastPlatform)
            {
                instance.cameraMoveUI.trainStop();   
                AudioUtils.playUnitySound(AudioUtils.trainhonk);
            }
        }
        else if (param.type == Battle2SceneType.trainCloseWindow) // 关窗
        {
            instance.trainUIManager.playLadderCompCloseAni();
            instance.trainUIManager.playWindowCloseAni();
            MainC.audio.playSound(AudioUtils.closethedoor);
        }
        else if (param.type == Battle2SceneType.trainWheelAniStart) // 车轮启动
        {
            instance.trainUIManager.playWheelStart();
            MainC.audio.playMusic(AudioUtils.bgmBattleMusic);
        }
        else if (param.type == Battle2SceneType.trainOpenWindow) // 开窗
        {
            instance.trainUIManager.stopWheelMoveEffect();
            instance.bgMoveUIComp.canMove = false;
            instance.trainUIManager.playWindowOpenAni();
            instance.trainUIManager.playLadderOpenAni();
            
            MainC.audio.playSound(AudioUtils.soundTrainStop);
            MainC.audio.playMusic(AudioUtils.bgmMusic);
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
        else if (param.type == Battle2SceneType.fireBulletEffect) // 子弹发射特效
        {
            handleFireBulletEffect(param);
        }
        else if (param.type == Battle2SceneType.bulletHitEffect) // 子弹命中特效
        {
            handleBulletHitEffect(param);
        }
        else if (param.type == Battle2SceneType.showRageText) // 显示惊吓文本
        {
            handleShowRageText(param);
        }
        else if (param.type == Battle2SceneType.destroyBulletEffect) // 销毁施法特效
        {
            handleDestroyBulletEffect(param);
        }
        else if (param.type == Battle2SceneType.showSoulNum)
        {
            handleShowSoulNum(param);
        }
        else if (param.type == Battle2SceneType.turretBs)
        {
            handleTurretBs(param);
        }
        else if (param.type == Battle2SceneType.turretBs2)
        {
            handleTurretBs2(param);
        }
        else if (param.type == Battle2SceneType.refreshNewMonster)
        {
            instance.uguiUIBattle.refreshNewMonster();
        }
        else if (param.type == Battle2SceneType.turretPlayIdleRedAni)
        {
            instance.pedestalUIManager.playUnitIdleRedAni(param);
        }
        else if (param.type == Battle2SceneType.bxHeadShow)
        {
            instance.pedestalUIManager.bxHeadShow(param);
        }
        else if (param.type == Battle2SceneType.bxHeadHide)
        {
            instance.pedestalUIManager.bxHeadHide(param);
        }
        else if (param.type == Battle2SceneType.hideBullet)
        {
            handleHideBullet(param);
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
            var hpObj = monsterConfig.boss == 1 ? getHpBossObj() : getHpObj();
            var hpBarComp = hpObj.GetComponent<HpBar>();
            hpBarComp.unitSerialId = param.serialId;
            hpBarComp.setHp(param.curHp, param.maxHp);
            
            // 创建怪物
            var obj = arg3 as GameObject;
            var monsterObj = BattleObjectPool.instance.getFromPool(obj);
            var monsterComp = monsterObj.GetComponent<Monster>();
            monsterComp.initMonsterData();
            monsterComp.unitId = param.unitId;
            monsterComp.unitSerialId = param.serialId;
            monsterComp.preMonsterPosId = param.preMonsterPosId;
            monsterComp.hpBar = hpBarComp;
            monsterComp.isBoss = monsterConfig.boss == 1;
            monsterComp.resetData();
            monsterObj.transform.position = param.pos;
            if (BattleManager.instance.isMain())
            {
                var scale = ConstantUtils.mainMonsterScaleRate * monsterConfig.scale;
                monsterObj.transform.localScale = new Vector3(scale, scale, scale);    
            }
            else
            {
                monsterObj.transform.localScale = new Vector3(monsterConfig.scale, monsterConfig.scale, monsterConfig.scale);
            }

            var spriteRender = monsterObj.GetComponent<SpriteRenderer>();
            var material = getMonsterMaterial(monsterConfig.boss == 1);
            spriteRender.material = material;
            
            instance.monsterDict.Add(param.serialId, monsterObj);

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
            
            monsterComp.offsetY = shapeComp.height * monsterConfig.scale / 2 - 0.1F * monsterConfig.scale; // 0.1是10/100 怪物底部有30像素的偏移
        });
    }

    /// <summary>
    /// 被攻击
    /// </summary>
    /// <param name="param"></param>
    public void beAtk(Battle2SceneParam param)
    {
        if (instance.monsterDict.TryGetValue(param.serialId, out var tmpObj))
        {
            var monsterComp = tmpObj.GetComponent<Monster>();
            monsterComp.hpBar.changeHp(param.curHp);

            var atkVal = (int)param.val;
            if (atkVal > 0 || param.isDodge)
            {
                var popupTextObj = getPopupTextObj();
                popupTextObj.GetComponent<PopupText>().startFloating(tmpObj.transform.position, param);    
            }

            if (param.isDie)
            {
                // 血条
                if (monsterComp.hpBar.gameObject)
                {
                    var monsterConfig = GMonsterConfig.getG(monsterComp.unitId);
                    if (monsterConfig.boss == 1)
                    {
                        backHpBossObj(monsterComp.hpBar.gameObject);
                    }
                    else
                    {
                        backHpObj(monsterComp.hpBar.gameObject);    
                    }
                }
                
                // 惊吓
                if (monsterComp.rageTextUIComp)
                {
                    monsterComp.rageTextUIComp.hide();
                }
                // 怪物
                instance.monsterDict.Remove(param.serialId);
                BattleObjectPool.instance.backToPool(tmpObj);
                
                // 灵魂球
                if (param.soulNum > 0 && !param.isEat)
                {
                    var soulObj = getSoulObj();
                    var soulComp = soulObj.GetComponent<UguiBattleItemSoul>();
                    if (soulComp == null)
                    {
                        soulComp = soulObj.AddComponent<UguiBattleItemSoul>();
                    }
                    soulComp.show(tmpObj.transform.position, param.soulNum);
                }
                
                // playMonsterDieEffect(tmpObj);
            }
            else
            {
                monsterComp.beAtk();
            }
        }
    }

    /// <summary>
    /// 怪物死亡特效
    /// </summary>
    /// <param name="monsterObj"></param>
    public void playMonsterDieEffect(GameObject monsterObj)
    {
        var vfxConfig = GVfxTypeConfig.getG(EffectIdType.effectId1405001);
        loadPrefab(vfxConfig.effect, prefabObj =>
        {
            var effectObj = BattleObjectPool.instance.getFromPool(prefabObj);
            effectObj.transform.position = monsterObj.transform.position;
            effectObj.transform.localScale = new Vector3(vfxConfig.scale, vfxConfig.scale, vfxConfig.scale);
            var effectUI = effectObj.GetComponent<EffectAniUI>();
            if (effectUI == null)
            {
                effectUI = effectObj.AddComponent<EffectAniUI>();
            }
            effectUI.playAniName("die");
        });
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
                var unitComp = tmpObj.GetComponentInChildren<UnitUI>();
                unitComp.playUnitSkillAni(param);
            }
        }
        else if (param.npcType == NPCType.turret)
        {
            instance.pedestalUIManager.playUnitSkillAni(param);
        }
    }

    /// <summary>
    /// 显示惊吓文本
    /// </summary>
    /// <param name="param"></param>
    public void handleShowRageText(Battle2SceneParam param)
    {
        if (!instance.monsterDict.TryGetValue(param.serialId, out var monsterObj))
        {
            return;
        }
        var monsterComp = monsterObj.GetComponent<Monster>();
        if (monsterComp == null)
        {
            return;
        }
        
        var rageTextObj = getRageTextObj();
        var rageTextUIComp = rageTextObj.GetComponent<RageTextUI>();
        if (rageTextUIComp == null)
        {
            rageTextUIComp = rageTextObj.AddComponent<RageTextUI>();
        }
        rageTextUIComp.monsterUnitSerialId = param.serialId;
        var monsterConfig = GMonsterConfig.getG(param.unitId);
        var talkArr = monsterConfig.talk;
        if (param.isStation)
        {
            talkArr = monsterConfig.talk1;
        }
        if (talkArr.Length <= 0)
        {
            return;
        }
        rageTextUIComp.setText(talkArr[MathUtils.randomRange2(0, talkArr.Length - 1)]);
        rageTextUIComp.show();
    }

    /// <summary>
    /// 显示灵魂球数
    /// </summary>
    /// <param name="param"></param>
    public void handleShowSoulNum(Battle2SceneParam param)
    {
        if (pedestalUIManager.getTurretObj(param.serialId))
        {
            param.skillType = EnumBattleSkillType.bxgTu;
            instance.pedestalUIManager.playUnitSkillAni(param);
        }

        TimeDriver.instance.setTimeOut(() =>
        {
            // 灵魂球
            if (param.soulNum > 0)
            {
                var soulObj = getSoulObj();
                var soulComp = soulObj.GetComponent<UguiBattleItemSoul>();
                if (soulComp == null)
                {
                    soulComp = soulObj.AddComponent<UguiBattleItemSoul>();
                }
                soulComp.show(param.pos, param.soulNum);
            }
        }, 400);
    }

    /// <summary>
    /// 炮台变身
    /// </summary>
    /// <param name="param"></param>
    public void handleTurretBs(Battle2SceneParam param)
    {
        instance.pedestalUIManager.turretBs(param.serialId, param.id);
    }
    
    /// <summary>
    /// 炮台变身2
    /// </summary>
    /// <param name="param"></param>
    public void handleTurretBs2(Battle2SceneParam param)
    {
        instance.pedestalUIManager.turretBs2(param.serialId, param.id);
    }
}