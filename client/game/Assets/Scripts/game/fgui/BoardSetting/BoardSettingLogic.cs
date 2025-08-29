/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using ShineEngine;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class BoardSettingData : IShowData
{
}

public partial class BoardSettingLogic : BaseLogic
{
    public override void onShow()
    {
        // Ctrl.log("[BoardSetting] model 显示 ...");

        model.backBtn.onClick.Set(dispose);
        model.musicSlider.onChanged.Set(onMusicSliderChange);
        model.soundSlider.onChanged.Set(onSoundSliderChange);

        var heroData = HeroSystemUtils.getMainHeroData();
        var nextLevelKey = heroData.configId * 1000 + heroData.level + 1;
        var nextLevelConfig = GUnitLevelConfig.getG(nextLevelKey);
        if (nextLevelConfig == null)
        {
            nextLevelConfig = GUnitLevelConfig.getG(nextLevelKey - 1);
        }

        model.lvLb.text = "Lv." + heroData.level;
        model.expLb.text = heroData.exp + "/" + nextLevelConfig.exp;
        model.expProgress.fillAmount = Math.Min((float) heroData.exp / nextLevelConfig.exp, 1f);
        model.uuid.text = "ID:" + GameC.player.getData().saveUuid;
        onUpdateMusic();
    }

    private void onUpdateMusic()
    {
        model.musicSlider.value = MainC.audio.musicVolume * 100;
        Ctrl.log(MainC.audio.musicVolume + "     11111");
        model.musicSlider.bar1.fillAmount = MainC.audio.musicVolume;
        model.soundSlider.value = MainC.audio.soundVolume * 100;
        model.soundSlider.bar1.fillAmount = MainC.audio.soundVolume;
    }

    private void onMusicSliderChange(EventContext ctx)
    {
        var slider = (ctx.sender as ItemMusicSlider);
        double val = slider.value;
        val = val < 1 ? 0 : val;
        val = val > 99 ? 100 : val;

        slider.bar1.fillAmount = (float) val / 100.0f;
        slider.grayTip.visible = val <= 0;

        MainC.audio.musicVolume = (float) val / 100.0f;

        Ctrl.log(MainC.audio.musicVolume);
    }

    private void onSoundSliderChange(EventContext ctx)
    {
        var slider = (ctx.sender as ItemSoundSlider);
        double val = slider.value;
        val = val < 1 ? 0 : val;
        val = val > 99 ? 100 : val;

        slider.bar1.fillAmount = (float) val / 100.0f;
        slider.grayTip.visible = val <= 0;
        MainC.audio.soundVolume = (float) val / 100.0f;
    }
}