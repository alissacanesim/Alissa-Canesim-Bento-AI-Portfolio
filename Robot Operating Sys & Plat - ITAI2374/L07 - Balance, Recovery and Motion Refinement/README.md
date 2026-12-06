# Lab 07 – Balance, Recovery, and Motion Refinement

## Overview

This laboratory focused on evaluating the SunFounder PiDog's posture, dynamic balance, motion coordination, and recovery responses to external physical disturbances using official SunFounder examples.

## Activities Performed

- Calibrated the robot's baseline posture.
- Tested transitions between standing, sitting, and crouching.
- Evaluated balance under external physical disturbances.
- Observed weight transfers and walking sequences.
- Tested off-ground, tilt, and recovery responses.
- Evaluated servo coordination and motion stability across different surfaces.

## Results

The group observed the PiDog's ability to adjust its posture and recover stability following physical disturbances. The tests demonstrated the relationship between sensor feedback, servo coordination, and robotic motion.

Six video recordings document posture transitions, balance testing, and motion refinement activities.

## Reference Implementations

The `code/` directory contains official SunFounder Python examples related to the laboratory activities:

| File | Description |
| --- | --- |
| `10_balance.py` | IMU-based balance and motion control. |
| `6_be_picked_up.py` | Detection and response when the robot is lifted. |
| `11_keyboard_control.py` | Interactive keyboard-based motion and posture control. |
| `curses_utils.py` | Supporting module for keyboard-based interaction. |

## Dependencies

- Raspberry Pi 5
- Raspberry Pi OS
- Python 3
- SunFounder PiDog library
- SunFounder Robot HAT library
- Properly assembled and calibrated PiDog

## How to Run

After completing the hardware and software setup according to the official SunFounder documentation, navigate to the `code/` directory on the Raspberry Pi and execute the desired script:

    sudo python3 10_balance.py

    sudo python3 6_be_picked_up.py

    sudo python3 11_keyboard_control.py

Run each example separately and ensure that the robot has sufficient space for safe movement.

## Learning Outcomes

- Developed an understanding of IMU-based motion feedback.
- Recognized the relationship between sensor feedback and servo coordination.
- Observed the effects of physical disturbances on robotic stability.
- Gained familiarity with balance and recovery mechanisms in quadruped robots.
- Understood the importance of calibration for coordinated robotic movement.

## Code Attribution

The Python scripts included in this laboratory are official SunFounder PiDog reference implementations selected based on the activities performed during the lab.

The laboratory activities were conducted collaboratively, with code execution performed by a group member. The included scripts are provided for educational and technical reference and are not presented as original individual work.

The exact scripts and versions executed during the laboratory could not be independently verified.

Copyright belongs to the original authors. The source code is distributed under the GNU General Public License v2.0 (GPL-2.0).

## References

- [SunFounder PiDog Official Documentation](https://docs.sunfounder.com/projects/pidog/en/latest/)
- [SunFounder PiDog GitHub Repository](https://github.com/sunfounder/pidog)
- [Original Software License](https://github.com/sunfounder/pidog/blob/main/LICENSE)
