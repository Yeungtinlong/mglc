using System;
using ShineEngine;

public class GameObjectPoolContainer : PoolContainer
{
    public void registGameObjectPool(string effectPath, string resName)
    {
        GameObjectAssetsObjectPool pool = new GameObjectAssetsObjectPool(resName);
        registPool(effectPath, pool);
        // pool.
    }

    /// <summary>
    /// 获得一个指定对象
    /// </summary>
    /// <param name="key"></param>
    /// <returns></returns>
    public GameObjectAssetsObject getGameObject(string key)
    {
        GameObjectAssetsObject obj = getOne(key) as GameObjectAssetsObject;
        if (obj != null)
        {
            obj.key = key;
        }

        return obj;
    }

    public void disposeGameObject()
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