using System;
using ShineEngine;
using UnityEngine;

public class ParticleSystemUtils
{

    /// <summary>
    /// 获取粒子时长
    /// </summary>
    /// <param name="transform"></param>
    /// <returns></returns>
    public static float getParticleSystemLength(Transform transform)
    {
        var particleSystems = transform.GetComponentsInChildren<ParticleSystem>();

        float maxDuration = 0;
        for (int index = 0; index < particleSystems.Length; index++)
        {
            ParticleSystem ps = particleSystems[index];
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

        return maxDuration;
    }

    /// <summary>
    /// 获取单个粒子时长
    /// </summary>
    /// <param name="ps"></param>
    /// <returns></returns>
    static float getParticleSystemLength(ParticleSystem ps)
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
    
    float GetEmissionDuration(ParticleSystem ps)
    {
        float duration = 0f;

        // 获取 Particle System 的 Emission 模块
        ParticleSystem.EmissionModule emissionModule = ps.emission;

        // 获取发射时长
        duration = emissionModule.rateOverTime.constant / emissionModule.rateOverTime.constantMax;

        return duration;
    }
    
    /// <summary>
    /// 获取transform下所有的ParticleSystem（递归）
    /// </summary>
    /// <param name="particleSystems"></param>
    /// <param name="transform"></param>
    public static void getAllParticleSystems(ref SList<ParticleSystem> particleSystems, Transform transform)
    {
        particleSystems.addArr(transform.GetComponents<ParticleSystem>());
        if (transform.childCount > 0)
        {
            for (int i = 0; i < transform.childCount; i++)
            {
                getAllParticleSystems(ref particleSystems, transform.GetChild(i));
            }
        }
    }
    
    /// <summary>
    /// 播放特效
    /// </summary>
    /// <param name="effectObj"></param>
    public static void playEffect(GameObject effectObj, int effectTime = 1000, Action cb = null)
    {
        SList<ParticleSystem> particleSystems = new SList<ParticleSystem>();
        TimeDriver.instance.setTimeOut(() => { cb?.Invoke();},effectTime);

        getAllParticleSystems(ref particleSystems, effectObj.transform);
        particleSystems.forEach(ps => { ps.Play(); });
    }
}