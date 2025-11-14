using System.Collections.Generic;
using ShineEngine;

public partial class BattleEmiterItemManager
{
    // 发射数据
    public Dictionary<int, EmitItemData> emitItemDict = new ();

    /// <summary>
    /// 添加发射物数据
    /// </summary>
    public void addEmitItemData(EmitItemData itemData)
    {
        if (itemData.targetUnit != null)
        {
            itemData.targetPos = itemData.targetUnit.posVec;
        }

        if (itemData.trackTargetUnit == null)
        {
            itemData.trackTargetUnit = itemData.targetUnit;
        }
        
        var bulletConfig = GBattleBulletConfig.getG(itemData.bulletId);
        itemData.bulletTime = bulletConfig.bullettime;
        itemData.maxLifeTime = ConstantUtils.bulletMaxTime;
        itemData.curLifeTime = 0;
        emitItemDict.Add(itemData.itemSerialId, itemData);
    }

    /// <summary>
    /// 移除发射物数据
    /// </summary>
    public void removeEmitItemData(EmitItemData itemData)
    {
        if (emitItemDict.ContainsKey(itemData.itemSerialId))
        {
            emitItemDict.Remove(itemData.itemSerialId);    
        }
    }

    /// <summary>
    /// 获取发射物数据
    /// </summary>
    /// <param name="serialId"></param>
    /// <returns></returns>
    public EmitItemData getEmitItemData(int serialId)
    {
        if (emitItemDict.TryGetValue(serialId, out var itemData))
        {
            return itemData;
        }

        return null;
    }
    
    /// <summary>
    /// 帧更新子弹位置
    /// </summary>
    /// <param name="delay"></param>
    public void updateEmitPos(float delay)
    {
        foreach (var kv in emitItemDict)
        {
            var itemData = kv.Value;
            
            itemData.bulletTime -= delay;
            if (itemData.bulletTime > 0)
            {
                continue;
            }

            itemData.onUpdate(delay);
        }
        
        // 是否有可销毁的子弹
        var removeList = new SList<EmitItemData>();
        foreach (var kv in emitItemDict)
        {
            var itemData = kv.Value;
            if (itemData.canDestroy)
            {
                itemData.destory();
                removeList.Add(itemData);
            }
        }
        foreach (var tmpData in removeList)
        {
            removeEmitItemData(tmpData);
        }
    }
    
    /// <summary>
    /// 每帧更新
    /// </summary>
    /// <param name="delay"></param>
    public void onUpdate(float delay)
    {
        updateEmitPos(delay);
    }
    
    /// <summary>
    /// 发射物销毁
    /// </summary>
    public void emitDestroy()
    {
        emitItemDict.Clear();
    }
}