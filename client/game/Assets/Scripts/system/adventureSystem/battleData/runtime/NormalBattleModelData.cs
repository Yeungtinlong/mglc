using System;
using System.Collections.Generic;
using ShineEngine;
using SprotoType;

public class NormalBattleModelData : IModelData
{
    public SceneVariants sceneVariants;

    /// <summary>
    /// 战斗时间
    /// </summary>
    public float battleTime;
    
    /// <summary>
    /// 当前回合战斗时间
    /// </summary>
    public float roundBattleTime;
    
    /// <summary>
    /// 英雄数据
    /// </summary>
    public List<CreateChaBattleData> heroBattleDatas;
    
    /// <summary>
    /// 英雄阵营Npc数据
    /// </summary>
    public CreateChaBattleData heroNpcUnitData;
    
    /// <summary>
    /// 敌方单位数据
    /// </summary>
    public List<CreateChaBattleData> monsterBattleDatas;

    /// <summary>
    /// 减少怪物属性（monster与hero是同一个单位的时候，减少monster属性）
    /// </summary>
    public float monsterAttrRate;
    
    /// <summary>
    /// 战斗结果数据
    /// </summary>
    public List<List<BattlePlayerEventData>> resultList;

    /// <summary>
    /// 是否胜利
    /// </summary>
    public bool result;

    /// <summary>
    /// 战斗统计数据
    /// </summary>
    public List<BattleDamageStatsData> battleDamageStatsDatas = new ();
    
    /// <summary>
    /// 我方上阵英雄
    /// </summary>
    public List<int> heroIdList = new();
    
    /// <summary>
    /// 敌方上阵英雄
    /// </summary>
    public List<int> monsterIdList = new();
    
    /// <summary>
    /// 当前回合索引
    /// </summary>
    public int roundIndex;
    
    /// <summary>
    /// 最大回合数
    /// </summary>
    public int roundNum;
    
    /// <summary>
    /// 已拥有的三选一buff列表
    /// </summary>
    public List<BattleSelectCarData> haveSelectCardList;
    
    /// <summary>
    /// 三选一buff列表
    /// </summary>
    public List<BattleSelectCarData> selectCardList;
    
    /// <summary>
    /// 牌库
    /// </summary>
    /// <returns></returns>
    public List<BattleSelectCarData> cardDeckList;

    /// <summary>
    /// 地点id
    /// </summary>
    public int placeId;

    /// <summary>
    /// 广告次数
    /// </summary>
    public int adCount;
    
    public NormalBattleModelData() 
    {
    }

    public NormalBattleModelData(NormalBattleDataRequest request,SceneVariants sceneVariants)
    {
        this.sceneVariants = sceneVariants;
        battleTime = 0;
        roundBattleTime = 0;
        int i;
        int len = request.heroList.Count;
        heroBattleDatas = new();
        for (i = 0; i < len; i++)
        {
            var createChaBattleData = BattleTools.createHero(request.heroList[i], NPCType.hero);
            if (createChaBattleData.unitCfgID == request.heroMainUnitId)
            {
                heroNpcUnitData = BattleTools.createHero(request.heroList[i], NPCType.hero);//重新创建一个数据
                heroNpcUnitData.buffList.Clear();//清空buff
                heroNpcUnitData.skillList.Clear();//清空技能
                heroNpcUnitData.posStationIndex = ConstantUtils.npcBatllePosStationIndex;
            }

            heroIdList.Add(request.heroList[i].heroData.configId);
            heroBattleDatas.Add(createChaBattleData);
        }
        
        monsterAttrRate =  request.monsterAttrRate;

        //初始化结果容器
        resultList = new ();

        placeId = request.placeId;

        // 回合数据
        var placeCfg = GAdventurePlaceConfig.getG(placeId);
        roundNum = placeCfg.waveArr.Length;
        roundIndex = 0;
        
        // 卡牌数据
        haveSelectCardList = new();
        selectCardList = new();
        cardDeckList = BattleTools.createCardDeckList();

        adCount = 0;
    }


    public override void serialize(BytesWriteStream writeStream)
    {
        writeStream.writeInt(resultList.Count);
        foreach (var battlePlayerEventDatas in resultList)
        {
            writeStream.writeInt(battlePlayerEventDatas.Count);
            foreach (var battlePlayerEventData in battlePlayerEventDatas)
            {
                battlePlayerEventData.serialize(writeStream);
            }
        }
        writeStream.writeBoolean(result);
        writeStream.writeInt(battleDamageStatsDatas.Count);
        foreach (var statsData in battleDamageStatsDatas)
        {
            statsData.serialize(writeStream);
        }
        
        writeStream.writeInt(heroIdList.Count);
        foreach (var id in heroIdList)
        {
            writeStream.writeInt(id);
        }
        
        writeStream.writeInt(monsterIdList.Count);
        foreach (var id in monsterIdList)
        {
            writeStream.writeInt(id);
        }
    }

    public override void deserialize(BytesReadStream readStream)
    {
        int len = readStream.readInt();
        resultList = new List<List<BattlePlayerEventData>>(len);
        for (var index = 0; index < len; index++)
        {
            int len2 = readStream.readInt();
            List<BattlePlayerEventData> inList = new List<BattlePlayerEventData>(len2);
            for (var indey = 0; indey < len2; indey++)
            {
                BattlePlayerEventData battlePlayerEventData = new BattlePlayerEventData();
                battlePlayerEventData.deserialize(readStream);
                inList.Add(battlePlayerEventData);
            }

            resultList.Add(inList);
        }
        
        result = readStream.readBoolean();
        
        int statLen = readStream.readInt();
        battleDamageStatsDatas = new List<BattleDamageStatsData>();
        for (int i = 0; i < statLen; i++)
        {
            BattleDamageStatsData data = new BattleDamageStatsData();
            data.deserialize(readStream);
            battleDamageStatsDatas.Add(data);
        }

        try
        {
            int heroLen = readStream.readInt();
            heroIdList = new();
            for (int i = 0; i < heroLen; i++)
            {
                heroIdList.Add(readStream.readInt());
            }
        
            int monsterLen = readStream.readInt();
            monsterIdList = new();
            for (int i = 0; i < monsterLen; i++)
            {
                monsterIdList.Add(readStream.readInt());
            }
        }
        catch (Exception e)
        {
            // 老数据没有后续字段，这个报错无需担心，只会影响客户端头像显示
            throw;
        }

    }
    
    
}