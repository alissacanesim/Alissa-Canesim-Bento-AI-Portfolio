"""
PiDog Interactive Yoga Student - Final Exam Project
===================================================
Description:
    An interactive robotic yoga student that scans the room using computer
    vision (with an ultrasonic proximity fallback), verifies the instructor's
    identity via live speech recognition (with capacitive touch backup), and
    performs a guided yoga routine with 3-axis head breathing cycles, full-body
    poses, RGB LED feedback, and English voice responses.

Seeded Examples Built On:
    - PiDog locomotion, posture actions, and 3-axis head kinematics
    - Vilib camera initialization and face detection parameter polling
    - Dual-touch sensor, ultrasonic distance sensor, and microphone input

Independently Built Components:
    - Multi-stage state machine (Scanning -> Voice Role Verification -> Routine / Visitor)
    - Sensor fusion fallback (camera face detection + ultrasonic threshold)
    - Hybrid voice-and-touch command listener using SpeechRecognition + dual_touch backup
    - Custom mindful_breathing() controller synchronizing pitch oscillation and RGB breath mode
    - Pre-generated English TTS voice pipeline using gTTS and pygame.mixer
"""

import os
import time
import pygame
import speech_recognition as sr
from pidog import Pidog
from vilib import Vilib

# Initialize PiDog hardware, audio mixer, and speech recognizer
my_dog = Pidog()
pygame.mixer.init()
recognizer = sr.Recognizer()
recognizer.energy_threshold = 300
recognizer.dynamic_energy_threshold = True

AUDIO_DIR = "/home/user15/pidog_aluno/audios"
ULTRASONIC_BACKUP_CM = 40.0  # Backup trigger if classroom lighting affects camera


def speak(filename):
    """Play a pre-generated English voice line."""
    filepath = os.path.join(AUDIO_DIR, filename)
    if not os.path.exists(filepath):
        print(f"[Warning] Audio file not found: {filepath}")
        return
    pygame.mixer.music.load(filepath)
    pygame.mixer.music.play()
    while pygame.mixer.music.get_busy():
        time.sleep(0.05)


def listen_for_keywords(valid_keywords, prompt_label, allow_touch_backup=True):
    """
    Listen through PiDog's microphone for expected English keywords.
    Falls back to head touch if needed for classroom reliability.
    Returns the matched keyword string, or 'TOUCH_BACKUP' if head is touched.
    """
    print(f"\n[Mic] Listening for {prompt_label}: {valid_keywords}")
    print("      (Or touch anywhere on PiDog's head as backup)")

    with sr.Microphone() as source:
        recognizer.adjust_for_ambient_noise(source, duration=0.4)
        while True:
            # Check touch backup before listening window
            if allow_touch_backup and my_dog.dual_touch.read() != 'N':
                print("[Touch] Head touch backup triggered!")
                time.sleep(0.3)
                return "TOUCH_BACKUP"

            try:
                audio = recognizer.listen(source, timeout=2.5, phrase_time_limit=4.0)
                spoken_text = recognizer.recognize_google(audio, language="en-US").lower()
                print(f"[Mic] Heard: '{spoken_text}'")

                for kw in valid_keywords:
                    if kw in spoken_text:
                        print(f"[Mic] Matched keyword: '{kw}'")
                        return kw
            except sr.WaitTimeoutError:
                pass
            except sr.UnknownValueError:
                print("[Mic] Could not understand audio, listening again...")
            except sr.RequestError as err:
                print(f"[Mic] Speech service error ({err}); use head touch backup.")
                time.sleep(0.5)


def wait_for_person():
    """Scan the room using camera face detection (with ultrasonic sensor fallback)."""
    print("\n[Vision] Scanning for a human face...")
    my_dog.rgb_strip.set_mode('breath', 'white', bps=0.4)
    my_dog.do_action('lie', speed=20)
    my_dog.head_move([[0, 0, 20]], speed=15)
    my_dog.wait_all_done()

    scan_angles = [-25, 0, 25, 0]
    angle_index = 0

    while True:
        faces_detected = Vilib.detect_obj_parameter.get('human_n', 0)
        distance = my_dog.read_distance()
        print(f"\r[Vision] Faces: {faces_detected} | Ultrasonic: {distance:.1f} cm   ", end="", flush=True)

        if faces_detected > 0:
            print(f"\n[Vision] Face detected! (count={faces_detected})")
            my_dog.head_move([[0, 0, 15]], speed=20)
            my_dog.wait_all_done()
            return

        if 0 < distance < ULTRASONIC_BACKUP_CM:
            print(f"\n[Sensor] Close presence detected ({distance:.1f} cm)!")
            my_dog.head_move([[0, 0, 15]], speed=20)
            my_dog.wait_all_done()
            return

        yaw = scan_angles[angle_index % len(scan_angles)]
        my_dog.head_move([[yaw, 0, 20]], speed=12)
        my_dog.wait_all_done()
        angle_index += 1
        time.sleep(0.4)


