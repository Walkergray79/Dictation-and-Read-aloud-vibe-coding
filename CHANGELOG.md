# Changelog

The version number is shown in the tray icon's tooltip and in **About** in the tray menu. About also copies the details to the clipboard, ready to paste into an email or chat.

## 1.14.1
- **Fixed: read-aloud (F10) said "Nothing selected" even when text was highlighted**, and **pasting mode didn't paste**. This was a bug in 1.14.0: the new typing code changed a Windows function that the keyboard library also uses for Ctrl+C and Ctrl+V. The typing code now has its own private copy. When the copy failed, read-aloud fell back to whatever was already on the clipboard, which is why it sometimes read the wrong text.
- Read-aloud now tries Ctrl+C a second time if the app didn't copy on the first, and logs which window copied nothing.
- **Speed test in Options:** a new **Speed test** tab with **Run speed test** / **Stop** / **Copy results**. Results appear live in the tab, with no console window needed. It uses the already-loaded voice, and dictation keeps working (slower) while it runs. `run_benchmark.bat` still works too.

## 1.14.0
- **Bigger, more accurate dictation models:** *More accurate (`medium.en`)* and *Best (`large-v3-turbo`)* join Fast and Accurate in **Options → General → Dictation model**. Each downloads once.
- **Uses an NVIDIA graphics card automatically.** New **Processor for dictation** setting: *Auto* (GPU if there is one, otherwise CPU) or *CPU only*. A line underneath shows what it's actually running on.
  - **Install GPU support** button: a one-time ~1 GB download of NVIDIA's CUDA libraries into the app's own Python. No admin rights, no system-wide CUDA install.
  - The GPU is tested at startup (one second of silence). If it fails, or doesn't answer within 90 seconds, the app uses the CPU instead of hanging.
  - The GPU uses 8-bit maths (`int8_float16`) first: about 4× faster than 16-bit on GTX 16xx cards, about the same on RTX cards, and half the graphics memory.
  - Measured on a GTX 1660 Ti laptop with `large-v3-turbo`: ~1.2 s per dictation on the GPU, against ~20 s on the CPU.
- **Fixed: dropped or swapped letters when typing.** Text is now inserted with Windows' `SendInput` in small blocks, so other keyboard tools (AutoHotkey, PowerToys) can't drop or reorder keys, and the keyboard layout doesn't matter. The old key-by-key typing is kept as a fallback.
- **Speed test:** `run_benchmark.bat` times each stage (audio prep, silence check, encoder, full dictation, after idle) for every downloaded model on the GPU and CPU. It makes its own test speech with the read-aloud voice and saves `benchmark_results.txt`.
- STATS lines and the startup log say which processor was used ("on GPU" / "on CPU").
- Dictation is always set to English, since `large-v3-turbo` is multilingual and guessing the language misfires on short clips.

## 1.13.1
- **Key tester** in **Options → Keys**: press your dictation key and it shows what Windows actually reported.
  - "F9 received – it IS reaching the app";
  - "Windows reported Volume Down – hold Fn";
  - "nothing yet – remote desktop / Citrix?";
  - "the app is PAUSED".
- **Restart keyboard listener** button in the same place.
- The keyboard listener is now re-armed every 5 minutes while idle. Windows can silently drop it when the PC is busy (e.g. at login), which left F9/F10 dead until a restart.
- The log notes each "Dictation key pressed", to tell key problems from mic problems.

## 1.13.0
- **Fixed: the chosen microphone could be ignored.**
  - Microphones are now listed through Windows' modern audio system (WASAPI), with full names. Before, names were cut to 31 characters, so two similar mics could look identical and the wrong one be used.
  - Identically named mics are numbered "(2)", "(3)".
  - Mic choices saved by older versions are still recognised.
- If your chosen mic can't be found (e.g. unplugged), the bubble says **"default mic used"** and a notification explains it. Before, it switched to the default mic silently.
- Every recording logs exactly which mic it came from (`Recording from: ...`).
- New **Options → Microphone** tab: choose the mic and see a **live sound wave** with a plain verdict ("Hearing you", "Very quiet", "Silent – muted?", "Too loud"). It only listens while the tab is open.
- **Microphone → Test microphone...** in the tray menu opens that tab. **System default** now shows which mic it actually is.

## 1.12.0
- **Copy last dictation** near the top of the right-click menu, plus **Recent dictations**: your last 20 dictations, newest first, with the time. Click one to copy it, then paste anywhere with Ctrl+V.
  - Each dictation is saved to the list *before* it's typed, so it's never lost even if an app doesn't accept the typed keys.
- New **History** tab in Options showing the full text. You can copy the selected dictation (including any edits made in the box), copy the last one, or clear the list.
- The list is kept while the app runs and cleared when it closes.

