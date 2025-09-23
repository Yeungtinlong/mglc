using UnityEngine;

/// <summary>
/// 技能
/// </summary>
public class SkillUI : MonoBehaviour
{
    private Animator _ani;

    private void Awake()
    {
        _ani = GetComponent<Animator>();
    }

    
}