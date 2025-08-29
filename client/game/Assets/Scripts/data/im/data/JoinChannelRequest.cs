#if !NETCOREAPP

using System;
using BestHTTP.Forms;

[Serializable]
public class JoinChannelRequest : BaseIMRequest
{
    public Guid websocketId;
    public string channel;
    public override string URL => "joinChannel";

    public JoinChannelRequest(Guid websocketId, string channel)
    {
        this.websocketId = websocketId;
        this.channel = channel;
    }

    public override void onAddField(HTTPUrlEncodedForm form)
    {
        form.AddField("websocketId", websocketId.ToString());
        form.AddField("channel", channel);
    }
}
#endif