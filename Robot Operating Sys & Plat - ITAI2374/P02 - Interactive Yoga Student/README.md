# PiDog Interactive Yoga Student

## Overview

The PiDog Interactive Yoga Student is an original robotics project developed for the final examination of the Robot Operating Systems & Platform course.

The project transforms the SunFounder PiDog into an interactive yoga student capable of detecting human presence, distinguishing between an instructor and a visitor through spoken responses, and participating in a guided yoga routine.

The system integrates computer vision, speech recognition, sensor-driven behavior, robotic motion, and audiovisual feedback.

## Key Features

- Camera-based face detection.
- Ultrasonic proximity detection as a visual detection fallback.
- English speech recognition and keyword-based interaction.
- Touch-based backup for voice commands.
- Instructor and visitor interaction logic.
- Guided yoga poses and breathing exercises.
- Three-axis head movement control.
- Pre-generated English voice responses.
- RGB LED feedback throughout the interaction.

## System Workflow

1. Scan the environment for human presence.
2. Detect a person through the camera or ultrasonic sensor.
3. Ask whether the person is the yoga instructor.
4. Process the spoken response or touch input.
5. Respond according to the identified role.
6. Execute the guided yoga routine when the instructor is confirmed.
7. Complete the session and safely shut down the robot.

## Yoga Routine

- Right neck stretch with three breathing cycles.
- Left neck stretch with three breathing cycles.
- Downward-facing dog with three breathing cycles.
- Three push-ups.
- Class dismissal and farewell.

## Seeded Examples

The project builds upon concepts and functionalities introduced through the official SunFounder PiDog examples:

- Robotic locomotion and predefined posture actions.
- Three-axis head movement.
- Camera initialization and face detection.
- Capacitive touch sensor interaction.
- Ultrasonic distance measurement.
- Microphone-based interaction.

## Independent Development

The independently developed components include:

- Multi-stage behavioral logic.
- Instructor and visitor interaction branches.
- Camera and ultrasonic detection fallback mechanism.
- Hybrid voice-and-touch command listener.
- Custom mindful breathing controller.
- Sequential yoga routine with coordinated movements.
- English audio generation and playback pipeline.
- Integration of robotic actions with RGB LED feedback.

## Source Code

| File | Description |
| --- | --- |
| `code/yoga_student.py` | Main program controlling robotic perception, interaction, and behavior. |
| `code/generate_student_audios.py` | Generates English voice responses using gTTS. |

The `audios/` directory contains the pre-generated MP3 files used during the interaction.

## Dependencies

### Hardware

- SunFounder PiDog
- Raspberry Pi 5
- Robot HAT
- Camera module
- Ultrasonic sensor
- Capacitive touch sensors
- Microphone and speaker
- RGB LED strip

### Software

- Raspberry Pi OS
- Python 3
- SunFounder PiDog library
- SunFounder Robot HAT library
- SunFounder Vilib library
- SpeechRecognition
- PyAudio
- pygame
- gTTS

An internet connection is required for Google Speech Recognition and audio generation through gTTS.

## How to Run

1. Complete the official SunFounder PiDog hardware and software setup.
2. Install the required Python dependencies.
3. Configure the AUDIO_DIR variable in both Python scripts to match the local audio directory.
4. Generate the audio files if they are not already available:

       python3 code/generate_student_audios.py

5. Execute the main program:

       sudo python3 code/yoga_student.py

6. Follow the robot's voice prompts to begin the yoga session.

Press Ctrl+C to interrupt execution.

## Limitations and Future Improvements

- Speech recognition depends on internet connectivity.
- Environmental noise may affect voice command recognition.
- Lighting conditions may affect face detection.
- Spoken responses are processed through predefined keywords rather than an LLM.
- The audio directory requires local path configuration.

Future improvements could include offline speech recognition, more flexible command interpretation, additional yoga routines, and improved configuration portability.

## Learning Outcomes

- Integrated multiple robotic sensors into a unified application.
- Developed state-based robotic behavior.
- Applied computer vision and speech recognition.
- Designed custom motion sequences.
- Implemented alternative interaction mechanisms.
- Combined software development with physical robotic systems.

## References

- [SunFounder PiDog Official Documentation](https://docs.sunfounder.com/projects/pidog/en/latest/)
- [SunFounder PiDog GitHub Repository](https://github.com/sunfounder/pidog)
