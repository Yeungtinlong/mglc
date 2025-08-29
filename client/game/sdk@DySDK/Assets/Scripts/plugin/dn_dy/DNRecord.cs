using System;
using StarkSDKSpace;
using UnityEngine;
using UnityEngine.Scripting;
using Wb;

[Preserve]
public class DNRecord : IRecordSDK
{
    public void initSDK()
    {

    }

    public void startRecord(Action<ResultData> overFunc)
    {
        Debug.LogWarning("[DNRecord] 开始录制...");
        StarkSDK.API.GetStarkGameRecorder().StartRecord(true, 600, (() =>
        {
            Debug.LogWarning("[DNRecord] 录制开始了...");
            overFunc(new ResultData());
        }), ((code, msg) =>
        {
            Debug.LogWarning("[DNRecord] 录制错误 code:" + code + " msg:" + msg);
            var result = new ResultData();
            result.code = code;
            result.message = msg;
            overFunc(result);
        }), (path =>
        {
            Debug.LogWarning("[DNRecord] 录制超时 path:" + path);
            var result = new ResultData();
            result.code = -1;
            result.message = "请求超时，请稍后再试";
            overFunc(result);
        }));
    }

    public int getRecordVideoState()
    {
        var videoRecordState = StarkSDK.API.GetStarkGameRecorder().GetVideoRecordState();
        
        // /// <summary>录制开始中</summary>
        // RECORD_STARTING,
        // /// <summary>录制已开始</summary>
        // RECORD_STARTED,
        // /// <summary>录制暂停中</summary>
        // RECORD_PAUSING,
        // /// <summary>录制已暂停</summary>
        // RECORD_PAUSED,
        // /// <summary>录制停止中</summary>
        // RECORD_STOPING,
        // /// <summary>录制已停止</summary>
        // RECORD_STOPED,
        // /// <summary>录制结束</summary>
        // RECORD_COMPLETED,
        // /// <summary>录制错误</summary>
        // RECORD_ERROR,
        // /// <summary>录制的视频时长太短</summary>
        // RECORD_VIDEO_TOO_SHORT,
        
        Debug.LogWarning("[DNRecord] 录制状态：" + videoRecordState);
        return (int)videoRecordState;
    }

    public void stopRecord(Action<ResultData> overFunc)
    {
        Debug.LogWarning("[DNRecord] 停止录制...");
        StarkSDK.API.GetStarkGameRecorder().StopRecord(((string videoPath) =>
        {
            Debug.LogWarning("[DNRecord] 完成录制 videoPath:" + videoPath);
            overFunc(new ResultData());
        }), ((code, msg) =>
        {
            Debug.LogWarning("[DNRecord] 录制错误 code:" + code + " msg:" + msg);
            var result = new ResultData();
            result.code = code;
            result.message = msg;
            overFunc(result);
        }));
    }

    /// <summary>
    /// 分享
    /// </summary>
    /// <param name="sucess"></param>
    /// <param name="fail"></param>
    public void shareVideo(Action sucess,Action<string> fail)
    {
        Debug.LogWarning("[DNRecord] 请求分享...");
        StarkSDK.API.GetStarkGameRecorder().ShareVideo((result =>
        {
            Debug.LogWarning("[DNRecord] 分享成功...");
            sucess?.Invoke();
        }),(msg =>
        {
            Debug.LogWarning("[DNRecord] 分享失败 msg:" + msg);
            fail?.Invoke(msg);   
        }),(() =>
        {
            Debug.LogWarning("[DNRecord] 取消分享");
            fail?.Invoke("取消分享");   
        }));
    }
}