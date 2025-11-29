using UnityEngine;

public class StationUI : MonoBehaviour
{
    private void Update()
    {
        if (BattleManager.instance == null)
        {
            return;
        }
        
        if (BattleManager.instance.isMain())
        {
            transform.position = new Vector2(transform.position.x, ConstantUtils.mainStationPosY);
        }
        else if (BattleManager.instance.isBattle())
        { 
            transform.position = new Vector2(transform.position.x, DYBattleData.shareData().stationPosY);    
        }
    }
}