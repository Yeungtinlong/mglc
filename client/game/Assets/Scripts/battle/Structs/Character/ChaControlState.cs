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
    // 是否眩晕
    public float dizziness;
    public float immunityDizziness; //免疫眩晕

    // 是否重伤
    public float wound;
    public float immunityWound; //免疫重伤

    // 是否禁锢
    public float imprison;
    public float immunityImprison; //免疫禁锢

    // 是否沉默
    public float silence;
    public float immunitySilence; //免疫沉默

    // 是否抑制
    public float inhibition;
    public float immunityInhibition; //免疫抑制

    //禁止回血
    public bool forbidHP;

    public ChaState cs;

    public void SetOwer(ChaState tempCs)
    {
        this.cs = tempCs;
    }

    public void updateStateTime(float deltaTime)
    {
        if (dizziness > 0)
        {
            dizziness -= deltaTime;
            if (dizziness <= 0)
            {
                setDizziness(0);
            }
        }
        
        if (immunityDizziness > 0)
        {
            immunityDizziness -= deltaTime;
            if (immunityDizziness <= 0)
            {
                setimmunityState(ConstantUtils.immunityDizziness, 0);
            }
        }

        if (wound > 0)
        {
            wound -= deltaTime;
            if (wound <= 0)

            {
                setWound(0);
            }
        }
        
        if (immunityWound > 0)
        {
            immunityWound -= deltaTime;
            if (immunityWound <= 0)
            {
                setimmunityState(ConstantUtils.immunityWound, 0);
            }
        }

        if (imprison > 0)
        {
            imprison -= deltaTime;
            if (imprison <= 0)
            {
                setImprison(0);
            }
        }
        
        if (immunityImprison > 0)
        {
            immunityImprison -= deltaTime;
            if (immunityImprison <= 0)
            {
                setimmunityState(ConstantUtils.immunityImprison, 0);
            }
        }

        if (silence > 0)
        {
            silence -= deltaTime;
            if (silence <= 0)
            {
                setSilence(0);
            }
        }
        
        if (immunitySilence > 0)
        {
            immunitySilence -= deltaTime;
            if (immunitySilence <= 0)
            {
                setimmunityState(ConstantUtils.immunitySilence, 0);
            }
        }

        if (inhibition > 0)
        {
            inhibition -= deltaTime;
            if (inhibition <= 0)
            {
                setInhibition(0);
            }
        }

        if (immunityInhibition > 0)
        {
            immunityInhibition -= deltaTime;
            if (immunityInhibition <= 0)
            {
                setimmunityState(ConstantUtils.immunityInhibition, 0);
            }
        }
    }

    /// <summary>
    /// 是否可回血
    /// </summary>
    public bool canRecoverHP
    {
        get { return wound == 0; }
    }

    public void clearState()
    {
        dizziness = 0;
        immunityDizziness = 0; //免疫眩晕

        // 是否重伤
        wound = 0;
        immunityWound = 0; //免疫重伤

        // 是否禁锢
        imprison = 0;
        immunityImprison = 0; //免疫禁锢

        // 是否沉默
        silence = 0;
        immunitySilence = 0; //免疫沉默

        // 是否抑制
        inhibition = 0;
        immunityInhibition = 0; //免疫抑制

        //禁止回血
        forbidHP = false;
    }
}