using System;
using System.Collections.Generic;
#if NETCOREAPP
using System.Numerics;
#else
using UnityEngine;
#endif
using ShineEngine;

public class NormalBattleModelHandle : IModelHandle<NormalBattleModelData, NormalBattleDataRequest>
{
    Vector2[] _heroPos = new Vector2[]
    {
        new Vector2(200, 300),
        new Vector2(200, 500),
        new Vector2(60, 200),
        new Vector2(60, 400),
        new Vector2(60, 600),
    };

    Vector2[] _monsterPos = new Vector2[]
    {
        new Vector2(550, 300),
        new Vector2(550, 500),
        new Vector2(690, 200),
        new Vector2(690, 400),
        new Vector2(690, 600),
    };

    public NormalBattleModelData runBattle(SceneVariants sceneVariants, NormalBattleDataRequest request)
    {
        NormalBattleModelData modelData = new NormalBattleModelData(request, sceneVariants);
        sceneVariants.damageManager.battleDamageStatsDatas = modelData.battleDamageStatsDatas;
        handleBattle(modelData);
        return modelData;
    }


    private void handleBattle(NormalBattleModelData modelData)
    {
        SceneVariants sceneVariants = modelData.sceneVariants;
        float battleTime = 0;
        modelData.roundBattleTime = 0;
        var singleMonsterResult = new List<BattlePlayerEventData>();
        for (int i = 0; i < modelData.heroBattleDatas.Count; i++)
        {
            var createHeroBattleData = modelData.heroBattleDatas[i];
            // var createHeroBattleData = BattleTools.createHero(heroBattleData);
            createHeroBattleData.pos = getUnitPos(createHeroBattleData.posStationIndex - 1, createHeroBattleData.npcType);
            var hero = sceneVariants.CreateUnit(createHeroBattleData, singleMonsterResult, battleTime);
        }
        
        refreshNpcData(modelData);
        var npc = sceneVariants.CreateNpc(modelData.heroNpcUnitData, singleMonsterResult, battleTime);

        refreshMonsterData(modelData,modelData.roundIndex);
        for (int i = 0; i < modelData.monsterBattleDatas.Count; i++)
        {
            var createMonsterBattleData = modelData.monsterBattleDatas[i];
            createMonsterBattleData.pos = getUnitPos(createMonsterBattleData.posStationIndex - 1, createMonsterBattleData.npcType);
            setMonsterDifficilty(modelData, createMonsterBattleData);
            var monster = sceneVariants.CreateUnit(createMonsterBattleData, singleMonsterResult, battleTime);
        }

        modelData.resultList.Add(singleMonsterResult);
        
        //开始战斗
        sceneVariants.startBattle();
        sceneVariants.setSlotPause(false);

        //遇到怪入场事件
        sceneVariants.executeBuff(ConstantUtils.seemonster);
        
        modelData.roundIndex++;
    }


    /// <summary>
    /// 执行单个对象战斗
    /// </summary>
    /// <param name="sceneVariants"></param>
    /// <param name="list"></param>
    public bool execBattle(IModelData modelData, float maxRoundBattleTime, float dt = 0.02f)
    {
        var normalData = modelData as NormalBattleModelData;
        SceneVariants sceneVariants = normalData.sceneVariants;

        sceneVariants.onUpdate(dt);
        normalData.battleTime += dt;
        normalData.roundBattleTime += dt;

        //战斗结束
        if (isOverBattle(normalData, maxRoundBattleTime))
        {
            stopBattle(normalData);
            if (normalData.result && normalData.roundIndex < normalData.roundNum) //角色胜利且非最后一局结束
            {
                //设置三选一数据
                initBattleSelectData(normalData);
            }

            return true;
        }

        return false;
    }

    /// <summary>
    /// 设置三选一数据
    /// </summary>
    /// <param name="modelData"></param>
    public void initBattleSelectData(NormalBattleModelData modelData)
    {
        var cardDeckList = modelData.cardDeckList;
        
        // 拥有卡牌超过指定数量，则从已拥有的卡牌中选择, 不再默认从卡牌库中选择
        if (modelData.haveSelectCardList.Count >= ConstantUtils.battleMaxCardCount)
        {
            cardDeckList = modelData.haveSelectCardList;
        }
        else
        {
            if (modelData.adCount < 3)
            {
                cardDeckList = new List<BattleSelectCarData>();
                for (var i = 0; i < modelData.haveSelectCardList.Count; i++)
                {
                    cardDeckList.Add(modelData.haveSelectCardList[i]);
                }
            
                var count = 5 - cardDeckList.Count;
                for (int i = 0; i < count; i++)
                {
                    var randomList = new List<BattleSelectCarData>();
                    for (var i1 = 0; i1 < modelData.cardDeckList.Count; i1++)
                    {
                        if (!cardDeckList.Contains(modelData.cardDeckList[i1]))
                        {
                            randomList.Add(modelData.cardDeckList[i1]);
                        }
                    }
                    cardDeckList.Add(randomList[MathUtils.randomInt(randomList.Count)]);
                }
            }
        }


        modelData.selectCardList =
            BattleTools.randomCardList(cardDeckList, ref modelData.sceneVariants.curRandom);
    }


