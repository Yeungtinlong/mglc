
using System.Collections.Generic;
using MemoryPack;
using ShineEngine;

/// <summary>
/// 格子数据
/// </summary>
[MemoryPackable,UnityEngine.Scripting.Preserve]
public partial class HeroData : BaseSaveData
{
    /// <summary>
    /// 英雄id
    /// </summary>
    public int configId;

    /// <summary>
    /// 等级
    /// </summary>
    public int level = 1;

    /// <summary>
    /// 经验
    /// </summary>
    public int exp;

    /// <summary>
    /// 装备
    /// </summary>
    public Dictionary<int, string> equipDict = new();
    
    /// <summary>
    /// 属性
    /// </summary>
    public Dictionary<int, float> attrDict = new();
     
    /// <summary>
    /// 红点状态
    /// </summary>
    public int redPointState;


    /// <summary>
    /// 共鸣等级
    /// </summary>
    public int unionLevel;
    
    
    /// <summary>
    /// 升星等级
    /// </summary>
    public int starLevel;


    /// <summary>
    /// 克隆对象
    /// </summary>
    /// <returns></returns>
    public HeroData clone()
    {
        var heroData = new HeroData
        {
            configId = configId,
            level = level,
            exp = exp,
            equipDict = new Dictionary<int, string>(),
            attrDict = new Dictionary<int, float>(),
            unionLevel = unionLevel,
            starLevel = starLevel
        };

        foreach (var keyValuePair in equipDict)
        {
            heroData.equipDict.Add(keyValuePair.Key, keyValuePair.Value);
        }
        
        foreach (var keyValuePair in attrDict)
        {
            heroData.attrDict.Add(keyValuePair.Key, keyValuePair.Value);
        }
        return heroData;
    }

    /// <summary>
    /// 穿戴装备
    /// </summary>
    /// <param name="index"></param>
    /// <param name="uniqueId"></param>
    public void putOnEquip(int index, string uniqueId)
    {
        equipDict[index] = uniqueId;
    }
    
    /// <summary>
    /// 取下装备
    /// </summary>
    /// <param name="index"></param>
    public void takeOffEquip(int index)
    {
        equipDict.Remove(index);
    }

    /// <summary>
    /// 更新属性
    /// </summary>
    /// <param name="attrId"></param>
    /// <param name="attrVal"></param>
    public void updateAttr(int attrId, float attrVal)
    {
        attrDict.TryGetValue(attrId, out var tmpAttrVal);
        tmpAttrVal += attrVal;
        attrDict[attrId] = tmpAttrVal;
    }

    /// <summary>
    /// 是否显示红点
    /// </summary>
    /// <returns></returns>
    public bool isShowRedPoint()
    {
        return redPointState == 0;
    }

    /// <summary>
    /// 是否是主角
    /// </summary>
    /// <returns></returns>
    public bool isMainHero()
    {
        return configId == ConstantUtils.defauleMainHeroId;
    }

    /// <summary>
    /// 更新红点状态
    /// </summary>
    public void updateRedPointState()
    {
        redPointState = 1;
    }

    /// <summary>
    /// 获取未穿戴装备的索引
    /// </summary>
    /// <returns></returns>
    public int getEmptyEquipIndex(int type)
    {
        var equipIndex = 0;
        for (var i = 1; i <= 6; i++)
        {
            var tmpType = i <= 3 ? 1 : 2;
            if (tmpType == type && !equipDict.ContainsKey(i))
            {
                equipIndex = i;
                break;
            }
        }
        return equipIndex;
    }

    /// <summary>
    /// 是否全部穿戴装备
    /// </summary>
    /// <returns></returns>
    public bool isPutOnAllEquip()
    {
        return equipDict.Count == 6;
    }
    
    /// <summary>
    /// 是否没有穿戴装备
    /// </summary>
    /// <returns></returns>
    public bool isNotPutOnEquip()
    {
        return equipDict.Count == 0;
    }
}