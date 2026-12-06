from gtts import gTTS
import os

AUDIO_DIR = "/home/user15/pidog_aluno/audios"
os.makedirs(AUDIO_DIR, exist_ok=True)

responses = {
    "greeting_question.mp3": "Namaste! I see someone is here! Are you my yoga instructor today?",
    "visitor_reply.mp3": "Oh, hello visitor! Feel free to watch me warm up while I wait for my instructor.",
    "resp_start.mp3": "Woof! Ready for yoga class, instructor!",
    "resp_right.mp3": "Okay! Stretching to the right.",
    "resp_left.mp3": "Got it! Switching to the left.",
    "resp_dog.mp3": "My favorite pose! Downward facing dog.",
    "resp_pushup.mp3": "Three push-ups? Challenge accepted!",
    "resp_end.mp3": "That felt amazing! Thank you, instructor. Namaste!"
}

for filename, text in responses.items():
    filepath = os.path.join(AUDIO_DIR, filename)
    print(f"Generating {filepath}...")
    tts = gTTS(text=text, lang='en', slow=False)
    tts.save(filepath)

print("All English audio files updated successfully!")
