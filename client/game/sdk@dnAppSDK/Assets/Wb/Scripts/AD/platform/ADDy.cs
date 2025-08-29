#if DY_MINI_GAME

using System;
using UnityEngine;
using StarkSDKSpace;
using StarkSDKSpace.UNBridgeLib.LitJson;
using System.Collections.Generic;

namespace Wb
{
    public class ADDy : ADBase
    {
        public override void init()
        {
        }

        public override void OpenAd(string pos)
        {
        }

        public override bool IsAdReady(string pos)
        {
            return true;
        }

        public override void CloseAd(string adName)
        {
        }

        public override bool IsAdBeOpenInLevel(string pos, int level)
        {
            return false;
        }
    }
}

#endif
