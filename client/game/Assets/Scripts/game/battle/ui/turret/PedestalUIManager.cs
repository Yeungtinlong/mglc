using ShineEngine;
using UnityEngine;

public partial class PedestalUIManager : MonoBehaviour
{
    // 炮台
    [HideInInspector]
    public SMap<int, GameObject> turretObjMap = new();

    // 临时炮台对象
    [HideInInspector] 
    public GameObject tmpTurretObj;

    // 基座数据
    [HideInInspector]
    public PedestalUI[] pedestalArr;
    
    /// <summary>
    /// 初始化炮台数据
    /// </summary>
    public void initPedestalData()
    {
        BattleUIManager.instance.pedestalUIManager = this;
                
        pedestalArr = GetComponentsInChildren<PedestalUI>();
        for (int i = 0; i < pedestalArr.Length; i++)
        {
            var pedestal = pedestalArr[i];
            var id = pedestal.id;
            var turretType = pedestal.turretType;
            pedestal.turretPos = pedestal.pedestalPosObj.position;
            
            DYBattleData.shareData().pedestalMap.Add(id, new BattlePedestalItemData()
            {
                id = id,
                turretType = turretType,
                pos = pedestal.transform.position,
                turretPos = pedestal.turretPos,
                isFlipX = pedestal.isFlipX,
            });
        }

        showOrHidePedestal(true);
    }

    /// <summary>
    /// 隐藏或显示基座
    /// </summary>
    /// <param name="show"></param>
    public void showOrHidePedestal(bool show)
    {
        for (int i = 0; i < pedestalArr.Length; i++)
        {
            var pedestal = pedestalArr[i];
            var id = pedestal.id;
            DYBattleData.shareData().pedestalMap.tryGetValue(id, out var itemData);
            pedestalArr[i].GetComponent<SpriteRenderer>().enabled = show && itemData.turretType == 0;
        }
    }
    
