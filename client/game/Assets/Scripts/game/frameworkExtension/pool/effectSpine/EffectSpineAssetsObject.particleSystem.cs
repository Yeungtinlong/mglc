using System;
using FairyGUI;
using ShineEngine;
using Spine.Unity;
using UnityEngine;

public partial class EffectSpineAssetsObject : MonoBehaviour, IAssetsPoolObject
{
    /// <summary>
    /// 播放例子特效
    /// </summary>
    public void playParticleSystem()
    {
        if (particleSystems != null)
        {
            for (int index = 0; index < particleSystems.Length; index++)
            {
                ParticleSystem ps = particleSystems[index];
                if (ps != null && ps.enableEmission)
                {
                    ps.Play();
                }
            }
        }
    }

    /// <summary>
    /// 获取粒子时长
    /// </summary>
    /// <param name="transform"></param>
    /// <returns></returns>
    public float getParticleSystemLength()
    {
        if (particleSystems == null)
        {
            particleSystems = transform.GetComponentsInChildren<ParticleSystem>();
        }

        float maxDuration = 0;
        for (int index = 0; index < particleSystems.Length; index++)
        {
            ParticleSystem ps = particleSystems[index];
            // ps.playbackSpeed 
            if (ps.loop)
                return -1;
            float dunration = 0f;
            dunration += getParticleSystemLength(ps);
            //是否有子关联
            int subEmittersCount = ps.subEmitters.subEmittersCount;
            float maxSubDuration = 0f;
            for (int i = 0; i < subEmittersCount; i++)
            {
                ParticleSystem particle = ps.subEmitters.GetSubEmitterSystem(i);
                float subDuration = getParticleSystemLength(particle);
                if (subDuration > maxSubDuration)
                    maxSubDuration = subDuration;
            }

            dunration += maxSubDuration;
            if (dunration > maxDuration)
            {
                maxDuration = dunration;
            }
        }

        if (maxDuration == 0)
        {
            Ctrl.log($"[警告] 特效时长为0  {gameObject.name}");
        }

        return maxDuration;
    }

    /// <summary>
    /// 获取单个粒子时长
    /// </summary>
    /// <param name="ps"></param>
    /// <returns></returns>
    float getParticleSystemLength(ParticleSystem ps)
    {
        float dunration = 0f;
        if (ps != null && ps.enableEmission)
        {
            if (ps.loop)
            {
                return -1f;
            }

            if (ps.emissionRate <= 0)
            {
                dunration = ps.startDelay + ps.startLifetime;
            }
            else
            {
                dunration = ps.startDelay + Mathf.Max(ps.duration, ps.startLifetime);
            }
        }

        return dunration;
    }
}