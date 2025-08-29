#if !NETCOREAPP

using System;
using BestHTTP.Forms;

[Serializable]
public class OfflineMessageRequest : BaseIMRequest
{
    public override string URL => "offline";

    public Guid websocketId;

    public OfflineMessageRequest(Guid websocketId)
    {
        this.websocketId = websocketId;
    }

    public override void onAddField(HTTPUrlEncodedForm form)
    {
        form.AddField("websocketId", websocketId.ToString());
    }
}
#endif