def verify_instructor():
    """
    Ask if the detected person is the yoga instructor and listen to their answer.
    - Instructor keywords ('yes', 'instructor', 'i am') -> returns True
    - Visitor keywords    ('no', 'visitor', 'guest')    -> returns False
    """
    my_dog.rgb_strip.set_mode('breath', 'blue', bps=0.5)
    my_dog.do_action('sit', speed=18)
    my_dog.do_action('wag_tail', speed=35)
    my_dog.wait_all_done()

    speak("greeting_question.mp3")

    instructor_words = ["yes", "yeah", "instructor", "teacher", "i am"]
    visitor_words = ["no", "nope", "visitor", "guest", "just watching"]

    matched = listen_for_keywords(
        instructor_words + visitor_words,
        prompt_label="identity ('Yes, I am your instructor' / 'No, just a visitor')",
        allow_touch_backup=True
    )

    if matched in visitor_words:
        print("[Role] Visitor confirmed!")
        return False

    print("[Role] Instructor verified!")
    return True


def mindful_breathing(yaw=0, roll=0, pitch_base=0, led_color="green"):
    """Perform 3 slow breathing cycles while holding a yoga pose."""
    my_dog.rgb_strip.set_mode('breath', led_color, bps=0.4)
    for cycle in range(1, 4):
        print(f"  Breathing cycle {cycle}/3...")
        my_dog.head_move([[yaw, roll, pitch_base + 12]], speed=12)
        my_dog.wait_all_done()
        time.sleep(0.8)
        my_dog.head_move([[yaw, roll, pitch_base - 4]], speed=10)
        my_dog.wait_all_done()
        time.sleep(0.8)


def run_yoga_routine():
    """Execute the full voice-guided yoga class once the instructor is confirmed."""
    speak("resp_start.mp3")

    # 1. Right Neck Stretch
    listen_for_keywords(["right", "neck"], "Right neck stretch")
    speak("resp_right.mp3")
    my_dog.head_move([[-30, 15, 0]], speed=15)
    my_dog.wait_all_done()
    mindful_breathing(yaw=-30, roll=15, pitch_base=0, led_color="green")

    # 2. Left Neck Stretch
    listen_for_keywords(["left", "switch", "other"], "Left neck stretch")
    speak("resp_left.mp3")
    my_dog.head_move([[30, -15, 0]], speed=15)
    my_dog.wait_all_done()
    mindful_breathing(yaw=30, roll=-15, pitch_base=0, led_color="green")

    # Return head to center
    my_dog.head_move([[0, 0, 0]], speed=15)
    my_dog.wait_all_done()

    # 3. Downward Facing Dog
    listen_for_keywords(["dog", "downward", "stretch"], "Downward facing dog")
    speak("resp_dog.mp3")
    my_dog.do_action('stretch', speed=18)
    my_dog.wait_all_done()
    mindful_breathing(yaw=0, roll=0, pitch_base=-10, led_color="magenta")

    # 4. Three Push-Ups
    listen_for_keywords(["push", "three", "exercise"], "Three push-ups")
    my_dog.rgb_strip.set_mode('breath', 'yellow', bps=0.5)
    speak("resp_pushup.mp3")
    my_dog.do_action('stand', speed=20)
    my_dog.wait_all_done()
    for rep in range(1, 4):
        print(f"  Push-up {rep}/3...")
        my_dog.do_action('push_up', step_count=1, speed=25)
        my_dog.wait_all_done()
        time.sleep(0.8)

    # 5. Class Dismissal
    listen_for_keywords(["dismissed", "done", "finish", "good job", "namaste"], "Class dismissed")
    my_dog.rgb_strip.set_mode('breath', 'pink', bps=0.6)
    my_dog.do_action('sit', speed=18)
    my_dog.head_move([[0, 0, 0]], speed=15)
    my_dog.do_action('wag_tail', speed=45)
    my_dog.wait_all_done()
    speak("resp_end.mp3")
    time.sleep(1)


def main():
    print("=== PiDog Interactive Yoga Student Started ===")
    Vilib.camera_start(vflip=False, hflip=False)
    Vilib.display(local=False, web=True)
    Vilib.face_detect_switch(True)
    time.sleep(1.5)

    while True:
        wait_for_person()
        if verify_instructor():
            run_yoga_routine()
            break
        else:
            my_dog.rgb_strip.set_mode('breath', 'cyan', bps=0.4)
            speak("visitor_reply.mp3")
            my_dog.do_action('stretch', speed=18)
            my_dog.wait_all_done()
            time.sleep(4.0)


if __name__ == "__main__":
    try:
        main()
    except KeyboardInterrupt:
        print("\nExecution stopped by user.")
    finally:
        Vilib.face_detect_switch(False)
        Vilib.camera_close()
        my_dog.do_action('lie', speed=20)
        my_dog.wait_all_done()
        my_dog.rgb_strip.close()
        my_dog.close()
