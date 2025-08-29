#if !NETCOREAPP

using System;
using BestHTTP.Forms;
using Newtonsoft.Json;

[Serializable]
public class SendChannelMessageRequest : BaseIMRequest
{
    public override string URL => "sendChannelMsg";

    public Guid websocketId;
    public string channel;
    public IMessage message;


    public SendChannelMessageRequest(IMessage message)
    {
        this.websocketId = message.websocketId;
        this.channel = message.channel;
        this.message = message;
    }

    public override void onAddField(HTTPUrlEncodedForm form)
    {
        form.AddField("websocketId", websocketId.ToString());
        form.AddField("channel", channel);
        form.AddField("uuid", GameC.gameLogin._config.data.roleid.ToString());
        form.AddField("message", JsonConvert.SerializeObject(message));
    }
}
#endif