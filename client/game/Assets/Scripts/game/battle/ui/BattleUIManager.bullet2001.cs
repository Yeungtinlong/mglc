using ShineEngine;
using UnityEngine;

public partial class BattleUIManager
{
    /// <summary>
    /// 创建子弹2001
    /// </summary>
    /// <param name="param"></param>
    public void handleCreateBullet2001(Battle2SceneParam param)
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
                
                bulletComp.shejianLeftObj = obj.transform.Find("Empty/shejian").gameObject;
                var growObj = obj.transform.Find("Empty/glow").gameObject;
                var shejianObj = bulletComp.shejianLeftObj;
                if (shejianObj != null)
                {
                    shejianObj.transform.position = itemData.itemPos;
                    effectUI.setLinePos2(shejianObj.gameObject);
                    effectUI.setBulletStartPos(itemData.itemPos);
                    effectUI.lineManager.setPos0();
                    effectUI.lineManager.setPos1();
                }

                if (growObj != null)
                {
                    growObj.transform.position = itemData.itemPos;
                }
            }
        });
    }
}