using ShineEngine;
using UnityEngine;

public partial class BattleUIManager
{
    /// <summary>
    /// 创建子弹2301
    /// </summary>
    /// <param name="param"></param>
    public void handleCreateBullet2301(Battle2SceneParam param)
    {
        param.loadBulletOver = (obj) =>
        {
            var bulletComp = obj.GetComponent<Bullet>();
            var effectUI = obj.GetComponent<EffectUI>();
            BattleManager.instance.emiterItemManager.emitItemDict.TryGetValue(param.serialId, out var itemData);
            bulletComp.zhiZhuObj = obj.transform.Find("Empty/Line/zhihzu").gameObject;
            var zhiZhuObj = bulletComp.zhiZhuObj;
            if (zhiZhuObj != null)
            {
                zhiZhuObj.transform.position = itemData.itemPos;
                effectUI.setLinePos2(zhiZhuObj.gameObject);
                effectUI.setBulletStartPos(itemData.itemPos);
                effectUI.lineManager.setPos0();
                effectUI.lineManager.setPos1();
            }
        };
        loadBullet(param);
    }
}