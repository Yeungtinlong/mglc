#if NETCOREAPP
using System.Numerics;

#else
using UnityEngine;
#endif
using ShineEngine;

///<summary>
///角色的可操作状态，这个是根据游戏玩法来细节设计的
///</summary>
public partial class ChaControlState
{
    /// <summary>
    /// 设置眩晕效果
    /// </summary>
    /// <param name="stateTime"></param>
    public void setDizziness(float stateTime)
    {
        if (immunityDizziness != 0 && stateTime != 0)
        {
            this.dizziness = 0;
            return;
        }

        if (stateTime > this.dizziness || stateTime <= 0)
        {
            this.dizziness = stateTime;
        }

        if (stateTime != 0)
        {
            cs.onPlayEffectHandleEvent(0, BattleEffectName.debuffDizziness, loop: true);
            cs.onPlayAnimHandleTypeEvent(BattleAnimationName.getAniIndex(BattleAnimationName.idle));
        }
        else
        {
            cs.onClearEffectHandleEvent(0, BattleEffectName.debuffDizziness);
        }
    }


    /// <summary>
    /// 设置重伤效果
    /// </summary>
    /// <param name="stateTime"></param>
    public void setWound(float stateTime)
    {
        if (immunityWound != 0 && stateTime != 0)
        {
            this.wound = 0;
            return;
        }

        if (stateTime > this.wound || stateTime <= 0)
        {
            this.wound = stateTime;
        }

        if (stateTime != 0)
            cs.onPlayEffectHandleEvent(0, BattleEffectName.debuffWound, loop: true);
        else
        {
            cs.onClearEffectHandleEvent(0, BattleEffectName.debuffWound);
        }
    }

    /// <summary>
    /// 设置禁锢效果
    /// </summary>
    /// <param name="stateTime"></param>
    public void setImprison(float stateTime)
    {
        if (immunityImprison != 0 && stateTime != 0)
        {
            this.imprison = 0;
            return;
        }

        if (stateTime > this.imprison || stateTime <= 0)
        {
            this.imprison = stateTime;
        }

        if (stateTime != 0)
            cs.onPlayEffectHandleEvent(0, BattleEffectName.debuffImprison, loop: true);
        else
        {
            cs.onClearEffectHandleEvent(0, BattleEffectName.debuffImprison);
        }
    }

    /// <summary>
    /// 设置沉默效果
    /// </summary>
    /// <param name="stateTime"></param>
    public void setSilence(float stateTime)
    {
        if (immunitySilence != 0 && stateTime != 0)
        {
            this.silence = 0;
            return;
        }

        if (stateTime > this.silence || stateTime <= 0)
        {
            this.silence = stateTime;
        }

        if (stateTime != 0)
            cs.onPlayEffectHandleEvent(0, BattleEffectName.debuffSilence, loop: true);
        else
        {
            cs.onClearEffectHandleEvent(0, BattleEffectName.debuffSilence);
        }
    }


    /// <summary>
    /// 设置抑制效果
    /// </summary>
    /// <param name="stateTime"></param>
    public void setInhibition(float stateTime)
    {
        if (immunityInhibition != 0 && stateTime != 0)
        {
            this.inhibition = 0;
            return;
        }

        if (stateTime > this.inhibition || stateTime <= 0)
        {
            this.inhibition = stateTime;
        }

        if (stateTime != 0)
            cs.onPlayEffectHandleEvent(0, BattleEffectName.debuffInhibition, loop: true);
        else
        {
            cs.onClearEffectHandleEvent(0, BattleEffectName.debuffInhibition);
        }
    }

    /// <summary>
    /// 设置免疫效果状态
    /// </summary>
    /// <param name="stateTime"></param>
    public void setimmunityState(string immunityName, float stateTime)
    {
        if (immunityName == ConstantUtils.immunityDizziness)
        {
            if (stateTime != 0)
            {
                dizziness = 0;
            }

            if (stateTime > this.immunityDizziness || stateTime <= 0)
            {
                this.immunityDizziness = stateTime;
            }
        }
        else if (immunityName == ConstantUtils.immunityWound)
        {
            if (stateTime != 0)
            {
                wound = 0;
            }

            if (stateTime > this.immunityWound || stateTime <= 0)
            {
                this.immunityWound = stateTime;
            }
        }
        else if (immunityName == ConstantUtils.immunityImprison)
        {
            if (stateTime != 0)
            {
                imprison = 0;
            }

            if (stateTime > this.immunityImprison || stateTime <= 0)
            {
                this.immunityImprison = stateTime;
            }
        }
        else if (immunityName == ConstantUtils.immunitySilence)
        {
            if (stateTime != 0)
            {
                silence = 0;
            }

            if (stateTime > this.immunitySilence || stateTime <= 0)
            {
                this.immunitySilence = stateTime;
            }
        }
        else if (immunityName == ConstantUtils.immunityInhibition)
        {
            if (stateTime != 0)
            {
                inhibition = 0;
            }

            if (stateTime > this.immunityInhibition || stateTime <= 0)
            {
                this.immunityInhibition = stateTime;
            }
        }
    }
}