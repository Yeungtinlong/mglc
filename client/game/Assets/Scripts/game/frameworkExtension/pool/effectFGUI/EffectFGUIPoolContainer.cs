using System;
using ShineEngine;

public class EffectFGUIPoolContainer : PoolContainer
{
    public void registEffectPool(string pkgName,string resName, int preCacheCount = 0, Action preloadOver = null)
    {
        string key = pkgName + "_" + resName;
        EffectFGUIItemObjectPool pool = new EffectFGUIItemObjectPool(pkgName,resName);
        registPool(key, pool);
        // pool.
    }

    /// <summary>
    /// 获得一个指定对象
    /// </summary>
    /// <param name="key"></param>
    /// <returns></returns>
    public T playEffect<T>(string pkgName,string resName) where T:IAssetsPoolObject
    {
        string key = pkgName + "_" + resName;
        T obj = (T)getOne(key);
        if (obj != null)
        {
            obj.key = key;
        }

        return obj;
    }
}