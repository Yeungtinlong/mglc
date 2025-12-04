using ShineEngine;
using UnityEngine;
using UnityEngine.Serialization;

public partial class BattleUIManager
{
    // 笔仙(思密达修士) 子弹
    [HideInInspector]
    public int bxBulletId;

    // 旋转速度
    [HideInInspector]
    public float bxBulletRotateSpeed;
    
    public SMap<int, BxBulletParam> bxBulletMap = new SMap<int, BxBulletParam>();

    [HideInInspector]
    public float bxBulletShowTime = 0.1F;

    // 发射器配置子弹数
    public int emiterBulletNum;
    
    /// <summary>
    /// 创建子弹2401
    /// </summary>
    /// <param name="param"></param>
    public void handleCreateBullet2401(Battle2SceneParam param)
    {
        BattlePedestalItemData itemData = null;
        DYBattleData.shareData().pedestalMap.forEachValue(tmpItemData =>
        {
            if (tmpItemData.unitSerialId == param.serialId)
            {
                itemData = tmpItemData;
            }
        });
        if (itemData == null)
        {
            Ctrl.log("创建笔仙(思密达修士)普通子弹失败, 未找到防御塔数据");
            return;
        }

        if (param.rotateBulletParamList.Count == 0)
        {
            Ctrl.log("创建笔仙(思密达修士)普通子弹失败, 子弹参数为空");
            return;
        }

        var bulletId = param.bulletId;
        if (bulletId != bxBulletId)
        {
            if (bxBulletMap.tryGetValue(itemData.id, out var bulletParam))
            {
                for (int i = bulletParam.bulletObj.transform.childCount - 1; i >= 0; i--)
                {
                    DestroyImmediate(bulletParam.bulletObj.transform.GetChild(i).gameObject);
                }
            }
        }

        var emiterConfig = GBattleEmiterConfig.getG(EmiterIdType.emiter2401);
        emiterBulletNum = emiterConfig.num;
        bxBulletId = bulletId;
        bxBulletRotateSpeed = 360 / emiterConfig.rotational;
        if (!bxBulletMap.tryGetValue(itemData.id, out var turretBulletParam))
        {
            var turretBulletObj = new GameObject("TurretBx" + itemData.id);
            turretBulletParam = new BxBulletParam()
            {
                bulletObj = turretBulletObj,
                isActive = false,
                centerPos = Vector3.zero,
            };
            bxBulletMap[itemData.id] = turretBulletParam;
        }

        // 子弹数发生变化
        if (turretBulletParam.bulletObj.transform.childCount > 0 && 
            turretBulletParam.bulletObj.transform.childCount != param.rotateBulletParamList.Count)
        {
            for (int i = turretBulletParam.bulletObj.transform.childCount - 1; i >= 0; i--)
            {
                DestroyImmediate(turretBulletParam.bulletObj.transform.GetChild(i).gameObject);
            }
        }
        
        turretBulletParam.isActive = true;
        turretBulletParam.showIndex = 0;
        turretBulletParam.showTimeList.clear();
        turretBulletParam.state = 1;
        turretBulletParam.hideTime = 0;
        
        // 设置每个子弹的显示时间
        var tmpBulletShowTime = bxBulletShowTime;
        if (param.rotateBulletParamList.Count > emiterConfig.num)
        {
            tmpBulletShowTime /= 2;
        }
        if (turretBulletParam.bulletObj.transform.childCount > 0)
        {
            var initTime = Time.time;
            foreach (Transform child in turretBulletParam.bulletObj.transform)
            {
                turretBulletParam.showTimeList.add(initTime);
                initTime += tmpBulletShowTime;
            }
            return;
        }
        
        var bulletConfig = GBattleBulletConfig.getG(param.bulletId);
        var vfxConfig = GVfxTypeConfig.getG(bulletConfig.effectid1);
        loadPrefab(vfxConfig.effect, prefabObj =>
        {
            turretBulletParam.bulletObj.transform.position = Vector3.zero;
            turretBulletParam.bulletObj.transform.eulerAngles = Vector3.zero;
            
            var initTime = Time.time;
            foreach (var bulletParam in param.rotateBulletParamList)
            {
                var bulletObj = Instantiate(prefabObj, turretBulletParam.bulletObj.transform);
                bulletObj.transform.position = bulletParam.pos;
                bulletObj.transform.localEulerAngles = new Vector3(0, 0, bulletParam.angle);
                bulletObj.transform.localScale = new Vector3(vfxConfig.scale, vfxConfig.scale, vfxConfig.scale);

                var effectUI = bulletObj.GetComponent<EffectUI>();
                if (effectUI == null)
                {
                    effectUI = bulletObj.AddComponent<EffectUI>();
                }
                effectUI.bulletId = param.bulletId;
                effectUI.effectId = vfxConfig.id;
                effectUI.isAutoUse = false;
                effectUI.init();
                
                bulletObj.SetActive(false);
                
                turretBulletParam.showTimeList.add(initTime);
                initTime += tmpBulletShowTime;
            }

            turretBulletParam.centerPos = getCenterPoint(turretBulletParam.bulletObj);
        });
    }

