using UnityEngine;

namespace UltimateMathsAdventure
{
    /// <summary>Low-cost schedule-driven NPC placeholder. Distant agents must be represented by data, not active GameObjects.</summary>
    public sealed class NpcScheduleAgent : MonoBehaviour
    {
        [SerializeField] private string npcId;
        [SerializeField] private string npcName;
        [SerializeField] private Vector3 homePosition;
        [SerializeField] private Vector3 workPosition;
        [SerializeField] private float workStartHour = 8f;
        [SerializeField] private float workEndHour = 17f;
        [SerializeField] private float moveSpeed = 1.5f;
        private Vector3 destination;
        private string currentState = "AtHome";
        public string NpcId => npcId;
        public string NpcName => npcName;
        public string CurrentState => currentState;

        public void Configure(string id, string name, Vector3 home, Vector3 work, float start, float end)
        {
            npcId=id; npcName=name; homePosition=home; workPosition=work; workStartHour=start; workEndHour=end;
            transform.position=home; destination=home;
        }

        private void Update()
        {
            float hour = WorldClock.Instance != null ? WorldClock.Instance.Hour : 8f;
            bool working = hour >= workStartHour && hour < workEndHour;
            destination = working ? workPosition : homePosition;
            currentState = working ? "WorkingOrCommuting" : "AtHomeOrReturning";
            Vector3 flat = destination - transform.position; flat.y = 0f;
            if (flat.sqrMagnitude > 0.08f)
            {
                Vector3 step = flat.normalized;
                transform.rotation = Quaternion.Slerp(transform.rotation, Quaternion.LookRotation(step), Time.deltaTime * 4f);
                transform.position = Vector3.MoveTowards(transform.position, destination, moveSpeed * Time.deltaTime);
            }
        }
    }
}
