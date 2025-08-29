using ShineEngine;
using UnityEngine;

/// <summary>
/// 粒子特效池
/// </summary>
public class GameObjectAssetsObjectPool : AssetsObjectPool
{
    
    static GameObjectAssetsObject createObject(string resName)
    {
        GameObject obj = GameObject.Instantiate(AssetControl.getVersionAsset(resName) as GameObject) ;
        if (obj == null)
        {
            Ctrl.errorLog("[AssetsObjectPool.createObject] 生成对象失败，找不到已经加载好的资源 resName:" + resName);
            return null;
        }

        GameObjectAssetsObject poolObject = obj.GetComponent<GameObjectAssetsObject>();
        if (poolObject == null)
        {
            poolObject = obj.AddComponent<GameObjectAssetsObject>();
            // Ctrl.errorLog("[AssetsObjectPool.createObject] 找不到池对象组件 resID:" + LoadControl.getResourceNameByID(resID));
        }
        return poolObject;
    }
    
    public GameObjectAssetsObjectPool(string resName) : base(() => createObject(resName))
    {
    }

    public GameObjectAssetsObjectPool(string resName, int size) : base(resName, size)
    {
    }
}