using UnityEngine;

namespace UltimateMathsAdventure
{
    [RequireComponent(typeof(CharacterController))]
    public sealed class ThirdPersonPlayerController : MonoBehaviour
    {
        [SerializeField] private Transform cameraTransform;
        [SerializeField] private float walkSpeed = 4.2f;
        [SerializeField] private float runSpeed = 6.2f;
        [SerializeField] private float turnSpeed = 540f;
        [SerializeField] private float gravity = -22f;
        [SerializeField] private float jumpHeight = 1.1f;
        private CharacterController controller;
        private Vector3 verticalVelocity;
        private Vector2 touchMove;
        private bool jumpRequested;
        private bool runHeld;
        private Interactable activeChallenge;
        private string answerInput = "";
        public string StatusMessage { get; private set; } = "Welcome to Asempa District. Explore and meet the community.";

        private void Awake()
        {
            controller = GetComponent<CharacterController>();
            if (cameraTransform == null && Camera.main != null) cameraTransform = Camera.main.transform;
        }

        private void Start()
        {
            if (LocalSaveService.TryLoad(out LocalGameSave save))
            {
                controller.enabled = false;
                transform.position = new Vector3(save.playerX, save.playerY, save.playerZ);
                controller.enabled = true;
                StatusMessage = "Welcome back, " + save.profileName + ". Your local progress was restored.";
            }
        }

        private void Update()
        {
            Vector2 input = new Vector2(Input.GetAxisRaw("Horizontal"), Input.GetAxisRaw("Vertical"));
            if (input.sqrMagnitude < 0.01f) input = touchMove;
            input = Vector2.ClampMagnitude(input, 1f);

            Vector3 forward = cameraTransform != null ? Vector3.ProjectOnPlane(cameraTransform.forward, Vector3.up).normalized : Vector3.forward;
            Vector3 right = cameraTransform != null ? Vector3.ProjectOnPlane(cameraTransform.right, Vector3.up).normalized : Vector3.right;
            Vector3 move = forward * input.y + right * input.x;

            if (move.sqrMagnitude > 0.001f)
            {
                Quaternion target = Quaternion.LookRotation(move.normalized, Vector3.up);
                transform.rotation = Quaternion.RotateTowards(transform.rotation, target, turnSpeed * Time.deltaTime);
            }

            float speed = (runHeld || Input.GetKey(KeyCode.LeftShift)) ? runSpeed : walkSpeed;
            controller.Move(move * speed * Time.deltaTime);

            if (controller.isGrounded && verticalVelocity.y < 0f) verticalVelocity.y = -2f;
            if ((jumpRequested || Input.GetButtonDown("Jump")) && controller.isGrounded)
                verticalVelocity.y = Mathf.Sqrt(jumpHeight * -2f * gravity);
            jumpRequested = false;
            verticalVelocity.y += gravity * Time.deltaTime;
            controller.Move(verticalVelocity * Time.deltaTime);

            if (Input.GetKeyDown(KeyCode.E)) Interact();
        }

        public void SetTouchMove(Vector2 value) => touchMove = Vector2.ClampMagnitude(value, 1f);
        public void RequestJump() => jumpRequested = true;
        public void SetRun(bool value) => runHeld = value;

        public void Interact()
        {
            Vector3 origin = transform.position + Vector3.up * 1.35f;
            if (Physics.SphereCast(origin, 0.35f, transform.forward, out RaycastHit hit, 2.6f))
            {
                Interactable item = hit.collider.GetComponentInParent<Interactable>();
                if (item != null)
                {
                    activeChallenge = item;
                    answerInput = "";
                    StatusMessage = item.Interact();
                }
                else StatusMessage = "There is nothing to interact with here.";
            }
            else StatusMessage = "Move closer to a person or activity to interact.";
        }

        private void OnGUI()
        {
            const int w = 74, h = 58, margin = 18;
            float bottom = Screen.height - h - margin;
            Vector2 pressed = Vector2.zero;
            if (GUI.RepeatButton(new Rect(margin + w, bottom - h - 8, w, h), "▲")) pressed.y += 1;
            if (GUI.RepeatButton(new Rect(margin + w, bottom + 2, w, h), "▼")) pressed.y -= 1;
            if (GUI.RepeatButton(new Rect(margin, bottom, w, h), "◀")) pressed.x -= 1;
            if (GUI.RepeatButton(new Rect(margin + 2*w, bottom, w, h), "▶")) pressed.x += 1;
            SetTouchMove(pressed);
            if (GUI.Button(new Rect(Screen.width - 190, Screen.height - 84, 82, 58), "JUMP")) RequestJump();
            if (GUI.Button(new Rect(Screen.width - 100, Screen.height - 84, 82, 58), "TALK")) Interact();
            if (GUI.Button(new Rect(Screen.width - 190, 12, 82, 42), "SAVE"))
            {
                LocalSaveService.Save(transform, "Learner");
                StatusMessage = "Progress saved on this device.";
            }
            GUI.Box(new Rect(12, 12, Mathf.Min(Screen.width - 24, 520), 58), StatusMessage);
            if (activeChallenge != null && !activeChallenge.Completed)
            {
                float panelWidth = Mathf.Min(430, Screen.width - 32);
                Rect panel = new Rect((Screen.width - panelWidth) * 0.5f, Screen.height * 0.25f, panelWidth, 190);
                GUI.Box(panel, activeChallenge.DisplayName);
                GUI.Label(new Rect(panel.x + 12, panel.y + 34, panel.width - 24, 62), activeChallenge.Challenge);
                answerInput = GUI.TextField(new Rect(panel.x + 12, panel.y + 102, panel.width - 24, 32), answerInput);
                if (GUI.Button(new Rect(panel.x + 12, panel.y + 142, panel.width - 24, 36), "CHECK ANSWER"))
                {
                    bool correct = activeChallenge.TrySubmitAnswer(answerInput, out string feedback);
                    StatusMessage = feedback;
                    if (correct) activeChallenge = null;
                }
            }
        }
    }
}
