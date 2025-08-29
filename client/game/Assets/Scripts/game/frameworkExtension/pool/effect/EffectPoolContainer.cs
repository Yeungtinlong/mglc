using System;
using ShineEngine;

public class EffectPoolContainer : PoolContainer
{
    public void registEffectPool(string effectKey, string resPath, int preCacheCount = 0, Action preloadOver = null)
    {
        EffectAssetsObjectPool pool = new EffectAssetsObjectPool(resPath);
        registPool(effectKey, pool);
        // pool.
    }

    /// <summary>
    /// 获得一个指定对象
    /// </summary>
    /// <param name="key"></param>
    /// <returns></returns>
    public EffectAssetsObject playEffect(string key)
    {
        EffectAssetsObject obj = getOne(key) as EffectAssetsObject;
        if (obj != null)
        {
            obj.key = key;
        }

        return obj;
    }

    public void disposeEffect()
    {
        var keys = _poolDict.getSortedMapKeys(((s, s1) => s.CompareTo(s1)));
        for (var i = 0; i < keys.Length; i++)
        {
            if (!string.IsNullOrEmpty(keys[i]))
            {
                var pool = _poolDict[keys[i]];
                pool.clear();
                pool.dispose();
            }
        }

        _poolDict.clear();
    }
}