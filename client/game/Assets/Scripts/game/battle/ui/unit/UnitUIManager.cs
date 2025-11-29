using ShineEngine;
using UnityEngine;

public class UnitUIManager : MonoBehaviour
{
    // 位置1
    [Tooltip("位置1")]
    public GameObject heroPos1;
    
    // 位置2
    [Tooltip("位置2")]
    public GameObject heroPos2;
    
    // 位置3
    [Tooltip("位置3")]
    public GameObject heroPos3;

    public SList<TmpHeroItemData> heroList = new SList<TmpHeroItemData>();
    
    private void Awake()
    {
        BattleUIManager.instance.unitUIManager = this;
    }

    /// <summary>
    /// 创建英雄
    /// </summary>
    /// <param name="id"></param>
    public void createHeroObj(int heroId)
    {
        var heroConfig = GHeroConfig.getG(heroId);
        var modelConfig = GModelConfig.getG(heroConfig.model);

        var heroItemData = UserSystemUtils.getHeroItemData(heroId);
        var heroPos = heroItemData.pos;

        GameObject parentObj = null;
        if (heroPos == 1)
        {
            parentObj = heroPos1;
        }
        else if (heroPos == 2)
        {
            parentObj = heroPos2;
        }
        else if (heroPos == 3)
        {
            parentObj = heroPos3;
        }

        if (parentObj == null)
        {
            return;
        }
        
        BattleUIManager.instance.loadVersionAsset(modelConfig.model, (b, s, arg3) =>
        {
            if (!b || arg3 == null)
            {
                Ctrl.log("战斗资源加载失败", modelConfig.model);
                return;
            }

            var heroPrefab = arg3 as GameObject;
            var heroObj = Instantiate(heroPrefab, parentObj.transform);
            heroObj.transform.position = parentObj.transform.position;
            heroObj.transform.localScale = new Vector3(heroConfig.scale, heroConfig.scale, heroConfig.scale);
            
            // 发射点
            var unitUI = heroObj.GetComponentInChildren<UnitUI>();
            var firePosArr = new Vector2[3];
            firePosArr[0] = unitUI.pgFirePos.transform.position;
            firePosArr[1] = unitUI.bdFirePos.transform.position;
            firePosArr[2] = unitUI.dzFirePos.transform.position;
            
            var bulletPosArr = new Vector2[3];
            bulletPosArr[0] = unitUI.pgBulletPos.transform.position;
            bulletPosArr[1] = unitUI.bdBulletPos.transform.position;
            bulletPosArr[2] = unitUI.dzBulletPos.transform.position;
            
            // 通知战斗创建英雄
            var param = new Scene2BattleParam()
            {
                type = Scene2BattleType.createHero,
                heroId = heroId,
                pos = heroObj.transform.position,
                firePosArr = firePosArr,
                bulletPosArr = bulletPosArr,
            };
            BattleManager.instance.scene2BattleAction?.Invoke(param);
            
            BattleUIManager.instance.objDict.Add(param.unit.unitSerialId, heroObj);
            
            heroList.add(new TmpHeroItemData
            {
                heroId = heroId,
                unitSerialId = param.unit.unitSerialId
            });
        });
    }

    /// <summary>
    /// 设置主界面英雄缩放比例
    /// </summary>
    public void setMainHeroScaleRate()
    {
        setHeroScale(ConstantUtils.mainHeroScaleRate);
    }

    /// <summary>
    /// 设置战斗界面英雄缩放比例
    /// </summary>
    public void setBattleHeroScaleRate()
    {
        setHeroScale(1);
    }
    
    /// <summary>
    /// 设置英雄缩放
    /// </summary>
    /// <param name="scaleRate"></param>
    public void setHeroScale(float scaleRate)
    {
        foreach (var tmpData in heroList)
        {
            var heroConfig = GHeroConfig.getG(tmpData.heroId);
            if (BattleUIManager.instance.objDict.TryGetValue(tmpData.unitSerialId, out var heroObj))
            {
                var scale = heroConfig.scale * scaleRate;
                heroObj.transform.localScale = new Vector3(scale, scale, scale);
            }
        }
    }
    public void destoryBattle()
    {
        heroList.clear();
    }
}

/// <summary>
/// 英雄临时数据
/// </summary>
public class TmpHeroItemData
{
    public int heroId;
    public int unitSerialId;
}