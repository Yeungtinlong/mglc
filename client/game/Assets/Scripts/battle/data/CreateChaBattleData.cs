
using System;
using System.Collections.Generic;
#if NETCOREAPP
using System.Numerics;
#else
using UnityEngine;
#endif
using ShineEngine;

public struct AttributeKVData
{
    public int tag;
    public double value;

    public AttributeKVData(int tag,double value)
    {
        this.tag = tag;
        this.value = value;
    }
}

/// <summary>
/// 构建战斗单位数据包
/// </summary>
public partial class CreateChaBattleData : SerializationData
{
    /// <summary>
    /// 最初的位置索引，也是这个单位在同阵营的唯一id
    /// </summary>
    public int posStationIndex;
    /// <summary>
    /// 单位位置
    /// </summary>
    public Vector2 pos;
    
    public int petId;
    public int petQuality;
    public int petExp;
    
    public int petId1;
    public int petQuality1;
    public int petExp1;
        
    /// <summary>
    /// 当前角色Id
    /// </summary>
    public int unitCfgID;
    
    /// <summary>
    /// 幻化ID
    /// </summary>
    public int magicHeroId;


    /// <summary>
    /// 单位等级（hero有）
    /// </summary>
    public int unitLevel;

    /// <summary>
    /// NPCType
    /// </summary>
    public int npcType;

    /// <summary>
    /// 配置数据来源类型（hero，monster）
    /// </summary>
    public int configType;
    
    /// <summary>
    /// 当前角色属性包
    /// </summary>
    public List<AttributeKVData> attributePakcage = new List<AttributeKVData>();

    /// <summary>
    /// 技能id组
    /// </summary>
    public List<int> skillList;
    
    /// <summary>
    /// 天赋id组
    /// </summary>
    public List<int> talentList;

    /// <summary>
    /// 技能使用buff 字典
    /// </summary>
    public List<int> skillBuffList;

    /// <summary>
    /// buff Id list
    /// </summary>
    public List<int> buffList;
    
    /// <summary>
    /// 光环id
    /// </summary>
    public int haloId;
    /// <summary>
    /// 光环等级
    /// </summary>
    public int haloLevelConfigId;

    /// <summary>
    /// 翅膀id
    /// </summary>
    public int wingId;
    protected override void onDeserialize(BytesReadStream readStream)
    {
        unitCfgID = readStream.readInt();
        magicHeroId = readStream.readInt();
        unitLevel = readStream.readInt();
        npcType = readStream.readInt();
        configType = readStream.readInt();

        attributePakcage = new List<AttributeKVData>();
        int count = readStream.readInt();
        for (int i = 0; i < count; i++)
        {
            AttributeKVData attributeKvData = new AttributeKVData();
            attributeKvData.tag = readStream.readInt();
            attributeKvData.value = readStream.readDouble();
            attributePakcage.Add(attributeKvData);
        }

        int skillListCount0 = readStream.readInt();
        skillList = new List<Int32>(skillListCount0);
        for(int i0 = 0; i0 < skillListCount0; i0++ )
        {
            Int32 skillListListItem1 = readStream.readInt();
            skillList.Add(skillListListItem1);
        }
        int talentListCount0 = readStream.readInt();
        talentList = new List<Int32>(talentListCount0);
        for(int i0 = 0; i0 < talentListCount0; i0++ )
        {
            Int32 talentListListItem1 = readStream.readInt();
            talentList.Add(talentListListItem1);
        }
        int skillBuffListCount0 = readStream.readInt();
        skillBuffList = new List<Int32>(skillBuffListCount0);
        for(int i0 = 0; i0 < skillBuffListCount0; i0++ )
        {
            Int32 skillBuffListListItem1 = readStream.readInt();
            skillBuffList.Add(skillBuffListListItem1);
        }
        int buffListCount0 = readStream.readInt();
        buffList = new List<Int32>(buffListCount0);
        for(int i0 = 0; i0 < buffListCount0; i0++ )
        {
            Int32 buffListListItem1 = readStream.readInt();
            buffList.Add(buffListListItem1);
        }
    }

    protected override void onSerialize(BytesWriteStream writeStream)
    {
        writeStream.writeInt(unitCfgID);
        writeStream.writeInt(magicHeroId);
        writeStream.writeInt(unitLevel);
        writeStream.writeInt(npcType);
        writeStream.writeInt(configType);
        
        int count = attributePakcage.Count;
        writeStream.writeInt(count);
        
        foreach (var attributeKvData in attributePakcage)
        {
            writeStream.writeInt(attributeKvData.tag);
            writeStream.writeDouble(attributeKvData.value);
        }
        
        writeStream.writeInt(skillList.Count);
        foreach(var skillListInType0 in skillList)
        {
            writeStream.writeInt(skillListInType0);
        }
        writeStream.writeInt(talentList.Count);
        foreach(var talentListInType0 in talentList)
        {
            writeStream.writeInt(talentListInType0);
        }
        writeStream.writeInt(skillBuffList.Count);
        foreach(var skillBuffListInType0 in skillBuffList)
        {
            writeStream.writeInt(skillBuffListInType0);
        }
        writeStream.writeInt(buffList.Count);
        foreach(var buffListInType0 in buffList)
        {
            writeStream.writeInt(buffListInType0);
        }
    }
}
