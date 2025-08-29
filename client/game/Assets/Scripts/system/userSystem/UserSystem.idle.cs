
using ShineEngine;

public partial class UserSystem
{
   /// <summary>
   /// 巡逻
   /// </summary>
   /// <param name="evt"></param>
   [BindSysEvent]
   private void onIdle(EventIdleData evt)
   {
      if (evt.isReceiveType())
      {
         UserSystemUtils.idleReceive(evt);
      }
      else if (evt.isFastReceiveType())
      {
         UserSystemUtils.idleFastReceive(evt);
      }
   }
}