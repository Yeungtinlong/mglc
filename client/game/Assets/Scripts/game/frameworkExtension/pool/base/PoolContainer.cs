using ShineEngine;

public class PoolContainer
{
    /// <summary>
    /// 池容器
    /// </summary>
    public SMap<string, AssetsObjectPool> _poolDict = new SMap<string, AssetsObjectPool>(32);

    /// <summary>
    /// 注册一个池
    /// </summary>
    /// <param name="key"> 资源key </param>
    /// <param name="pool"> 对应管理池 </param>
    public void registPool(string key, AssetsObjectPool pool)
    {
        if (_poolDict.contains(key))
        {
            return;
        }
        _poolDict[key] = pool;
    }
    
    /// <summary>
    /// 取消注册一个池
    /// </summary>
    /// <param name="key"> 资源key </param>
    /// <param name="pool"> 对应管理池 </param>
    public void unRegistPool(string key)
    {
        if (!_poolDict.contains(key))
        {
            return;
        }
        AssetsObjectPool pool = _poolDict[key];
        _poolDict.remove(key);
        pool.clear();
    }

    /// <summary>
    /// 获得一个指定对象
    /// </summary>
    /// <param name="key"></param>
    /// <returns></returns>
    public IAssetsPoolObject getOne(string key)
    {
        if (!_poolDict.contains(key))
        {
            Ctrl.errorLog("[PoolContainer.getOne] 找不到指定pool对象:" + key);
            return null;
        }

        return _poolDict[key].getOne();
    }
    
    /// <summary>
    /// 池子是否存在这个物体
    /// </summary>
    /// <param name="key"></param>
    /// <returns></returns>
    public bool isHaveObj(string key)
    {
        if (!_poolDict.contains(key))
        {
            return false;
        }

        return true;
    }

    public void back(IAssetsPoolObject obj)
    {
        if (!_poolDict.contains(obj.key))
        {
            Ctrl.errorLog("[PoolContainer.getOne] 找不到指定pool对象:" + obj.key);
            return;
        }

        _poolDict[obj.key].back(obj);
    }

    public void dispose()
    {
        _poolDict.forEach(((s, pool) =>
        {
            pool.dispose();
        }));
        _poolDict.clear();
    }
}