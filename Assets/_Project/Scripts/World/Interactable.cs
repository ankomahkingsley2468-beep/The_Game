using UnityEngine;

namespace UltimateMathsAdventure
{
    public sealed class Interactable : MonoBehaviour
    {
        [SerializeField] private string displayName = "Community activity";
        [TextArea, SerializeField] private string description = "Explore, observe and solve a practical maths challenge.";
        [SerializeField] private string challenge = "Count the items and explain your calculation.";
        public string Interact()
        {
            return displayName + "\n" + description + "\nChallenge: " + challenge;
        }
    }
}
