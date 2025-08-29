#if !NETCOREAPP

using System;
using BestHTTP.Forms;

[Serializable]
public class GetMessageListRequest : BaseIMRequest
{
    public override string URL => "getMsgList";
    
    public string channel;

    public GetMessageListRequest(string channel)
    {
        this.channel = channel;
    }

    public override void onAddField(HTTPUrlEncodedForm form)
    {
        form.AddField("channel", channel);
    }
}
#endif