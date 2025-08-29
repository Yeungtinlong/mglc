/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class ItemBattleBloodProLogic : ItemLogic
{
    // 当前速度
    public float curSpeed;

    /// <summary>
    /// 加血目标进度
    /// </summary>
    public float addHpTargetPro = -1;
    
    /// <summary>
    /// 减血目标进度
    /// </summary>
    public float subHpTargetPro = -1;
    
    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        addIntervalFunc(onUpdate);
    }
    
    public override void onShow()
    {
        // Ctrl.log("[ItemBattleBloodPro] model 显示完成 ...");
    }

    public void initCurVal()
    {
        model.hpImg.fillAmount = 1;
        model.hpLoader.fillAmount = 1;
        model.shieldImg.fillAmount = 1;
        model.shieldControl.selectedIndex = 0;
        model.visible = false;
    }


    /// <summary>
    /// 设置当前值
    /// </summary>
    /// <param name="isHeal">是否治疗</param>
    /// <param name="curVal">当前值</param>
    /// <param name="maxVal">最大值</param>
    public void setCurVal(bool isHeal, double curVal, double maxVal)
    {
        curVal = curVal > maxVal ? maxVal : curVal;

        var pro = (float)(curVal / maxVal);
        if (isHeal)// 治疗
        {
            addHpTargetPro = pro;
            model.hpImg.fillAmount = pro;
        }
        else // 伤害
        {
            subHpTargetPro = pro;
            model.hpLoader.fillAmount = pro;
        }
        
        curSpeed = speed();
        
        model.visible = pro < 1 && pro > 0;
    }

    public void setShield(double shield,double maxHp)
    {
        model.shieldImg.fillAmount = (float)(shield / maxHp);
        model.shieldControl.selectedIndex = model.shieldImg.fillAmount > 0 ? 1 : 0;
    }

    private void onUpdate(int delay)
    {
        if(curSpeed <= maxSpeed())
            curSpeed *= (1 + addSpeed());
        
        // 加血
        if (addHpTargetPro != -1)
        {
            model.hpLoader.fillAmount += curSpeed;
            if (model.hpLoader.fillAmount >= addHpTargetPro)
            {
                model.hpLoader.fillAmount = addHpTargetPro;
                addHpTargetPro = -1;
            }
        }
        else if (subHpTargetPro != -1) // 减血
        {
            model.hpImg.fillAmount -= curSpeed;
            if (model.hpImg.fillAmount < subHpTargetPro)
            {
                model.hpImg.fillAmount = subHpTargetPro;
                subHpTargetPro = -1;
            }
        }
    }

    /// <summary>
    /// 设置技能cd
    /// </summary>
    /// <param name="cd"></param>
    public void setSkillCd(float cd)
    {
        model.cdImg.fillAmount = cd;
    }


    /// <summary>
    /// 加速度
    /// </summary>
    /// <returns></returns>
    public float addSpeed()
    {
        return 0.001F * GPlayer.data.adventure.speedRatio();
    }

    /// <summary>
    /// 初始速度
    /// </summary>
    /// <returns></returns>
    public float speed()
    {
        return 0.01F * GPlayer.data.adventure.speedRatio();
    }

    /// <summary>
    /// 最大速度
    /// </summary>
    /// <returns></returns>
    public float maxSpeed()
    {
        return 0.1f;
    }
}