using System;
using ShineEngine;
using UnityEngine;

/// <summary>
/// 资源对象池
/// </summary>
public class AssetsObjectPool : ObjectPool<IAssetsPoolObject>
{
    
    static IAssetsPoolObject createObject(string resName)
    {
        GameObject obj = GameObject.Instantiate(AssetControl.getVersionAsset(resName) as GameObject);
        if (obj == null)
        {
            Ctrl.errorLog("[AssetsObjectPool.createObject] 生成对象失败，找不到已经加载好的资源 resName:" + resName);
            return null;
        }

        IAssetsPoolObject poolObject = obj.GetComponent<IAssetsPoolObject>();
        if (poolObject == null)
        {
            Ctrl.errorLog("[AssetsObjectPool.createObject] 找不到池对象组件 resName:" + resName);
        }

        return poolObject;
    }
    
    protected virtual void releaseObject(IAssetsPoolObject obj)
    {
        obj.onDestroy();
    }

    public AssetsObjectPool(string resName):base(() => createObject(resName))
    {
        setReleaseFunc(releaseObject);
    }
    
    public AssetsObjectPool(Func<IAssetsPoolObject> createFunc):base(createFunc)
    {
        setReleaseFunc(releaseObject);
    }

    public AssetsObjectPool(string resName, int size) : base(() => createObject(resName), size)
    {
        setReleaseFunc(releaseObject);
    }

    public override IAssetsPoolObject getOne()
    {
        IAssetsPoolObject obj = base.getOne();
        obj.onUse(this);
        return obj;
    }

    public void dispose()
    {
        clear();
        _enable = true;
    }
}