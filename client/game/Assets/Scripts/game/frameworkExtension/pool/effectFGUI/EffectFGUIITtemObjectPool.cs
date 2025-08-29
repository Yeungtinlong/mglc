using FairyGUI;
using ShineEngine;
using shineFgui;
using UnityEngine;

/// <summary>
/// 粒子特效池
/// </summary>
public class EffectFGUIItemObjectPool : AssetsObjectPool
{
    
    static IAssetsPoolObject createObject(string pkgName,string resName)
    {
        BaseItemModel itemFloatingText = UIPackage.CreateObject(pkgName,resName) as BaseItemModel;
        IAssetsPoolObject poolObject = itemFloatingText.logic as IAssetsPoolObject;
        return poolObject;
    }
    
    public EffectFGUIItemObjectPool(string pkgName,string resName) : base(() => createObject(pkgName,resName))
    {
    }
}