    /// <summary>
    /// 创建一个炮台
    /// </summary>
    /// <param name="createParam">炮台参数</param>
    public void createTurretObj(CreateTurretParam createParam)
    {
        int id = createParam.id;
        int turretType = createParam.turretType;
        
        if (!DYBattleData.shareData().pedestalMap.tryGetValue(id, out var itemData))
        {
            return;
        }
        if (itemData.turretType > 0)
        {
            return;
        }

        if (DYBattleData.shareData().cardData.turretItemMap.tryGetValue(turretType, out var turretItemData) && turretItemData.bsCardId > 0)
        {
            turretType = turretItemData.bsCardId;
        }
        var turretConfig = GTurretConfig.getG(turretType);
        var modelConfig = GModelConfig.getG(turretConfig.model);
        BattleUIManager.instance.loadVersionAsset(modelConfig.model, (b, s, arg3) =>
        {
            if (!b || arg3 == null)
            {
                Ctrl.log("战斗资源加载失败", modelConfig.model);
                return;
            }
            
            var prefabObj = arg3 as GameObject;
            var turretObj = Instantiate(prefabObj, transform);
            turretObj.transform.position = itemData.turretPos;
            turretObj.transform.localScale = new Vector3(turretConfig.scale, turretConfig.scale, turretConfig.scale);
            
            var pedestalComp = turretObj.GetComponentInChildren<PedestalUI>();
            pedestalComp.id = id;
            pedestalComp.turretType = turretType;
            pedestalComp.isFlipX = itemData.isFlipX;

            // 开火点
            Vector2[] posArr;
            Vector2[] bulletArr;
            var turretBxgGoldPos = Vector2.zero;
            if (itemData.isFlipX)
            {
                TurretFirePosFlipX[] fireTransformArr = pedestalComp.GetComponentsInChildren<TurretFirePosFlipX>();
                posArr = new Vector2[fireTransformArr.Length];
                for (int i = 0; i < fireTransformArr.Length; i++)
                {
                    posArr[i] = fireTransformArr[i].transform.position;
                }
                
                TurretBulletPosFlipX[] bulletTransformArr = pedestalComp.GetComponentsInChildren<TurretBulletPosFlipX>();
                bulletArr = new Vector2[bulletTransformArr.Length];
                for (int i = 0; i < bulletTransformArr.Length; i++)
                {
                    bulletArr[i] = bulletTransformArr[i].transform.position;
                }

                if (TurretType.isBxg(turretType))
                {
                    turretBxgGoldPos = pedestalComp.GetComponentInChildren<TurretBxgGoldPosFlipx>().transform.position;
                }
            }
            else
            {
                TurretFirePos[] fireTransformArr = pedestalComp.GetComponentsInChildren<TurretFirePos>();
                posArr = new Vector2[fireTransformArr.Length];
                for (int i = 0; i < fireTransformArr.Length; i++)
                {
                    posArr[i] = fireTransformArr[i].transform.position;
                }
                
                TurretBulletPos[] bulletTransformArr = pedestalComp.GetComponentsInChildren<TurretBulletPos>();
                bulletArr = new Vector2[bulletTransformArr.Length];
                for (int i = 0; i < bulletTransformArr.Length; i++)
                {
                    bulletArr[i] = bulletTransformArr[i].transform.position;
                }
                if (TurretType.isBxg(turretType))
                {
                    turretBxgGoldPos = pedestalComp.GetComponentInChildren<TurretBxgGoldPos>().transform.position;
                }
            }
            
            // 通知战斗建造炮台
            var param = new Scene2BattleParam()
            {
                type = Scene2BattleType.createTurret,
                turretId = id,
                turretType = turretType,
                firePosArr = posArr,
                bulletPosArr = bulletArr,
                pos = itemData.pos,
                cardId = createParam.cardId,
                turretBxgGoldPos = turretBxgGoldPos,
            };
            BattleManager.instance.scene2BattleAction?.Invoke(param);
        
            // 炮台数据
            itemData.turretType = turretType;
            itemData.unitSerialId = param.unit.unitSerialId;
            
            turretObjMap[param.unit.unitSerialId] = turretObj; 
                
            // 休闲动画
            pedestalComp.playIdleAni();
            
            BattleUIManager.instance.uguiUIPedestal.selectPedestalOver();
            
            createParam.overCb?.Invoke();
        });
    }

    /// <summary>
    /// 炮台变身
    /// </summary>
    /// <param name="unitSerialId"></param>
    /// <param name="cardId"></param>
    public void turretBs(int unitSerialId, int cardId)
    {
        var cardConfig = GCardConfig.getG(cardId);
        if (cardConfig.model == 0)
        {
            return;
        }
        
        if (turretObjMap.tryGetValue(unitSerialId, out var tmpTurretObj))
        {
            var turretConfig = GTurretConfig.getG(cardConfig.model);
            var modelConfig = GModelConfig.getG(turretConfig.model);
            
            var pedestalComp = tmpTurretObj.GetComponentInChildren<PedestalUI>();
            var pedestalId = pedestalComp.id;
            if (DYBattleData.shareData().pedestalMap.tryGetValue(pedestalId, out var itemData))
            {
                BattleUIManager.instance.loadVersionAsset(modelConfig.model, (b, s, arg3) =>
                {
                    if (!b || arg3 == null)
                    {
                        Ctrl.log("战斗资源加载失败", modelConfig.model);
                        return;
                    }
                    
                    var prefabObj = arg3 as GameObject;
                    var turretObj = Instantiate(prefabObj, transform);
                    turretObj.transform.position = itemData.turretPos;
                    turretObj.transform.localScale = new Vector3(turretConfig.scale, turretConfig.scale, turretConfig.scale);
                    
                    var pedestalComp = turretObj.GetComponentInChildren<PedestalUI>();
                    pedestalComp.id = itemData.id;
                    pedestalComp.turretType = itemData.turretType;
                    pedestalComp.isFlipX = itemData.isFlipX;

                    if (turretObjMap.contains(itemData.unitSerialId))
                    {
                        Destroy(turretObjMap[itemData.unitSerialId]);
                    }
                    
                    // 炮台数据
                    itemData.unitSerialId = unitSerialId;
                    turretObjMap[unitSerialId] = turretObj; 
                    
                    // 休闲动画
                    pedestalComp.playIdleAni();
                    
                    playTurretUpgradeEffect(true);
                });
            }
        }
    }