    /// <summary>
    /// 帧更新
    /// </summary>
    /// <param name="delay"></param>
    public void bullet2401Update(float delay)
    {
        if (!BattleManager.instance.isBattle())
        {
            return;
        }
        
        bxBulletMap.forEachValue(param =>
        {
            if (!param.isActive)
            {
                return;
            }

            handleBullet2401Hide(param, delay);
            
            handleBullet2401ShowOrHide(param, delay, param.state == 1);
            
            param.bulletObj.transform.RotateAround(param.centerPos, Vector3.forward, bxBulletRotateSpeed * delay);
        });
    }

    /// <summary>
    /// 子弹隐藏
    /// </summary>
    /// <param name="param"></param>
    /// <param name="delay"></param>
    public void handleBullet2401Hide(BxBulletParam param, float delay)
    {
        if (param.hideTime > 0)
        {
            param.hideTime -= delay;
            if (param.hideTime <= 0)
            {
                var initTime = 0F;
                param.showIndex = 0;
                param.showTimeList.clear();
                var tmpBulletShowTime = bxBulletShowTime;
                if (param.bulletObj.transform.childCount > emiterBulletNum)
                {
                    tmpBulletShowTime /= 2;
                }
                foreach (Transform child in param.bulletObj.transform)
                {
                    initTime += tmpBulletShowTime;
                    param.showTimeList.add(initTime);
                }
                param.state = 0;
            }
        }
    }
    
    /// <summary>
    /// 子弹显示/隐藏
    /// </summary>
    /// <param name="param"></param>
    /// <param name="delay"></param>
    public void handleBullet2401ShowOrHide(BxBulletParam param, float delay, bool isShow)
    {
        if (param.showIndex >= param.showTimeList.Count)
        {
            return;
        }

        if (param.showIndex >= param.bulletObj.transform.childCount)
        {
            return;
        }
        
        if (param.showTimeList[param.showIndex] <= Time.time)
        {
            param.bulletObj.transform.GetChild(param.showIndex).gameObject.SetActive(isShow);
            param.showIndex++;
        }
    }
    
    /// <summary>
    /// 获取子弹中心点
    /// </summary>
    /// <param name="parentObj"></param>
    /// <returns></returns>
    private Vector3 getCenterPoint(GameObject parentObj)
    {
        Vector3 totalPosition = Vector3.zero;
        int childCount = parentObj.transform.childCount;
    
        if (childCount == 0) return parentObj.transform.position;
    
        for (int i = 0; i < childCount; i++)
        {
            totalPosition += parentObj.transform.GetChild(i).position;
        }
    
        return totalPosition / childCount;
    }

    /// <summary>
    /// 隐藏子弹
    /// </summary>
    /// <param name="param"></param>
    public void handleHideBullet2401(Battle2SceneParam param)
    {
        BattlePedestalItemData itemData = null;
        DYBattleData.shareData().pedestalMap.forEachValue(tmpItemData =>
        {
            if (tmpItemData.unitSerialId == param.serialId)
            {
                itemData = tmpItemData;
            }
        });
        if (itemData == null)
        {
            Ctrl.log("隐藏笔仙(思密达修士)普通子弹失败, 未找到防御塔数据");
            return;
        }

        if (!bxBulletMap.tryGetValue(itemData.id, out var turretBulletParam))
        {
            Ctrl.log("隐藏笔仙(思密达修士)普通子弹失败, 未找到防御塔子弹数据");
            return;
        }
        
        turretBulletParam.hideTime = ConstantUtils.bxBulletHideTime;
    }
    
    /// <summary>
    /// 销毁子弹对象
    /// </summary>
    public void destory2401Bullet()
    {
        bxBulletMap.forEachValue(param =>
        {
            Destroy(param.bulletObj);
        });
        bxBulletMap.clear();
        bxBulletId = 0;
    }
}

public class BxBulletParam
{
    public GameObject bulletObj;

    public bool isActive;

    public Vector3 centerPos;

    // 隐藏时间(到了这个时间就隐藏)
    public float hideTime;

    public SList<float> showTimeList = new ();
    public int showIndex;

    // 状态 1显示 0隐藏
    public int state = 0; 
}