using System;
using ShineEngine;

using System;
using System.Collections.Generic;
using ShineEngine;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;


public class EffectUtils
{
    // private static SMap<string, object> urlEffectObjs = new SMap<string, object>();
    
    // private static void loadEffect(string url, Action over)
    // {
    //     AssetControl.loadVersionAsset(url, (b, s, arg3) =>
    //     {
    //         if (b)
    //         {
    //             urlEffectObjs.put(url, arg3);
    //             over?.Invoke();
    //         }
    //     });
    // }

    /// <summary>
    /// 播放特效
    /// </summary>
    /// <param name="url"></param>
    /// <param name="over"></param>
    public static void playEffect(string url, Action<object> over,Action<string, Action<bool, string, object>> loadEffect)
    {
        loadEffect(url, (b,s,o) =>
        {
            if (b)
            {
                // urlEffectObjs.put(url, o);
                // over?.Invoke(urlEffectObjs.get(url));
                over?.Invoke(o);
            }
            else
            {
                over?.Invoke(null);
            }
        });
        
        // if (!urlEffectObjs.contains(url))
        // {
        //     loadEffect(url, (b,s,o) =>
        //     {
        //         if (b)
        //         {
        //             urlEffectObjs.put(url, o);
        //             over?.Invoke(urlEffectObjs.get(url));
        //         }
        //         else
        //         {
        //             over?.Invoke(null);
        //         }
        //     });
        // }
        // else
        // {
        //     over?.Invoke(urlEffectObjs.get(url));
        // }
    }
    
}