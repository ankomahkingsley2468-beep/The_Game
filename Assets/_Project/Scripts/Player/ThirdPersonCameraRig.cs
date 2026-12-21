using UnityEngine;

namespace UltimateMathsAdventure
{
    public sealed class ThirdPersonCameraRig : MonoBehaviour
    {
        [SerializeField] private Transform target;
        [SerializeField] private Vector3 offset = new Vector3(0f, 3.6f, -6.2f);
        [SerializeField] private float followSharpness = 8f;
        [SerializeField] private float lookHeight = 1.25f;
        private float yaw;
        public void SetTarget(Transform value) { target = value; if (target != null) yaw = target.eulerAngles.y; }

        private void LateUpdate()
        {
            if (target == null) return;
            if (Input.GetMouseButton(1)) yaw += Input.GetAxis("Mouse X") * 3f;
            if (Input.touchCount == 1)
            {
                Touch t = Input.GetTouch(0);
                if (t.phase == TouchPhase.Moved && t.position.x > Screen.width * 0.38f) yaw += t.deltaPosition.x * 0.12f;
            }
            Quaternion rotation = Quaternion.Euler(14f, yaw, 0f);
            Vector3 desired = target.position + rotation * offset;
            transform.position = Vector3.Lerp(transform.position, desired, 1f - Mathf.Exp(-followSharpness * Time.deltaTime));
            transform.rotation = Quaternion.LookRotation(target.position + Vector3.up * lookHeight - transform.position, Vector3.up);
        }
    }
}
