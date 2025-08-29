using ShineEngine;
using UnityEngine;

/// <summary>
/// 资源对象
/// </summary>
public interface IAssetsPoolObject : IPoolObject
{
    public abstract string key { set;get; }

    /// <summary>
    /// 使用
    /// </summary>
    public abstract void onUse(AssetsObjectPool pool);

    public abstract void clear();

    public abstract void onDestroy();


}