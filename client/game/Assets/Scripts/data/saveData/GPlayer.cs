using System.Diagnostics;
using ShineEngine;

public class GArchiveInfo
{
    /// <summary>
    /// 当日已经恢复次数
    /// </summary>
    public int times = 0;

    /// <summary>
    /// 上传存档时间
    /// </summary>
    public long lastSaveUploadTime = 0;
}

public class GPlayer : Player
{
    public static PlayerData data;

    public override PlayerBaseSaveData getData()
    {
        return data;
    }
    
    public override void setData(PlayerBaseSaveData data)
    {
        GPlayer.data = (PlayerData)data;
    }

    public override void preConstruct()
    {
    }

    public override void construct()
    {
    }


    public override void init()
    {
    }

    public override void initNewPlayer()
    {
        data = new PlayerData();
    }

    public override byte[] getPlayerData()
    {
        if (data != null)
        {
            return onEncryptData<PlayerData>(data);
        }

        return null;
    }

    public override void setPlayerData(byte[] bytes)
    {
        if (bytes != null)
        {
            data = onDencryptData<PlayerData>(bytes);
        }
    }
    
    /// <summary>
    /// 获取存档描述信息(默认构建)
    /// </summary>
    /// <returns></returns>
    public override object createArchiveInfo()
    {
        return new GArchiveInfo()
        {
            times = 0,
            lastSaveUploadTime = data.user.timeData.curServerTime,
        };
    }
    
}