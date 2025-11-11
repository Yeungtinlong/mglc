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
        });
    }
}