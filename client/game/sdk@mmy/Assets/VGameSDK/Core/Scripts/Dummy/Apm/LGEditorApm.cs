#if UNITY_EDITOR
namespace ByteDance.Union
{
    public class LGEditorApm : LGAbsApm
    {
        public override void ReportException(string stackTrace)
        {
        }

        public override void TriggerCrash()
        {
        }

        public override void AddApmTags(string key, string value)
        {

        }
        
        public override void Dispose()
        {
        }
    }
}
#endif