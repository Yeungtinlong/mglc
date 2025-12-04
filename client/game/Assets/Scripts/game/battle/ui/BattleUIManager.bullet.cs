using ShineEngine;
using UnityEngine;

public partial class BattleUIManager
{
    /// <summary>
    /// 子弹发射特效
    /// </summary>
    /// <param name="param"></param>
    public void handleFireBulletEffect(Battle2SceneParam param)
    {
        var bulletConfig = GBattleBulletConfig.getG(param.bulletId);
        var vfxConfig = GVfxTypeConfig.getG(bulletConfig.effectid);
        
        loadPrefab(vfxConfig.effect, prefabObj =>
        {
            GameObject obj = BattleObjectPool.instance.getFromPool(prefabObj);
            obj.transform.position = param.pos;
            obj.transform.localScale = new Vector3(vfxConfig.scale, vfxConfig.scale, vfxConfig.scale);
            var effectUI = obj.GetComponent<EffectUI>();
            if (effectUI == null)
            {
                effectUI = obj.AddComponent<EffectUI>();
            }
            effectUI.effectId = vfxConfig.id;
            effectUI.isAutoUse = true;
            effectUI.effectSerialId = param.bulletEffectSerialId;
            effectUI.init();
            
            if (AdventureSystemUtils.noAutoUseEffectIdList.contains(bulletConfig.effectid))
            {
                effectUI.isAutoUse = false;
            }
            
            effectObjDict[param.bulletEffectSerialId] = obj;
            
            // 施法音效
            if (!string.IsNullOrEmpty(vfxConfig.sound))
            {
                MainC.audio.playSound(vfxConfig.sound);
            }
        });
    }
    
    /// <summary>
    /// 子弹命中特效
    /// </summary>
    /// <param name="param"></param>
    public void handleBulletHitEffect(Battle2SceneParam param)
    {
        var bulletConfig = GBattleBulletConfig.getG(param.bulletId);
        var vfxConfig = GVfxTypeConfig.getG(bulletConfig.effectid2);

        // 暂时去掉
        // if (!string.IsNullOrEmpty(vfxConfig.effect1) && false)
        // {
        //     // playBulletHitEffect1(param, vfxConfig);
        //     return;
        // }
        
        loadPrefab(vfxConfig.effect, prefabObj =>
        {
            GameObject obj = BattleObjectPool.instance.getFromPool(prefabObj);

            var pos = param.pos;
            if (param.serialId > 0 && instance.objDict.TryGetValue(param.serialId, out var monsterObj))
            {
                pos = monsterObj.transform.position;
            }
            obj.transform.position = pos;
            obj.transform.localScale = new Vector3(vfxConfig.scale, vfxConfig.scale, vfxConfig.scale);
            var effectUI = obj.GetComponent<EffectUI>();
            if (effectUI == null)
            {
                effectUI = obj.AddComponent<EffectUI>();
            }
            effectUI.effectId = vfxConfig.id;
            effectUI.isAutoUse = true;
            if (param.bulletEffectSerialId > 0)
            {
                effectUI.effectSerialId = param.bulletEffectSerialId;
            }
            if (param.bulletHitEffectSerialId > 0)
            {
                effectUI.effectSerialId = param.bulletHitEffectSerialId;
            }
            effectUI.init();
            
            // 施法特效
            if (param.bulletEffectSerialId > 0)
            {
                effectObjDict[param.bulletEffectSerialId] = obj;
            }

            // 命中特效
            if (param.bulletHitEffectSerialId > 0)
            {
                effectObjDict[param.bulletHitEffectSerialId] = obj;
            }
            
            // 施法音效
            if (!string.IsNullOrEmpty(vfxConfig.sound))
            {
                MainC.audio.playSound(vfxConfig.sound);
            }
        });
    }

    /// <summary>
    /// 序列帧命中特效
    /// </summary>
    /// <param name="vfxConfig"></param>
    public void playBulletHitEffect1(Battle2SceneParam param, GVfxTypeConfig vfxConfig)
    {
        loadPrefab(vfxConfig.effect, prefabObj =>
        {
            GameObject obj = BattleObjectPool.instance.getFromPool(prefabObj);

            var pos = param.pos;
            if (param.serialId > 0 && instance.objDict.TryGetValue(param.serialId, out var monsterObj))
            {
                pos = monsterObj.transform.position;
            }
            obj.transform.position = pos;
            obj.transform.localScale = new Vector3(vfxConfig.scale, vfxConfig.scale, vfxConfig.scale);

            var beAtkEffect = obj.GetComponent<EffectAniUI>();
            if (beAtkEffect == null)
            {
                beAtkEffect = obj.AddComponent<EffectAniUI>();
            }
            beAtkEffect.playAniName();
            
            // 命中音效
            if (!string.IsNullOrEmpty(vfxConfig.sound))
            {
                MainC.audio.playSound(vfxConfig.sound);
            }
        });
    }
    
