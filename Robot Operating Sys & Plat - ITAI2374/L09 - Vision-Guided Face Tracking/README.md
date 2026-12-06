# Lab 09 – Vision-Guided Behavior: Face Tracking

## Overview

This laboratory focused on integrating real-time face detection with the SunFounder PiDog's head movement and posture control through camera-based perception.

## Activities Performed

- Configured the camera and face-tracking system.
- Troubleshot initial configuration and detection issues.
- Monitored the live camera feed through a laptop.
- Tested real-time face detection and tracking.
- Evaluated head movement and posture adjustments in response to human movement.

## Results

After troubleshooting and configuration adjustments, the group successfully demonstrated real-time face tracking. The PiDog detected a human face and adjusted its head position in response to movement.

Video documentation demonstrates the live camera feed and the robot's tracking behavior.

## Reference Implementation

The `code/` directory contains the following official SunFounder Python example:

| File | Description |
| --- | --- |
| `7_face_track.py` | Real-time face detection, visual tracking, and coordinated head movement. |

## Dependencies

- Raspberry Pi 5
- Raspberry Pi OS
- Python 3
- SunFounder PiDog library
- SunFounder Robot HAT library
- SunFounder Vilib library
- PiDog camera module
- `preset_actions.py` supporting module

The reference script requires the `preset_actions.py` module, which provides the `bark` function. This supporting module is not included in this repository and must be available in the official SunFounder example environment.

## How to Run

Complete the hardware and software setup according to the official SunFounder documentation.

Ensure that all required libraries and supporting modules are available. Navigate to the official PiDog examples directory and execute:

    cd ~/pidog/examples
    sudo python3 7_face_track.py

To access the live camera feed, open the following address in a browser connected to the same network:

    http://<PiDog-IP>:9000/mjpg

Press Ctrl+C to stop the program.

## Learning Outcomes

- Developed an understanding of real-time face detection and tracking.
- Recognized how computer vision integrates with servo control.
- Gained practical experience in troubleshooting vision-guided robotic behavior.
- Understood the relationship between visual feedback and responsive robotic movement.

## Code Attribution

The Python script included in this laboratory is an official SunFounder PiDog reference implementation selected based on the activities performed during the lab.

The laboratory activities were conducted collaboratively, with code execution performed by a group member. The included script is provided for educational and technical reference and is not presented as original individual work.

The exact script version executed during the laboratory could not be independently verified.

Copyright belongs to the original authors. The source code is distributed under the GNU General Public License v2.0 (GPL-2.0).

## References

- [SunFounder PiDog Official Documentation](https://docs.sunfounder.com/projects/pidog/en/latest/)
- [Face Tracking Tutorial](https://docs.sunfounder.com/projects/pidog/en/latest/python/py_7_face_track.html)
- [SunFounder PiDog GitHub Repository](https://github.com/sunfounder/pidog)
- [Original Software License](https://github.com/sunfounder/pidog/blob/main/LICENSE)
