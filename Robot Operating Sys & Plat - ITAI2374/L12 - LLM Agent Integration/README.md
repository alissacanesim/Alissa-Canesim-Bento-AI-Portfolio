# Lab 12 – LLM Agent Integration and Natural-Language Behavior

## Overview

This laboratory focused on integrating a large language model (LLM) agent with the SunFounder PiDog to support natural-language interaction, multimodal perception, and coordinated physical behavior.

## Activities Performed

- Tested wake-word activation using "Hey Buddy."
- Evaluated open-ended natural-language prompts.
- Observed context-aware conversational responses.
- Tested coordination between generated speech and expressive movements.
- Evaluated camera-based visual perception and verbal descriptions.
- Tested touch and ultrasonic sensor inputs as behavioral triggers.
- Troubleshot initial connection and servo initialization issues.

## Results

The group successfully demonstrated conversational AI and multimodal robotic interaction.

The PiDog responded to natural-language prompts, described visual information captured by its camera, and reacted to physical stimuli through contextual verbal responses and coordinated movements.

Video documentation is shared between Labs 11 and 12. Two recordings are available in Lab 11, while one recording is included in this directory to avoid duplicate media files.

## Reference Implementation

The `code/` directory contains the following official SunFounder Python reference implementation:

| File | Description |
| --- | --- |
| `14_voice_active_dog_gpt.py` | LLM-based voice interaction and coordinated robotic behavior. |

This reference implementation also supports the activities documented in Lab 11.

## Dependencies

- Raspberry Pi 5
- Raspberry Pi OS
- Python 3
- SunFounder PiDog library
- SunFounder Robot HAT library
- SunFounder Vilib library
- Speech recognition and text-to-speech components
- OpenAI API credentials
- Microphone, speaker, and camera module
- Internet connection

Additional supporting modules and configuration files must be available in the official SunFounder software environment.

## How to Run

Complete the hardware and software setup according to the official SunFounder documentation.

Configure the required speech processing components and API credentials locally.

Navigate to the official PiDog examples directory and execute:

    cd ~/pidog/examples
    sudo python3 14_voice_active_dog_gpt.py

Activate the configured voice assistant using its wake phrase.

Press Ctrl+C to stop the program.

API keys and private credentials are not included in this repository.

## Learning Outcomes

- Developed an understanding of LLM integration in robotic systems.
- Explored natural-language processing in human-robot interaction.
- Recognized how visual and physical sensory inputs support multimodal interaction.
- Understood the relationship between AI-generated responses and robotic actions.
- Gained familiarity with conversational AI agents and embodied intelligence.
- Recognized the importance of troubleshooting and system configuration.

## Code Attribution

The Python script included in this laboratory is an official SunFounder PiDog reference implementation selected based on the activities performed during the lab.

The laboratory activities were conducted collaboratively, with code execution performed by a group member.

The included script is provided for educational and technical reference and is not presented as original individual work.

The exact script version executed during the laboratory could not be independently verified.

Copyright belongs to the original authors. The source code is distributed under the GNU General Public License v2.0 (GPL-2.0).

## References

- [SunFounder PiDog Official Documentation](https://docs.sunfounder.com/projects/pidog/en/latest/)
- [SunFounder PiDog GitHub Repository](https://github.com/sunfounder/pidog)
- [Original Software License](https://github.com/sunfounder/pidog/blob/main/LICENSE)