    /// <summary>
    /// 炮台变身2
    /// </summary>
    /// <param name="unitSerialId"></param>
    /// <param name="cardId"></param>
    public void turretBs2(int unitSerialId, int cardId)
    {
        var cardConfig = GCardConfig.getG(cardId);
        if (cardConfig.model == 0)
        {
            return;
        }

        if (turretObjMap.tryGetValue(unitSerialId, out var turretObj))
        {            
            var pedestalComp = turretObj.GetComponentInChildren<PedestalUI>();
            var pedestalId = pedestalComp.id;
            if (DYBattleData.shareData().pedestalMap.tryGetValue(pedestalId, out var itemData))
            {
                itemData.turretType = 0;
                createTurretObj(new CreateTurretParam()
                {
                    id = itemData.id,
                    turretType = cardConfig.model,
                    cardId = cardId,
                    overCb = () =>
                    {
                        playTurretUpgradeEffect(true);
                    }
                });
            }
         
            Destroy(turretObj);
            turretObjMap.remove(unitSerialId);
        }
    }

    /// <summary>
    /// 创建一个临时炮台
    /// </summary>
    /// <param name="pedestalId"></param>
    /// <param name="cardId"></param>
    public void createTmpTurretObj(int pedestalId, int cardId)
    {
        var cardConfig = GCardConfig.getG(cardId);
        if (cardConfig == null)
        {
            return;
        }
        
        if (DYBattleData.shareData().pedestalMap.tryGetValue(pedestalId, out var itemData))
        {
            var turretType = cardConfig.turret;
            if (DYBattleData.shareData().cardData.turretItemMap.tryGetValue(turretType, out var turretItemData) && turretItemData.bsCardId > 0)
            {
                turretType = turretItemData.bsCardId;
            }
            var turretConfig = GTurretConfig.getG(turretType);
            var modelConfig = GModelConfig.getG(turretConfig.model);
            BattleUIManager.instance.loadVersionAsset(modelConfig.model, (b, s, arg3) =>
            {
                if (!b || arg3 == null)
                {
                    Ctrl.log("战斗资源加载失败", modelConfig.model);
                    return;
                }
                    
                var prefabObj = arg3 as GameObject;
                var turretObj = Instantiate(prefabObj, transform);
                turretObj.transform.position = itemData.turretPos;
                turretObj.transform.localScale = new Vector3(turretConfig.scale, turretConfig.scale, turretConfig.scale);
                    
                var pedestalComp = turretObj.GetComponentInChildren<PedestalUI>();
                pedestalComp.isFlipX = itemData.isFlipX;
                pedestalComp.gameObject.GetComponent<SpriteRenderer>().sortingLayerName = ConstantUtils.sortLayerUISelectPedestal;
                pedestalComp.playIdleAni();

                tmpTurretObj = turretObj;
            });
        }
    }

    /// <summary>
    /// 移除临时炮台
    /// </summary>
    /// <param name="id"></param>
    public void removeTmpTurretObj(int pedestalId)
    {
        if (tmpTurretObj != null)
        {
            Destroy(tmpTurretObj);
        }

        tmpTurretObj = null;
    }
    
    /// <summary>
    /// 移除炮台
    /// </summary>
    /// <param name="id">基座Id</param>
    public void removeTurretObj(int id)
    {
        if (DYBattleData.shareData().pedestalMap.tryGetValue(id, out var pedestalItemData))
        {
            if (pedestalItemData.unitSerialId > 0)
            {
                BattleManager.instance.heroUnitManager.setDead(pedestalItemData.unitSerialId);    
            }
            pedestalItemData.turretType = 0;
            
            var obj = Object.Instantiate(BattleUIManager.instance.pedestalPrefab, transform);
            obj.transform.SetParent(transform);
            obj.transform.position = pedestalItemData.pos;
            var pedestalComp = obj.GetComponent<PedestalUI>();
            pedestalComp.id = id;
            pedestalComp.turretType = 0;
        }
    }

