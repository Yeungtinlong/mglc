#if !NETCOREAPP
using System;
using BestHTTP;
using BestHTTP.Forms;

[Serializable]
public abstract class BaseIMRequest
{
    private HTTPUrlEncodedForm form = new HTTPUrlEncodedForm();

    public abstract string URL { get; }

    public void send(string url, Action<string> complate = null, Action<string> error = null)
    {
        var request = new HTTPRequest(new Uri(url + URL), HTTPMethods.Post, ((originalRequest, response) =>
        {
            if (response != null && response.IsSuccess)
            {
                complate?.Invoke(response.DataAsText);
            }
            else
            {
                error?.Invoke(response?.DataAsText);
            }
        }));
        onAddField(form);
        request.SetForm(form);
        request.Send();
    }

    public abstract void onAddField(HTTPUrlEncodedForm form);
}
#endif