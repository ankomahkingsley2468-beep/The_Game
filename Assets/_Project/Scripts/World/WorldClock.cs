using UnityEngine;

namespace UltimateMathsAdventure
{
    /// <summary>Deterministic 48-minute game day. Simulation time is independent of render frame rate.</summary>
    public sealed class WorldClock : MonoBehaviour
    {
        public static WorldClock Instance { get; private set; }
        [SerializeField, Min(1f)] private float realSecondsPerGameDay = 2880f;
        [SerializeField] private float startingHour = 7f;
        private float elapsedRealSeconds;
        public float Hour => Mathf.Repeat(startingHour + elapsedRealSeconds / realSecondsPerGameDay * 24f, 24f);
        public int MinuteOfDay => Mathf.FloorToInt(Hour * 60f);

        private void Awake()
        {
            if (Instance != null && Instance != this) { Destroy(gameObject); return; }
            Instance = this;
        }
        private void Update() => elapsedRealSeconds += Time.deltaTime;
        public void SetTimeForTests(float hour) { startingHour = Mathf.Repeat(hour, 24f); elapsedRealSeconds = 0f; }
    }
}