    /// <summary>
    /// 设置选中数据
    /// </summary>
    /// <param name="modelData"></param>
    public void setBattleSelectData(NormalBattleModelData modelData, int[] selectIndex)
    {
        for (var i = 0; i < selectIndex.Length; i++)
        {
            var carData = modelData.selectCardList[selectIndex[i]];
            carData.curLevel++;
            if (carData.curLevel == 1)
            {
                modelData.haveSelectCardList.Add(carData);
            }
        }
        //开始下一轮
        handleBattle(modelData);
    }
    
    /// <summary>
    /// 设置选中数据
    /// </summary>
    /// <param name="modelData"></param>
    public int castManualSkillObj(NormalBattleModelData modelData, int skillId)
    {
        return modelData.sceneVariants.heroManager.castManualSkillObj(skillId);
    }

    /// <summary>
    /// 主角技能是否自动释放
    /// </summary>
    /// <param name="modelData"></param>
    /// <param name="autoCast">是否自动释放主角技能</param>
    public void setBattleManualSkillAutoCast(NormalBattleModelData modelData, bool autoCast)
    {
        modelData.sceneVariants.heroManager.setBattleManualSkillAutoCast(autoCast);
    }
    
    /// <summary>
    /// 结束战斗
    /// </summary>
    /// <param name="modelData"></param>
    public void stopBattle(NormalBattleModelData modelData)
    {
        SceneVariants sceneVariants = modelData.sceneVariants;
        sceneVariants.setSlotPause(true);

        //英雄死亡
        if (sceneVariants.heroManager.isAllDead())
        {
            modelData.result = false;
        }
        else if (sceneVariants.monsterManager.isAllDead())
        {
            modelData.result = true;
        }
        else //谁都没死，默认是超时结算 
        {
            modelData.result = BattleTools.getBattleTimeOutResult();
        }

        sceneVariants.clear();

        sceneVariants.damageManager.setBattleTime((int)(modelData.battleTime * 1000));
    }

    /// <summary>
    /// 战斗是否结束
    /// </summary>
    /// <param name="modelData"></param>
    /// <returns></returns>
    public bool isOverBattle(NormalBattleModelData modelData, float maxRoundBattleTime)
    {
        //战斗超时
        if (maxRoundBattleTime > 0 && modelData.roundBattleTime >= maxRoundBattleTime)
        {
            return true;
        }

        return modelData.sceneVariants.isFinishBattle();
    }


    /// <summary>
    /// 设置敌方难度系数
    /// </summary>
    /// <param name="modelData"></param>
    /// <param name="createMonsterBattleData"></param>
    public void setMonsterDifficilty(NormalBattleModelData modelData, CreateChaBattleData createMonsterBattleData)
    {
        var difficilty = modelData.monsterAttrRate;

        for (int j = 0; j < createMonsterBattleData.attributePakcage.Count; j++)
        {
            var attributeKvData = createMonsterBattleData.attributePakcage[j];
            if (attributeKvData.tag == GAttributeType.Hp
                || attributeKvData.tag == GAttributeType.Mp
                || attributeKvData.tag == GAttributeType.Physics
                || attributeKvData.tag == GAttributeType.Fire
                || attributeKvData.tag == GAttributeType.Ice
                || attributeKvData.tag == GAttributeType.Poison
               )
            {
                attributeKvData.value = (int)(attributeKvData.value * difficilty);
            }

            createMonsterBattleData.attributePakcage[j] = attributeKvData;
        }
    }

    /// <summary>
    /// 获取角色初始位置
    /// </summary>
    public Vector2 getUnitPos(int index, int npcType)
    {
        var unitPosArr = npcType == NPCType.hero ? _heroPos : _monsterPos;
        return unitPosArr[index];
    }

    /// <summary>
    /// 初始化怪物数据
    /// </summary>
    /// <param name="modelData"></param>
    /// <param name="waveIndex">怪物波次</param>
    public void refreshMonsterData(NormalBattleModelData modelData,int waveIndex)
    {
        var placeCfg = GAdventurePlaceConfig.getG(modelData.placeId);
        var waveCfg = GAdventureWaveConfig.getG(placeCfg.waveArr[waveIndex]);
        
        var len = waveCfg.unitId.Length;
        modelData.monsterBattleDatas = new();
        for (int i = 0; i < len; i++)
        {
            if (waveCfg.unitId[i] == 0)
            {
                continue;
            }
            var monsterData = new HeroProtoData()
            {
                heroData =  new HeroData()
                {
                    configId = waveCfg.unitId[i],
                    level = waveCfg.unitLevel,
                } ,
                posStation = i+1,
            };
            var extraAttributeKvDatas = BattleTools.getMonsterExtraAttributeKvDatas(waveCfg.attributeArr);
            var monsterBattleData = BattleTools.createHero(monsterData, NPCType.monster, extraAttributeKvDatas);
            modelData.monsterBattleDatas.Add(monsterBattleData);
        }
    }
    
    /// <summary>
    /// 初始化怪物数据
    /// </summary>
    public void refreshNpcData(NormalBattleModelData modelData)
    {
        var npcData = modelData.heroNpcUnitData;
        npcData.skillList.Clear();
        int len = modelData.haveSelectCardList.Count;
        for (int j = 0; j < len; j++)
        {
            var cardData = modelData.haveSelectCardList[j];
            if (cardData.count > 0 || cardData.count == -1)
            {
                npcData.skillList.Add(cardData.cardConfig.buffArr[cardData.curLevel - 1][1]);
                if (cardData.count > 0)
                {
                    cardData.count--;
                }
            }
        }
        
        
    }
}