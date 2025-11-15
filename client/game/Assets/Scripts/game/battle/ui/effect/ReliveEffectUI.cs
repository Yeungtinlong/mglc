using UnityEngine;

public class ReliveEffectUI : MonoBehaviour
{
    public void init()
    {
        var sortingEffectLayer = ConstantUtils.sortLayerReliveEffect;
        gameObject.layer = ConstantUtils.effectLayerId;
        var particleSystems = gameObject.GetComponentsInChildren<ParticleSystem>();
        if (particleSystems != null)
        {
            for (var i = 0; i < particleSystems.Length; i++)
            {
                var renderer = particleSystems[i].GetComponent<ParticleSystemRenderer>();
                particleSystems[i].gameObject.layer = ConstantUtils.effectLayerId;
                if (renderer != null)
                {
                    renderer.sortingLayerName = sortingEffectLayer;
                }
                particleSystems[i].Play();
            }
        }
    }
}