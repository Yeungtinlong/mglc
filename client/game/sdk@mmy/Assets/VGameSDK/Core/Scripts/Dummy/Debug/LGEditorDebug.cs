#if UNITY_EDITOR
namespace ByteDance.Union
{
    public class LGEditorDebug : LGAbsDebug
    {
        public override void ShowSdkVersion()
        {
        }

        public override string GetSDKVersion()
        {
            return string.Empty;
        }

        public override void PlayBackgroundMusic()
        {
        }

        public override void StopBackgroundMusic()
        {
        }
    }
}
#endif