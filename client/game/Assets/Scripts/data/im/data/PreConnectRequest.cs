#if !NETCOREAPP

using System;
using BestHTTP.Forms;

[Serializable]
public class PreConnectRequest : BaseIMRequest
{
    public override string URL => "preConnect";

    public Guid websocketId;

    public PreConnectRequest(Guid websocketId)
    {
        this.websocketId = websocketId;
    }

    public override void onAddField(HTTPUrlEncodedForm form)
    {
        form.AddField("websocketId", websocketId.ToString());
    }
}
#endif