    /// <summary>
    /// 创建子弹
    /// </summary>
    /// <param name="param"></param>
    public void handleCreateBullet(Battle2SceneParam param)
    {
        if (param.bulletId == 2001)
        {
            handleCreateBullet2001(param);
            return;
        }
        if (param.bulletId == 2301 || param.bulletId == 2302 || param.bulletId == 2303 || param.bulletId == 2304)
        {
            handleCreateBullet2301(param);
            return;
        }

        // 笔仙(思密达修士)
        if (param.bulletId == BulletIdType.bullet2401 || param.bulletId == BulletIdType.bullet2402)
        {
            handleCreateBullet2401(param);
            return;
        }
        
        if (param.bulletId == BulletIdType.bullet2403)
        {
            param.angle = 0;
        }
        
        var bulletConfig = GBattleBulletConfig.getG(param.bulletId);
        var vfxConfig = GVfxTypeConfig.getG(bulletConfig.effectid1);
        
        loadPrefab(vfxConfig.effect, prefabObj =>
        {
            if (BattleManager.instance.emiterItemManager.emitItemDict.TryGetValue(param.serialId, out var itemData))
            {
                GameObject obj = BattleObjectPool.instance.getFromPool(prefabObj);
                obj.transform.position = itemData.itemPos;
                obj.transform.localScale = new Vector3(vfxConfig.scale, vfxConfig.scale, vfxConfig.scale);
                obj.transform.localEulerAngles = new Vector3(0, 0, param.angle);
                
                var effectUI = obj.GetComponent<EffectUI>();
                if (effectUI == null)
                {
                    effectUI = obj.AddComponent<EffectUI>();
                }
                effectUI.bulletId = param.bulletId;
                effectUI.effectId = vfxConfig.id;
                effectUI.init();
                effectUI.isAutoUse = false;
                
                var bulletComp = obj.GetComponent<Bullet>();
                if (bulletComp == null)
                {
                    bulletComp = obj.AddComponent<Bullet>();
                }
                bulletComp.serialId = param.serialId;
                bulletComp.bulletId = param.bulletId;
                bulletComp.effectUI = effectUI;
            
                instance.objDict.Add(param.serialId, obj);
            
                // 设置子弹形状
                var shapeComp = obj.GetComponent<ShapeUI>();
                if (shapeComp == null)
                {
                    shapeComp = obj.AddComponent<ShapeUI>();
                    shapeComp.shapeType = ColliderShapeType.CIRCLE;
                    shapeComp.radius = 0.5F;
                }

                if (shapeComp.isCircle())
                {
                    shapeComp.radius *= vfxConfig.scale;
                }
                else if (shapeComp.isRect())
                {
                    shapeComp.width *= vfxConfig.scale;
                    shapeComp.height *= vfxConfig.scale;
                }
                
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
                
                if (param.bulletEffectSerialId > 0 &&
                    instance.effectObjDict.TryGetValue(param.bulletEffectSerialId, out var effectObj))
                {
                    var bulletEffectUI = effectObj.GetComponent<EffectUI>();
                    if (bulletEffectUI != null)
                    {                        
                        bulletEffectUI.setLineStartPos(itemData.itemPos);
                        bulletEffectUI.setLinePos2(obj);
                    }
                }
            }
        });
    }
    
    /// <summary>
    /// 加载子弹
    /// </summary>
    /// <param name="param"></param>
    public void loadBullet(Battle2SceneParam param)
    {
        var bulletConfig = GBattleBulletConfig.getG(param.bulletId);
        var vfxConfig = GVfxTypeConfig.getG(bulletConfig.effectid1);
        
        loadPrefab(vfxConfig.effect, prefabObj =>
        {
            if (BattleManager.instance.emiterItemManager.emitItemDict.TryGetValue(param.serialId, out var itemData))
            {
                GameObject obj = BattleObjectPool.instance.getFromPool(prefabObj);
                obj.transform.localScale = new Vector3(vfxConfig.scale, vfxConfig.scale, vfxConfig.scale);
                
                var effectUI = obj.GetComponent<EffectUI>();
                if (effectUI == null)
                {
                    effectUI = obj.AddComponent<EffectUI>();
                }
                effectUI.bulletId = param.bulletId;
                effectUI.effectId = vfxConfig.id;
                effectUI.isAutoUse = false;
                effectUI.init();
                
                var bulletComp = obj.GetComponent<Bullet>();
                if (bulletComp == null)
                {
                    bulletComp = obj.AddComponent<Bullet>();
                }
                bulletComp.serialId = param.serialId;
                bulletComp.bulletId = param.bulletId;
                bulletComp.effectUI = effectUI;
                
                instance.objDict.Add(param.serialId, obj);
            
                // 设置子弹形状
                var shapeComp = obj.GetComponent<ShapeUI>();
                if (shapeComp == null)
                {
                    shapeComp = obj.AddComponent<ShapeUI>();
                    shapeComp.shapeType = ColliderShapeType.CIRCLE;
                    shapeComp.radius = 0.5F;
                }

                if (shapeComp.isCircle())
                {
                    shapeComp.radius *= vfxConfig.scale;
                }
                else if (shapeComp.isRect())
                {
                    shapeComp.width *= vfxConfig.scale;
                    shapeComp.height *= vfxConfig.scale;
                }
                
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
                
                param.loadBulletOver?.Invoke(obj);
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
    /// 销毁施法特效
    /// </summary>
    /// <param name="param"></param>
    public void handleDestroyBulletEffect(Battle2SceneParam param)
    {
        // 施法特效
        if (param.bulletEffectSerialId > 0)
        {
            if (effectObjDict.TryGetValue(param.bulletEffectSerialId, out var tmpObj))
            {
                BattleObjectPool.instance.backToPool(tmpObj);
            }    
        }

        // 命中特效
        if (param.bulletHitEffectSerialId > 0)
        {
            if (effectObjDict.TryGetValue(param.bulletHitEffectSerialId, out var tmpObj))
            {
                BattleObjectPool.instance.backToPool(tmpObj);
            }
        }
    }

    /// <summary>
    /// 隐藏子弹
    /// </summary>
    /// <param name="param"></param>
    public void handleHideBullet(Battle2SceneParam param)
    {
        if (param.bulletId == BulletIdType.bullet2401 || param.bulletId == BulletIdType.bullet2402)
        {
            handleHideBullet2401(param);
            return;
        }
    }
}