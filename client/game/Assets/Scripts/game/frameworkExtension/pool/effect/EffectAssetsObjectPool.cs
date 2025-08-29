using ShineEngine;
using UnityEngine;

/// <summary>
/// 粒子特效池
/// </summary>
public class EffectAssetsObjectPool : AssetsObjectPool
{
    
    static EffectAssetsObject createObject(string resPath)
    {
        GameObject obj = GameObject.Instantiate(AssetControl.getVersionAsset(resPath) as GameObject) ;
        if (obj == null)
        {
            Ctrl.errorLog("[AssetsObjectPool.createObject] 生成对象失败，找不到已经加载好的资源 resPath:" + resPath);
            return null;
        }

        EffectAssetsObject poolObject = obj.GetComponent<EffectAssetsObject>();
        if (poolObject == null)
        {
            poolObject = obj.AddComponent<EffectAssetsObject>();
            // Ctrl.errorLog("[AssetsObjectPool.createObject] 找不到池对象组件 resID:" + LoadControl.getResourceNameByID(resID));
        }
        return poolObject;
    }
    
    public EffectAssetsObjectPool(string resName) : base(() => createObject(resName))
    {
    }

    public EffectAssetsObjectPool(string resName, int size) : base(resName, size)
    {
    }
}