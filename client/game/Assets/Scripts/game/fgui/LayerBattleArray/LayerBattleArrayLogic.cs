/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System.Collections.Generic;
using ShineEngine;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class LayerBattleArrayData : IShowData
{
}

public partial class LayerBattleArrayLogic : BaseLogic
{
    public Dictionary<int, ItemSpineAnim> itemAnis = new Dictionary<int, ItemSpineAnim>();

    private int wave = 0;

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        config.isNotFullScreen = true;
        model.backBtn.onClick.Set(dispose);
        model.battleBtn.onClick.Set(() => { EventBattleStartData.create().dispatch(); });
        model.removeBtn.onClick.Set(() =>
        {
            var evt = EventBattleArraySelectHeroData.create();
            evt.isClear = true;
            evt.dispatch();
        });

        for (int i = 1; i <= 10; i++)
        {
            var itemRoleAnim = model.GetChild($"heroAni{i}") as ItemSpineAnim;
            itemAnis.Add(i, itemRoleAnim);
        }

        refreshUI();

        resetWave();
    }

    private void resetWave()
    {
        var placeId = AdventureSystemUtils.getAdvPalceId();
        var waveList = GAdventureWaveConfigEx.getAdvWaveList(placeId);
        model.nextBtn.onClick.Set((ctx) =>
        {
            ctx.StopPropagation();
            wave++;
            // Ctrl.log("当前波次" + wave);
            if (wave >= waveList.Count)
            {
                wave = 0;
            }

            refreshWaveInfo();
        });

        model.preBtn.onClick.Set((ctx) =>
        {
            ctx.StopPropagation();
            wave--;
            // Ctrl.log("当前波次" + wave);
            if (wave < 0)
            {
                wave = waveList.Count - 1;
            }

            refreshWaveInfo();
        });
    }

    private void refreshWaveInfo()
    {
        model.waveLb.text = "第" + (wave + 1) + "波";
        refreshMonster();
        refreshPower();
    }

    private void refreshUI()
    {
        var placeId = AdventureSystemUtils.getAdvPalceId();
        var placeCfg = GAdventurePlaceConfig.getG(placeId);
        model.placeLb.text = "关卡：" + placeCfg.chapter + "-" + placeId % 100;

        refreshHeroList();

        refreshHero();

        refreshWaveInfo();
    }

    private void refreshHeroList()
    {
        var heroList = HeroSystemUtils.getCanEmbattleHeroId();

        model.heroList.itemRenderer = (index, item) =>
        {
            var unitId = heroList[index].configId;
            ItemSelectHero selectHero = item as ItemSelectHero;
            var unitCfg = GUnitConfig.getG(unitId);
            if (unitCfg != null)
            {
                selectHero.hero.logic.refreshHeroDataUI(unitCfg);
                selectHero.logic.refreshInfo(unitId);
            }
        };
        model.heroList.numItems = heroList.Count;
    }

    private void refreshMonster()
    {
        var placeId = AdventureSystemUtils.getAdvPalceId();
        var waveCfg = GAdventureWaveConfigEx.getAdvWaveList(placeId)[wave];
        for (int i = 0; i < 5; i++)
        {
            int unitId = waveCfg.unitId[i];
            refreshHeroAni(i + 6, unitId);
        }
    }

    public void refreshHero()
    {
        var heroIdList = AdventureSystemUtils.getHeroIdList();
        var len = itemAnis.Count;
        for (int i = 1; i <= 5; i++)
        {
            int unitId = heroIdList[i - 1];
            refreshHeroAni(i, unitId);
        }
    }

    public void refreshPower()
    {
        var heroIdList = AdventureSystemUtils.getHeroIdList();
        float heroPower = 0;
        var len = heroIdList.Count;
        for (int i = 0; i < len; i++)
        {
            int unitId = heroIdList[i];
            if (unitId > 0)
            {
                var heroData = HeroSystemUtils.getHeroDataById(unitId);
                if (heroData != null) heroPower += BattleTools.getHeroPower(heroData);
            }
        }

        var placeId = AdventureSystemUtils.getAdvPalceId();
        var waveCfg = GAdventureWaveConfigEx.getAdvWaveList(placeId)[wave];
        float monsterPower = 0;
        len = waveCfg.unitId.Length;
        for (int i = 0; i < len; i++)
        {
            int unitId = waveCfg.unitId[i];
            if (unitId > 0)
            {
                var unitCfg = GUnitConfig.getG(unitId);
                monsterPower +=
                    BattleTools.getPower(
                        BattleTools.getMonsterAttributePackage(unitId, waveCfg.unitLevel, waveCfg.attributeArr),
                        unitCfg.range == 1);
            }
        }


        model.ownBattleValLb.text = $"战力：{heroPower}";
        model.enemyBattleValLb.text = $"战力：{monsterPower}";
    }


    private void refreshHeroAni(int index, int unitId)
    {
        var itemAni = itemAnis[index];
        if (unitId > 0)
        {
            var unitConfig = GUnitConfig.getG(unitId);
            itemAni.logic.bindAnim(unitConfig.animation, scale: 0.8f);
            itemAni.logic.playAnim(BattleAnimationName.idle, true);
        }
        else
        {
            itemAni.logic.resetAnim();
        }
    }

    [BindSysEvent]
    private void onEventBattleArraySelectHeroData(EventBattleArraySelectHeroData evt)
    {
        var heroIdList = AdventureSystemUtils.getHeroIdList();
        refreshPower();
        if (evt.isClear)
        {
            for (int i = 1; i <= 5; i++)
            {
                refreshHeroAni(i, heroIdList[i - 1]);
            }

            refreshHeroList();
            return;
        }

        refreshHeroList();
        refreshHeroAni(evt.pos + 1, heroIdList[evt.pos]);
    }

    [BindSysEvent]
    public void onEventBattleResultData(EventBattleResultData evt)
    {
        wave = 0;
        resetWave();
        refreshWaveInfo();
        refreshUI();
    }

    [BindSysEvent]
    public void onEventBattleExitData(EventBattleExitData evt)
    {
        wave = 0;
        refreshWaveInfo();
    }
}