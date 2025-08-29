using System.Collections;
using System.Collections.Generic;
using UnityEngine;

public class ExitPanel : MonoBehaviour
{
    public void SureClick()
    {
        Application.Quit();
    }

    public void CancleClick()
    {
        gameObject.SetActive(false);
    }

}
