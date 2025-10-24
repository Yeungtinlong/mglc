using ShineEngine;
using UnityEngine;
using UnityEngine.UI;

public class UguiBattleItemNewMonster : MonoBehaviour
{
    [Tooltip("新图标")]
    public Image newImg;
    
    [Tooltip("怪物图片")]
    public Image monsterImg;

    // 怪物Id
    [HideInInspector]
    public int monsterId;
    
    public void setItemData(int monsterId)
    {
        this.monsterId = monsterId;
        var modelConfig = GModelConfig.getG(GMonsterConfig.getG(monsterId).model);
        AssetControl.loadVersionAsset(modelConfig.icon1, (isSuccess, errorInfo, obj) =>
        {
            if (!isSuccess || obj == null)
            {
                return;
            }
            Texture2D texture = (Texture2D)obj;
            Sprite sprite = Sprite.Create(texture, new Rect(0, 0, texture.width, texture.height), new Vector2(0.5f, 0.5f));
            monsterImg.sprite = sprite;
        });
    }

    public void onClick()
    {
        DYBattleData.shareData().newMonsterId = monsterId;
        BattleManager.instance.scene2BattleAction?.Invoke(new Scene2BattleParam()
        {
            type = Scene2BattleType.helperState,
            helperState = EnumSysBattleState.showNewMonster,
        });
    }
}