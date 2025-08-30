using UnityEngine;

public class BattleManager : MonoBehaviour
{
    public BattleManager instance
    {
        get;
        private set;
    }

    public void Awake()
    {
        instance = this;
    }

    public void Start()
    {
        
    }

    public void Update()
    {
        
    }
}