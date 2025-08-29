using System;
using System.Collections.Generic;
using ShineEngine;

public class BattleDamageStatsData : ISerializationData
{
    // 英雄Id
    public int heroId;
    
    public int battleTime;//战斗时间(毫秒)
    // 伤害
    public double damageVal { get; set; } // 普攻
    
    public double petDamageVal { get; set; } // 宠物普攻
    public double otherDamageVal { get; set; }


    // 承伤
    public double beDamageVal { get; set; }
    public double bePetDamageVal { get; set; } // 宠物普攻
    public double beOtherDamageVal { get; set; }

    // 治疗
    public double otherHealVal { get; set; }

    public Dictionary<int, Dictionary<int, double>> damageMap = new (); // 天赋/技能

    public void clear()
    {
        damageVal = 0;
        petDamageVal = 0;
        otherDamageVal = 0;
        beDamageVal = 0;
        beOtherDamageVal = 0;
        otherHealVal = 0;
        damageMap.Clear();
    }

    public void serialize(BytesWriteStream writeStream)
    {
        writeStream.writeInt(heroId);
        writeStream.writeInt(battleTime);
        writeStream.writeDouble(damageVal);
        writeStream.writeDouble(petDamageVal);
        writeStream.writeDouble(otherDamageVal);
        writeStream.writeDouble(beDamageVal);
        writeStream.writeDouble(bePetDamageVal);
        writeStream.writeDouble(beOtherDamageVal);
        writeStream.writeDouble(otherHealVal);
        if (damageMap == null)
        {
            writeStream.writeInt(0);
        }
        else
        {
            writeStream.writeInt(damageMap.Count);
            foreach (var damageMapValues in damageMap)
            {
                writeStream.writeInt(damageMapValues.Key);
                writeStream.writeInt(damageMapValues.Value.Count);
                foreach (var damageValue in damageMapValues.Value)
                {
                    writeStream.writeInt(damageValue.Key);
                    writeStream.writeDouble(damageValue.Value);
                }
            }
        }
    }

    public void deserialize(BytesReadStream readStream)
    {
        heroId = readStream.readInt();
        battleTime = readStream.readInt();
        damageVal = readStream.readDouble();
        petDamageVal = readStream.readDouble();
        otherDamageVal = readStream.readDouble();
        beDamageVal = readStream.readDouble();
        bePetDamageVal = readStream.readDouble();
        beOtherDamageVal = readStream.readDouble();
        otherHealVal = readStream.readDouble();

        int damageMapCount = readStream.readInt();
        damageMap = new(damageMapCount);
        for (int i = 0; i < damageMapCount; i++)
        {
            int damageMapValueKey = readStream.readInt();
            int damageMapValueValueCount = readStream.readInt();
            damageMap.Add(damageMapValueKey,new Dictionary<int, double>(damageMapValueValueCount));
            for (int j = 0; j < damageMapValueValueCount; j++)
            {
                damageMap[damageMapValueKey].Add(readStream.readInt(),readStream.readDouble());
            }
        }
    }
    
    
    /// <summary>
    /// 生成压缩json数据
    /// </summary>
    /// <returns></returns>
    public string toJson()
    {
        BytesWriteStream bws = new BytesWriteStream();
        serialize(bws);
        byte[] byteData = bws.getByteArray();
        byteData = BytesUtils.compressByteArr(byteData, 0, byteData.Length);
        string encodeStr = Convert.ToBase64String(byteData);
        return encodeStr;
    }

    /// <summary>
    /// 从json恢复数据
    /// </summary>
    /// <param name="jsonStr"></param>
    public void fromJson(string jsonStr)
    {
        byte[] data = Convert.FromBase64String(jsonStr);
        data = BytesUtils.uncompressByteArr(data, 0, data.Length);

        BytesReadStream brs = new BytesReadStream(data);
        deserialize(brs);
    }
    
}

public class EnumBattleDamageStatsType
{
    //伤害
    public const int skillDamageType = 1; // 天赋/技能
    public const int petSkillDamageType = 2; //宠物技能攻击
    public const int buffDamageType = 3; //buff造成的伤害

    // 承伤
    public const int beSkillDamageType = 4; // 天赋/技能
    public const int bePetSkillDamageType = 5; //宠物技能攻击
    public const int beBuffDamageType = 6; //buff造成的伤害

    // 治疗
    public const int skillHealType = 7;// 天赋/技能
    public const int petSkillHealType = 8; // 宠物技能治疗
    public const int buffHealType = 9; //buff造成的治疗

    public const int MAX = 9;
}
