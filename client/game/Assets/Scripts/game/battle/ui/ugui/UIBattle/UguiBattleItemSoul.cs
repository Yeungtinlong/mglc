using DG.Tweening;
using UnityEngine;

public class UguiBattleItemSoul : MonoBehaviour
{
     [Tooltip("灵魂球数")] 
    public TMPro.TextMeshProUGUI numLb;

    private RectTransform rectTransform;
    private Animator _ani;

    public void checkAni()
    {
        if (_ani == null)
        {
            _ani = GetComponent<Animator>();
        }

        if (rectTransform == null)
        {
            rectTransform = gameObject.transform.parent.GetComponent<RectTransform>();
        }
    }

    public void show(Vector2 pos, int soulNum)
    {
        checkAni();
        
        rectTransform.gameObject.SetActive(true);
        rectTransform.position = pos;
        _ani.Play("soul_num");
    }

    public void onAniPlayOver()
    {
        BattleUIManager.instance.soulPool.backToPool(rectTransform.gameObject);
    }
}