using ShineEngine;
using UnityEngine;

/// <summary>
/// 粒子特效池
/// </summary>
public class EffectSpineAssetsObjectPool : AssetsObjectPool
{
    
    static EffectSpineAssetsObject createObject(string resPath)
    {
        GameObject obj = GameObject.Instantiate(AssetControl.getVersionAsset(resPath) as GameObject) ;
        if (obj == null)
        {
            Ctrl.errorLog("[AssetsObjectPool.createObject] 生成对象失败，找不到已经加载好的资源 resName:" + resPath);
            return null;
        }

        EffectSpineAssetsObject poolObject = obj.GetComponent<EffectSpineAssetsObject>();
        if (poolObject == null)
        {
            poolObject = obj.AddComponent<EffectSpineAssetsObject>();
            // Ctrl.errorLog("[AssetsObjectPool.createObject] 找不到池对象组件 resID:" + LoadControl.getResourceNameByID(resID));
        }
        return poolObject;
    }
    
    public EffectSpineAssetsObjectPool(string resName) : base(() => createObject(resName))
    {
    }

    public EffectSpineAssetsObjectPool(string resName, int size) : base(resName, size)
    {
    }
}