## 1.11.1
- New `custom_words_prompt.txt` in the app folder: a ready-made prompt for Gemini, ChatGPT or any AI chat. Paste it in with a word (e.g. DCS[N]) and it answers with lines in the exact `custom_words.txt` format, ready to copy across. It's included in the release ZIP and the portable bundle.

## 1.11.0
- **Portable bundle:** `make_portable_bundle.bat` builds a self-contained folder and ZIP on a PC with internet: a portable Python, all the packages and the speech models. Copy it to a work PC and run it, with no Python install, no admin rights and no internet needed.
- The `.bat` launchers find a portable Python automatically: a bundled `python\` folder, then WinPython next to the app, then the installed Python. `run_first_time.bat` shows which one is used.
- A portable Python keeps its packages inside its own folder and ignores the user's personal packages.
- `uninstall.bat` offers to delete a bundled Python and removes the new files.
- Fixed: pressing the dictation key, or changing CPU usage, while the models were still loading logged an error instead of saying "still loading" (bug since 1.7.0).

## 1.10.0
- **Transcribe recordings:** use **Options → Recordings → Choose audio files to transcribe...**
  - Works with WAV, M4A (iPhone voice memos), MP3, OGG, FLAC, AAC and video files such as MP4.
  - The text is saved as a `.txt` next to each recording. It never overwrites an existing file; if the folder is read-only, it saves to Documents\Dictation Transcripts instead.
  - Paragraphs break at natural pauses, with optional `[mm:ss]` timestamps. Custom words are applied.
  - Choose the model for recordings: same as dictation, Fast or Accurate.
  - Runs in the background with its own copy of the model, so dictation keeps working. Progress shows in Options and the status bubble, and **Stop** saves what's done so far.
- **CPU usage** setting in **Options → General**:
  - **Full speed** (default, unchanged);
  - **Balanced**: half the cores, below-normal priority;
  - **Gentle**: 2 cores, simpler decoding, Windows Efficiency mode.

  It applies to dictation, read-aloud and recordings, and takes effect without a restart.
- `STATS file` lines in the log for each transcribed recording.

## 1.9.0
- New **Options** window (right-click menu → **Options...**) for the set-and-forget settings, so the right-click menu only has everyday items.
  - **General:** status bubble, Typing/Pasting, dictation model.
  - **Keys:** change hotkeys.
  - **Tools:** live statistics, model updates, open app folder, custom words, pin icon.
  - **About:** version info and a copy button.
- Changes in Options apply immediately, with no OK/Apply button.
- If tkinter is missing, those settings appear under **More** in the right-click menu instead.
- Quitting now always closes the app straight away.

## 1.8.0
- **Open app folder** in the tray menu opens this copy's installation folder in File Explorer. That's where you'll find `custom_words.txt`, `settings.json`, the log and `uninstall.bat`.

## 1.7.0
- **Keys** in the tray menu: change the dictation, read-aloud and stop keys. Pick a key from the list, or choose "Press a key to choose..." and press the key you want.
  - Changes apply immediately and are saved.
  - Choosing a key another function already uses swaps the two.
  - Letters, Enter, Shift and similar typing keys are refused, so a hotkey can never block normal typing.
  - Esc can only be the stop key.
  - "Reset to F9 / F10 / Esc" restores the defaults.

## 1.6.0
- Version number shown in the tray tooltip, the About box and the log.
- About box with the app, model and Python versions. The details are copied to the clipboard.
- **Updates → Check for model updates now:** checks whether newer dictation or voice models, or newer speech engines, exist. It downloads nothing unless you say yes. A dictation model update downloads alongside the current model and only replaces it once complete.
- **Updates → Check automatically at startup:** off by default, so the app stays fully offline.
- Turned off the Hugging Face library's own "new version" check.

## 1.5.0
- `STATS` timing lines in the console and log after every dictation and read-aloud, like tic/toc in MATLAB.
- **Show statistics** in the tray menu shows session totals.

## 1.4.0
- Pause switch: left-click the tray icon. The icon turns grey with ⏸ and F9/F10 work as normal keys.
- On Windows 11 the tray icon pins itself to the taskbar.
- The uninstaller can keep `custom_words.txt`.

## 1.3.0
- `uninstall.bat` for quick, clean removal. Python itself is kept.

## 1.2.0
- Dictated text is typed by default, which fixes text not appearing in some apps. Paste mode is still available.
- Read-aloud is about 6× faster: it uses the full-precision voice model and speech starts after the first short sentence.
- On-screen status bubble.
- `custom_words.txt` for spellings, acronym fix-ups and pronunciations.

## 1.1.0
- Fixed model download failing on long Windows folder paths.

## 1.0.0
- First release: hold-F9 dictation (faster-whisper), F10 read-aloud (Kokoro), tray menu, chimes, self-installing.
