using UnityEngine;

namespace UltimateMathsAdventure
{
    public sealed class Interactable : MonoBehaviour
    {
        [SerializeField] private string displayName = "Community activity";
        [TextArea, SerializeField] private string description = "Explore, observe and solve a practical maths challenge.";
        [TextArea, SerializeField] private string challenge = "Count the items and explain your calculation.";
        [SerializeField] private int expectedIntegerAnswer = 24;
        private bool completed;
        public bool Completed => completed;
        public string DisplayName => displayName;
        public string Challenge => challenge;

        public string Interact()
        {
            return completed
                ? displayName + "\nYou have already completed this activity. You can revisit it at any time."
                : displayName + "\n" + description + "\nChallenge: " + challenge;
        }

        public bool TrySubmitAnswer(string answer, out string feedback)
        {
            if (completed) { feedback = "This activity is already complete."; return true; }
            if (MathsValidator.IsCorrectIntegerAnswer(answer, expectedIntegerAnswer))
            {
                completed = true;
                feedback = "Correct! You multiplied the number of baskets by the oranges in each basket. Activity completed.";
                return true;
            }
            feedback = "Not quite. Try counting equal groups or multiplying the number of baskets by the oranges in each basket.";
            return false;
        }
    }
}
