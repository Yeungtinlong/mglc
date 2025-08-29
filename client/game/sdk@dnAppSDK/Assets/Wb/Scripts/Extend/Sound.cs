
#define USE_AUDIO_LISTENER

using System.Collections.Generic;
using UnityEngine;

namespace Wb.Extend
{
    internal class Sound
    {
        private const bool USE_AUDIO_LISTENER=true;
        static bool audioListennerPause = true;

        private static List<AudioSource> audioSources = new List<AudioSource>();
        public static void SoundMute()
        {
#if (USE_AUDIO_LISTENER)
            //保存打开广告前，音效状态
            Wb.CoreManager.Instance.Log("Sound","Sound 保存打开广告前，音效状态" );
            audioListennerPause = AudioListener.pause;
            AudioListener.pause = true;
#else
            Wb.CoreManager.Instance.Log("Sound","Sound else 保存打开广告前，音效状态" );
            audioSources.Clear();
            AudioSource[] arr = GameObject.FindObjectsOfType(typeof(AudioSource)) as AudioSource[];
            foreach (AudioSource ase in arr)
            {
                if (ase != null && !ase.mute)
                {
                    audioSources.Add(ase);
                    ase.mute = true;
                }
            }
#endif
        }

        public static void SoundOpen()
        {
#if (USE_AUDIO_LISTENER)
            //恢复打开广告前，音效状态
            Wb.CoreManager.Instance.Log("Sound","Sound 恢复打开广告前，音效状态");
            AudioListener.pause = audioListennerPause;
#else
             Wb.CoreManager.Instance.Log("Sound","Sound else 恢复打开广告前，音效状态");
            foreach (AudioSource ase in audioSources) if (ase != null) ase.mute = false;
#endif
        }

    public static void SoundStatus()
        {
#if (USE_AUDIO_LISTENER)
            //保存当前，音效状态
            Wb.CoreManager.Instance.Log("Sound","Sound 保存当前，音效状态");
            audioListennerPause = AudioListener.pause;
#else
            Wb.CoreManager.Instance.Log("Sound","Sound else 保存当前，音效状态");
            // foreach (AudioSource ase in audioSources) if (ase != null) ase.mute = false;
#endif
        }
    }
}