    /// <summary>
    /// 播放单位技能动画
    /// </summary>
    public void playUnitSkillAni(Battle2SceneParam param)
    {
        if (turretObjMap.tryGetValue(param.serialId, out var tmpObj))
        {
            var pedestalComp = tmpObj.GetComponentInChildren<PedestalUI>();
            if (param.skillType == EnumBattleSkillType.idle)
            {
                if (TurretType.isBxg(pedestalComp.turretType))
                {
                    pedestalComp.playBxgIdleAni();
                }
                else
                {
                    pedestalComp.playIdleAni();    
                }
            }
            else if (param.skillType == EnumBattleSkillType.bxgTu)
            {
                pedestalComp.playBxgTuAni();
            }
            else
            {
                pedestalComp.playUnitSkillAni();    
            }
        }
    }

    public void playUnitIdleRedAni(Battle2SceneParam param)
    {
        if (turretObjMap.tryGetValue(param.serialId, out var tmpObj))
        {
            var pedestalComp = tmpObj.GetComponentInChildren<PedestalUI>();
            pedestalComp.playBxgIdleRedAni();
        }
    }

    /// <summary>
    /// 获取炮台对象
    /// </summary>
    /// <param name="serialId"></param>
    /// <returns></returns>
    public GameObject getTurretObj(int serialId)
    {
        return turretObjMap.tryGetValue(serialId, out var turretObj) ? turretObj : null;
    }

    /// <summary>
    /// 播放炮台升级特效
    /// </summary>
    public void playTurretUpgradeEffect(bool isPlayBs = false)
    {
        var turretIdList = new SList<int>();
        var cardIdList = DYBattleData.shareData().cardData.selectCardIdList;
        foreach (var cardId in cardIdList)
        {
            var cardConfig = GCardConfig.getG(cardId);
            if (cardConfig.build == 0 && (isPlayBs || cardConfig.model == 0))
            {
                if (!turretIdList.contains(cardConfig.turret))
                {
                    turretIdList.add(cardConfig.turret);
                }
            }
        }

        var isPlaySound = false;
        var vfxConfig = GVfxTypeConfig.getG(EffectIdType.effectId1403002);
        BattleUIManager.instance.loadPrefab(vfxConfig.effect, prefabObj =>
        {
            DYBattleData.shareData().pedestalMap.forEachValue(itemData =>
            {
                if (itemData.unitSerialId == 0 || itemData.turretType == 0)
                {
                    return;
                }

                var unit = BattleManager.instance.heroUnitManager.getUnitBySerialId(itemData.unitSerialId);
                if (unit == null)
                {
                    return;
                }
                var turretType = unit.unitId;
                if (turretIdList.contains(turretType))
                {
                    if (turretObjMap.tryGetValue(itemData.unitSerialId, out var turretObj))
                    {
                        var effectObj = BattleObjectPool.instance.getFromPool(prefabObj);
                        effectObj.transform.position = turretObj.transform.position;
                        var effectUI = effectObj.GetComponent<EffectUI>();
                        if (effectUI == null)
                        {
                            effectUI = effectObj.AddComponent<EffectUI>();
                        }

                        effectUI.isAutoUse = true;
                        effectUI.effectId = vfxConfig.id;

                        if (!isPlaySound)
                        {
                            isPlaySound = true;
                            AudioUtils.playFguiCommonSound(AudioUtils.commonSound1500003);
                        }
                    }
                }
            });
        });
    }
    
    /// <summary>
    /// 销毁战斗
    /// </summary>
    public void destroyBattle()
    {
        if (turretObjMap != null)
        {
            foreach (var turretObj in turretObjMap)
            {
                Destroy(turretObj);
            }
            turretObjMap.clear();
        }

        if (tmpTurretObj != null)
        {
            Destroy(tmpTurretObj);
        }

        tmpTurretObj = null;
        pedestalArr = null;
    }
}
