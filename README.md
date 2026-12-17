# ARA Helper for Studio Pro

**English** | [日本語](README.ja.md) | [한국어](README.ko.md) | [Bahasa Indonesia](README.id.md) | [Français](README.fr.md) | [繁體中文](README.zh-TW.md)

A set of tools and notes for people who use ARA plug-ins such as Melodyne or Synthesizer V in Fender Studio Pro 8.

- **ARA launcher**: makes a shortcut that starts Studio Pro under the name "Studio One.exe", so ARA plug-ins made for Studio One recognize their host correctly.
- **Fade setting script**: turns "Process Volume after Event Effects" on automatically when you add Melodyne (or another plug-in you choose) as an Event FX.
- **Fixes by symptom**: causes and fixes for "the joint between events gets louder" and "word endings disappear" on events that use Melodyne.

It never changes Studio Pro's own files. It only adds files, so you can always go back cleanly.

> This is an unofficial tool made by an individual. It is not affiliated with Fender, Celemony or Dreamtonics.
> Everything written here comes from our own tests: using Studio Pro normally and measuring the exported audio, many times over.

## Getting ready

There are two downloads on [Releases](../../releases). They are the same except for `ARAHelper.exe`.

| File | For |
|---|---|
| `ARA_Helper_for_Studio_Pro_1.1.0_exe.zip` | Most people. Double-click `ARAHelper.exe` to open the window |
| `ARA_Helper_for_Studio_Pro_1.1.0.zip` | People who would rather not run an exe. Open the window from the PowerShell script |

1. Download one and extract it anywhere.
2. Before the first start:
   - **exe version**: `ARAHelper.exe` has no digital signature, so Windows SmartScreen or antivirus software may warn about it. If "Windows protected your PC" appears, press "More info" → "Run anyway". `ARAHelper.exe` only opens `ARAHelperGUI.ps1` in the same folder without a console window. All the work is done by the scripts, which you can read as text.
   - **script version**: right-click `ARAHelper.ps1` and `ARAHelperGUI.ps1` → Properties → tick "Unblock" near the bottom → OK. Windows may block scripts downloaded from the internet, just in case. This removes that block.

The window and messages can be shown in English, 日本語, 한국어, Bahasa Indonesia, Français and 繁體中文. Choose under "Language" at the top right of the window. The first time, it opens in your Windows display language (English if that is none of these).

## Using the window

Double-click `ARAHelper.exe` (exe version), or right-click `ARAHelperGUI.ps1` and choose "Run with PowerShell" (script version).

1. Check "Studio Pro location". If it is empty, use "Browse..." to pick `Studio Pro.exe`.
2. Tick the options you want and press "Create". If administrator rights are needed, you will be asked whether to reopen the window as administrator.
3. Press "Launch" to start it as Studio One.exe. From then on you can start it from the "Studio Pro (ARA Helper)" shortcut on your desktop.

<p><img src="docs/images/tool-window-en.png" alt="The ARA Helper window" width="280"></p>

**After updating Studio Pro, press "Create" again.** It moves the old link to the Recycle Bin and makes a new one.

**How to check that it runs as Studio One.exe**
- In Task Manager, open the "Details" tab. If the "Name" column says `Studio One.exe`, it worked.
- The "Processes" tab and the window title still say "Studio Pro". That is normal, because it is the same file.

<p><img src="docs/images/taskmgr-details-ja.png" alt="Studio One.exe in the Details tab of Task Manager"></p>

Settings (`%APPDATA%\Fender\Studio Pro 8`) are shared with your usual Studio Pro.

## Troubleshooting by symptom

### A few words first

| Word | Meaning |
|---|---|
| Event | A block of audio on a track (the part with the waveform). |
| Crossfade | Where two events overlap, the first sound fades out while the next fades in, so they join smoothly. An "X"-like line appears over the overlap. |
| X key | Select events and press X to put crossfades on overlaps and joints (same as "Create Crossfades" in the menu). |
| Render | Writes the sound edited in Melodyne etc. to a normal audio file and replaces the event with it. Done with the button in the Inspector's Event FX section. |

<p><img src="docs/images/crossfade-before-en.png" alt="Two events that only overlap (no crossfade)"> <img src="docs/images/crossfade-after-en.png" alt="After pressing X (crossfade on the overlap)"></p>

Left: events that only overlap. Right: after selecting both and pressing X.

### Symptoms and fixes

**A. An ARA plug-in only offers some of its features / does not work in Studio Pro**
→ Use the [ARA launcher](#using-the-window).

**For Synthesizer V users** (checked with Synthesizer V Studio 2 Pro 2.3.1)
- When started with the launcher, Synthesizer V recognizes Studio Pro as "Studio One". When started normally, it shows "Unknown". You can check this in Synthesizer V under Menu → Help → About, in the "Host" field.
- In 2.3.1, full ARA mode worked even with a normal start, and the exported audio was exactly the same either way. For older versions (2.1–2.2) there are reports that full mode did not work with a normal start. The launcher helps if you use an older version, or if future versions become stricter.
- Songs saved with Synthesizer V kept the singing voice no matter which way they were created or opened.

<p><img src="docs/images/sv-host-studio-one-ja.png" alt="Host field: Studio One"> <img src="docs/images/sv-host-unknown-ja.png" alt="Host field: Unknown"></p>

Left: started with the launcher. Right: normal start. ("ホスト" means "Host".)

**B. The sound suddenly gets louder or doubled at the joint between events**
(Pitch corrected in Melodyne may also sound as if it went back to the original.)
- **Cause**: the crossfade at the joint is gone, so both the earlier and the next sound play to the end. It happens after operations like these:
  - splitting an event (Alt+X) inside a crossfade overlap
  - dragging a fade handle too far
  - extending the edge of an event so it merely overlaps the next one
- **Fix**: select all the connected events and press the **X key**.
- Your Melodyne edits are not lost. After pressing X it sounds right again.

<p><img src="docs/images/split-lost-fade-en.png" alt="Right after splitting inside a crossfade"></p>

Right after splitting with Alt+X inside a crossfade overlap. The right-hand event has no fade-in.

**C. Word endings disappear or get cut off**
Especially "it was audible a moment ago, but it vanished after rendering" or "after swapping in another take".
- **Cause**: the ending of the earlier event is tucked under the next event. While Melodyne is on the event, that part still plays. After you render, or swap in an event without Melodyne, it gets hidden by the next event and stops playing.
- **Fix**: select the overlapping events and press the **X key**. The ending now crosses smoothly into the next sound.
- Alternatively, turning on "Play overlaps" in the track Inspector also makes the ending play. But then every overlap on that track plays both sounds, which may double the sound at other joints. The X key is usually the better choice.

<p><img src="docs/images/play-overlaps-en.png" alt="Play overlaps in the track Inspector"></p>

**D. Fades or event volume do not work properly on events that use Melodyne**
- **Cause**: event volume and fades are set to apply **before** Melodyne's processing.
- **Fix**: select the event and, in the Inspector's Event FX section, make the icon left of "Tail" orange (on). To turn it on automatically whenever you add Melodyne, use the [fade setting script](#fade-setting-script).
- In Studio Pro 8.2.2, the usual "Edit with Melodyne" (Ctrl+M) already turned it on.

<p><img src="docs/images/eventfx-tail-on-en.png" alt="Icon left of Tail is orange (on)"> <img src="docs/images/eventfx-tail-off-en.png" alt="Icon left of Tail is white (off)"></p>

Left: on (orange). Right: off (white).

**E. When streaming, the Studio Pro window turns black / plug-in windows do not show**
→ See [If you capture the screen in streaming software](#if-you-capture-the-screen-in-streaming-software).

**When in doubt**: after overlapping or splitting events that use Melodyne, select all the connected events and press X. It fixes both B and C.

## Fade setting script

1. In the window, tick "Also install the Melodyne fade script", press "Create", and restart Studio Pro.
2. A new command "Audio → Insert Event FX (Volume after FX)" appears. Select audio events and run it, and Melodyne is added with "Process Volume after Event Effects" already on.
3. To use it as a macro, load `Macros\Melodyne (Volume after FX).studioonemacro` as described in "Loading a macro" below. Assign a keyboard shortcut and use it instead of the usual "Edit with Melodyne".

### Loading a macro

1. Open "Studio Pro → Macro Organizer" from Studio Pro's menu.
2. Press "Show Macros Folder in Explorer/Finder" at the bottom, and copy the macro file you want (`.studioonemacro`) into the folder that opens.
3. Press "Refresh" in the Macro Organizer, and the macro appears in the list.
4. In "Studio Pro → Keyboard Shortcuts...", select the macro under "Macros", enter a key and press "Assign". Select events and press that key to run it.

<p><img src="docs/images/macro-organizer-en.png" alt="Macro Organizer" width="420"></p>

The Macro Organizer in Studio Pro 8.2.2 has no "Import" button; loading worked this way.

### Using it with plug-ins other than Melodyne

You can make the same kind of macro for Synthesizer V or any other plug-in.

1. Add the plug-in you want to automate as an Event FX as usual, and save the song (no need to record or edit anything).
2. Press "Make macros for other plug-ins..." and choose that song (`.song`).
3. For each Event FX in the song, a macro named "plug-in name (Volume after FX)" is made in the `Macros` folder. The folder opens automatically.
4. Load the macro you want as described in "Loading a macro" above.

- The song is only read, never changed.
- If a macro with the same name already exists, it is left as is.

### Good to know

- In Studio Pro 8.2.2, the standard "Edit with Melodyne" (Ctrl+M) already turned this setting on. The command helps when you add plug-ins in other ways that leave it off, and for songs made with older versions.
- In the Inspector's Event FX section, the icon left of "Tail" is this setting (orange = on, white = off).
- For events that already have Melodyne, select the event and tick "Process Volume after Event Effects" in the Inspector by hand (the script only turns it on when adding a plug-in).
- **This script does not fix symptoms B and C.** Fix those with the X key.

## If you capture the screen in streaming software

Window capture in streaming software often remembers the window together with its exe name. When started from the launcher, the exe name becomes `Studio One.exe`, so an existing source may no longer find Studio Pro and **your stream may show a black screen**.

- Open the source settings and pick the window again, choosing the `[Studio One.exe]` one.
- If you switch between a normal start and the launcher, keeping two sources is the safe option.
- Display capture (the whole monitor) is not affected.

If viewers cannot see a plug-in window, also check these:
- A plug-in opened as a separate window does not show in window capture. Open it inside Studio Pro, or use display capture.
- If it is black or empty even inside Studio Pro, switch the capture method to a newer one, such as "Windows 10 (1903 and up)".

## Uninstall

Press "Uninstall..." in the window. The confirmation defaults to "No". It moves only what this tool made **to the Recycle Bin**:

- `Studio One.exe` (the hard link) in the Studio Pro folder
- the desktop and Start menu shortcuts (including those with names from earlier versions)
- the fade setting script (`Scripts\cbapps.volumeafterfx.package` in the Studio Pro folder)
- the language you chose in the window (`%APPDATA%\CBApps\ARA Helper for Studio Pro`)

There was once a game whose uninstaller wiped out unrelated folders. So that nothing like that can happen, this tool checks each file it made by name, one by one, and only moves it to the Recycle Bin. Nothing is deleted for good, so a mistake can be undone. Studio Pro itself and its settings stay as they are.

**Remove loaded macros inside Studio Pro.** This tool does not remove macros you copied into the macro folder. Open Studio Pro's Macro Organizer, select the "... (Volume after FX)" macros and press "Delete". If you assigned a keyboard shortcut, remove it first: in "Studio Pro → Keyboard Shortcuts...", select the macro under "Macros", select the key and press "Remove". In our tests, "Delete" removed the file in the macro folder, but the shortcut stayed behind and came back when we loaded the same macro again.

Finally, move the extracted folder (`ARA_Helper_for_Studio_Pro`) to the Recycle Bin yourself. The macro files the tool made are inside it, so they go too.

## Requirements

- Windows 11 / Windows PowerShell 5.1
- Fender Studio Pro 8.2.2 (the Studio Pro folder must be on an NTFS drive)
- Plug-ins tested: Melodyne 5, Synthesizer V Studio 2 Pro 2.3.1

## Other notes

- **Data**: this tool collects no data at all, and does not connect to the internet. The only thing it saves is the language you chose in the window.
- **Updates**: there is no update check or auto-update, and none is planned. Download new versions yourself from [Releases](../../releases).

## License and credits

- [MIT License](LICENSE)
- Developer: ChromeBread feat. BlackDream
- Fender, Studio Pro and Studio One are trademarks or registered trademarks of Fender Musical Instruments Corporation. Melodyne is a trademark of Celemony Software GmbH. Synthesizer V is a trademark of Dreamtonics Co., Ltd.

---

## In detail (for developers)

The rest is for readers who want more detail, or who make scripts and tools for Studio Pro. All of it was confirmed by operating Studio Pro normally and measuring the exported audio.

### Files

| File | Role |
|---|---|
| `ARAHelper.ps1` | Main script (command line). Hard link, shortcuts, script install, macros, and uninstall |
| `ARAHelperGUI.ps1` | The window. Calls `ARAHelper.ps1` in the same process |
| `ARAHelper.exe` | Only in the exe version. Opens `ARAHelperGUI.ps1` without a console window. Source: `launcher\Launcher.cs` |
| `lang\` | Text for each language. `en.psd1` is the base; an item missing in another language shows in English |
| `FadeFix\` | Contents of the fade setting script. Zipped at install time and placed in Studio Pro's `Scripts` folder |
| `Macros\` | User macros that call the command above (one for Melodyne is included; ones for other plug-ins are made here by "make macros for other plug-ins") |
| `tools\` | Test scripts (making test signals, measuring level, measuring pitch). Not included in the release zip |
| `docs\images\` | Screenshots for this README |
| `build.ps1` | Makes the release zips. Not included in the release zip |

### Command line

```powershell
powershell -ExecutionPolicy Bypass -File .\ARAHelper.ps1 [options]
```

| Option | What it does |
|---|---|
| (none) | Finds Studio Pro automatically and makes the hard link and a desktop shortcut |
| `-Path "D:\Apps\Studio Pro 8"` | Gives the location (a folder or the exe) |
| `-StartMenu` | Also makes a Start menu shortcut |
| `-InstallFadeFix` | Puts the fade setting script into the `Scripts` folder |
| `-MacroFromSong "song.song"` | Makes a macro for each Event FX in the song in the `Macros` folder (needs neither the Studio Pro location nor admin rights) |
| `-NoLaunch` | Does not ask "launch now?" at the end |
| `-Language ja` | Language of the messages (`en` / `ja` / `ko` / `id` / `fr` / `zh-TW`). Default: the language chosen in the window, then the Windows display language |
| `-Uninstall` | Moves what it made (hard link, shortcuts, fade setting script, language setting) to the Recycle Bin |

- It looks in `C:\Program Files\Fender\Studio Pro 8\` and `C:\Program Files\Fender\Studio Pro\`. If not found, it asks for the folder.
- Writing to Program Files needs administrator rights. If they are missing, a confirmation appears.

### Making the fade setting script by hand (copy and paste)

You can make the same script and macro yourself, without the tool. What is shown here is all there is to it.

1. Make a folder named `FadeFix` anywhere and save these three files in it (UTF-8).

   `FadeFix\VolumeAfterFx.js`
   ```js
   // Inserts an Event FX with "Process Volume after Event Effects" already ON (fadesAfterFx = true),
   // so event volume and fades are applied after Melodyne instead of before it.
   // Macro arguments: cid (plug-in class ID, default Melodyne), tail (seconds, default 0).

   // Celemony's fixed VST3 class ID for Melodyne (same on every PC)
   var kMelodyneCID = "{5653544D-6C70-676D-656C-6F64796E6520}";

   function VolumeAfterFxTask ()
   {
   	this.interfaces = [Host.Interfaces.IEditTask, Host.Interfaces.IPersistAttributes];
   	this.cid = kMelodyneCID;
   	this.tail = 0;

   	// IPersistAttributes (macro arguments)
   	this.storeValues = function (attributes)
   	{
   		attributes.setAttribute ("cid", this.cid);
   		attributes.setAttribute ("tail", this.tail);
   		return Host.Results.kResultOk;
   	}

   	this.restoreValues = function (attributes)
   	{
   		if(attributes.contains ("cid") && String (attributes.getAttribute ("cid")) != "")
   			this.cid = String (attributes.getAttribute ("cid"));
   		if(attributes.contains ("tail"))
   			this.tail = Number (attributes.getAttribute ("tail")) || 0;
   		return Host.Results.kResultOk;
   	}

   	// IEditTask
   	this.prepareEdit = function (context)
   	{
   		return Host.Results.kResultOk;
   	}

   	this.performEdit = function (context)
   	{
   		var fx = context.functions.root.createFunctions ("AudioEffectFunctions");
   		var iterator = context.iterator;
   		if(!fx || !iterator)
   			return Host.Results.kResultFailed;

   		var firstSlot = null;
   		while(!iterator.done ())
   		{
   			var audioEvent = iterator.next ();
   			var slot = fx.insertEventEffect (audioEvent, this.cid, true);
   			if(this.tail != 0)
   				fx.setEventEffectTail (audioEvent, this.tail);
   			if(!firstSlot)
   				firstSlot = slot;
   		}
   		if(firstSlot)
   			firstSlot.openEditor ();
   		return Host.Results.kResultOk;
   	}
   }

   function createInstance ()
   {
   	return new VolumeAfterFxTask;
   }
   ```

   `FadeFix\classfactory.xml`
   ```xml
   <?xml version="1.0" encoding="UTF-8"?>
   <ClassFactory>
   	<Version name="Volume after FX" version="1.0.0" vendor="CBApps"/>

   	<!-- Shows up as command "Audio | Insert Event FX (Volume after FX)" (keyboard shortcuts and macros) -->
   	<ScriptClass
   		classID="{6C1E2B7A-3F4D-4E8B-9A51-2D7C0F8E4B93}"
   		category="EditTask"
   		subCategory="AudioEdit"
   		name="Insert Event FX (Volume after FX)"
   		sourceFile="VolumeAfterFx.js"
   		functionName="createInstance">
   		<Attribute id="menuGroup" value="AudioProcess"/>
   		<Attribute id="arguments" value="..."/>
   	</ScriptClass>
   </ClassFactory>
   ```

   `FadeFix\metainfo.xml`
   ```xml
   <?xml version="1.0" encoding="UTF-8"?>
   <MetaInformation>
   	<Attribute id="Package:ID" value="cbapps.studiopro.volumeafterfx"/>
   	<Attribute id="Package:Name" value="Insert Event FX (Volume after FX)"/>
   	<Attribute id="Package:Version" value="1.0.0"/>
   </MetaInformation>
   ```

2. Select **the three files inside** `FadeFix` (not the folder itself), right-click → "Compress to" → "ZIP File", and rename the zip to `cbapps.volumeafterfx.package`.
3. Close Studio Pro and copy the package into the `Scripts` folder of the Studio Pro folder (usually `C:\Program Files\Fender\Studio Pro 8\Scripts`). If Windows asks for administrator permission, press "Continue".
4. Start Studio Pro. The command "Audio → Insert Event FX (Volume after FX)" appears.
5. For the macro, save the following as `Melodyne (Volume after FX).studioonemacro` and load it as described in [Loading a macro](#loading-a-macro).

   `Melodyne (Volume after FX).studioonemacro`
   ```xml
   <?xml version="1.0" encoding="UTF-8"?>
   <Macro title="Melodyne (Volume after FX)" group="Event FX" description="Insert Melodyne as Event FX with Process Volume after Event Effects ON">
   	<CommandElement category="Audio" name="Insert Event FX (Volume after FX)">
   		<CommandArgument name="cid" value="{5653544D-6C70-676D-656C-6F64796E6520}"/>
   		<CommandArgument name="tail" value="0"/>
   	</CommandElement>
   </Macro>
   ```

For another plug-in, change the `cid` value to that plug-in's class ID, and the name in `title`. To find the class ID, add the plug-in as an Event FX, save the song, copy the `.song` file and rename the copy to `.zip` (a song is a zip). Inside, `Song\mediapool.xml` has it as `classID="{...}"`. `tail` is the Event FX tail in seconds; 0 leaves it unchanged.

### How the ARA launcher works

- In our tests, some ARA plug-ins recognized the host differently depending on the exe name Studio Pro was started with. With Synthesizer V Studio 2 Pro 2.3.1, the "Host" field in About showed "Unknown" when started as `Studio Pro.exe`, and "Studio One" when started as `Studio One.exe`.
- So the launcher makes an NTFS hard link named `Studio One.exe` in the Studio Pro folder and starts that. It is the same file, so it uses no extra disk space.
- A hard link points to the file as it was when the link was made. After a Studio Pro update it still points to the old file, so it must be made again. The launcher checks with `fsutil hardlink list` whether it is the same file, and if not, moves the old link to the Recycle Bin and makes a new one.
- The settings folder is shared regardless of the exe name. Only the log file name changes: `Studio One.log` instead of `Studio Pro.log`.

With Synthesizer V we checked it like this:
1. Add Synthesizer V's ARA plug-in as an Event FX to an event with a quiet 1 kHz test tone (`quiet_1k.wav`)
2. Pick a voice and put notes in the piano roll
3. Export, and see whether it is still 1 kHz (passed through) or replaced by singing (level rises from about -43 dB to about -23 dB, with harmonics at the note pitches)
4. Save, reopen, also open it under the other exe name, and compare the exports (all identical)

### Why symptoms B and C happen

Facts from testing and the guesses drawn from them are kept separate.

**Facts (confirmed with Studio Pro 8.2.2 and Melodyne 5)**

1. When events overlap on the same track, normal events play **only the upper (later) event**. The covered part does not play.
2. An event with ARA (Melodyne) as an Event FX **still plays when covered**. Without a crossfade, both sounds are summed in the overlap.
3. Whether the covered part plays depends **only on whether the covered (earlier) event has ARA**. The upper event does not matter.

   | Lower (earlier) event | Upper (later) event | Covered sound |
   |---|---|---|
   | none | none | silent |
   | none | Melodyne | silent |
   | Melodyne | none | plays |
   | Melodyne | Melodyne | plays |
   | Melodyne → rendered | none | silent |
   | Pro EQ (a non-ARA Event FX) | none | silent |

   With "Play overlaps" on for the track, the covered part plays even without ARA (checked with a rendered event).

4. Splitting inside a crossfade overlap leaves no fade-in on the new right-hand event. This happens with or without ARA, but with normal events only the upper one plays (fact 1), so nobody notices. With ARA events both play (fact 2), so the sound doubles.
5. Two events made from the same recording, overlapped exactly and both playing, add the same waveform and get about +6 dB louder (measured +5 to 6 dB).
6. Offline export and live playback recorded via loopback matched in every condition.
7. Turning "Process Volume after Event Effects" on or off did not change facts 1–5.
8. Facts 1–5 were checked with test tones.

**Guess (we have not checked the internals)**

ARA is generally described as a system where the plug-in reads the original audio file itself and produces the sound for its region on its own. That would explain why Studio Pro's "do not play the covered part" has no effect on what the plug-in outputs. The non-ARA Pro EQ did get hidden (table in fact 3), so we confirmed at least that this is specific to ARA.

**How this leads to the symptoms**

- Symptom B (doubling): facts 2, 4 and 5 together.
- Symptom C (endings vanish): facts 1 and 3. An ending that played while Melodyne was on gets hidden the moment ARA is removed, for example by rendering.

**For tool makers**: a script that finds Melodyne events overlapping without a crossfade, or adds crossfades to them, would help (this repository does not have one yet). Note that overlaps behave differently: "both play" for ARA events, "only the upper plays" for normal events.

### How to test

**1. Make test tones** (Python 3)

```powershell
python tools\make_test_tones.py <output folder>
```

| File | Content | Use |
|---|---|---|
| `step_tone.wav` | A tone that changes pitch every 0.5 s (8 s, constant -14 dBFS) | Watch level changes. Melodyne detects separate notes |
| `sustain_tone.wav` | A3 held for 3 s | Shorten or extend a word ending |
| `quiet_1k.wav` | A quiet 1 kHz tone (-43 dBFS) | Overlay as a different recording. You can tell at once whether the covered sound plays (about -14 dB) or is hidden (about -43 to -46 dB) |

**2. Set up the conditions in Studio Pro**

At tempo 120 in 4/4, one bar = 2 seconds. Symptom C, for example, can be reproduced like this:

1. Place `step_tone.wav`, split at bar 3 and delete the rest (0–4 s)
2. Place `quiet_1k.wav` on the same track at bar 2.3 (3 s) so 3–4 s overlap
3. Export each condition and compare: no Melodyne / Melodyne on the earlier only / on the later only / on both / after rendering the earlier / X after rendering

**3. Export and measure**

```powershell
python tools\levels.py mixdown.wav                # level per 20 ms; shows spans more than 1.5 dB off the median
python tools\pitch.py step_tone.wav mixdown.wav   # semitones off the source every 0.1 s (needs numpy)
```

**4. Record live playback too**

Export is offline processing and may differ from live playback. Record your audio interface's loopback input and compare. If you play through ASIO, Windows (WASAPI loopback) cannot record it.

```powershell
# Example: record the loopback input for 11 s (start recording, then play in Studio Pro)
ffmpeg -f dshow -i "audio=<name of your loopback input>" -t 11 -ac 1 -ar 48000 live.wav
```

**Pitfalls**

- **Volume-only edits cannot tell cases apart**: if you test by lowering a note by 6 dB in Melodyne, "the edit was lost and it went back to the original level" and "the same sound doubled (+6 dB)" give the same number. **Move the pitch** instead.
- **Have something to compare with**: do the same on events without Melodyne. You will see the difference between facts 1 and 2.
- **Keep same-recording and different-recording cases apart**: the same recording lines up and gives +6 dB; different recordings do not.
- **Compare exports with each other, not with the source file**: when you import an audio file, Studio Pro may stretch the event slightly to match the file's tempo (the file we tried went from 4.34 s to about 4.5 s). Compare exports from the same song with only the condition changed.
- **Export folder is per song**: a new song exports to its own `Mixdown` folder.
- **Shortcuts do not work while a Japanese IME is on**: turn the IME off when testing with keys.

### Making the release

```powershell
powershell -ExecutionPolicy Bypass -File .\build.ps1 1.1.0
```

- It makes `ARA_Helper_for_Studio_Pro_1.1.0.zip` (scripts only) and `ARA_Helper_for_Studio_Pro_1.1.0_exe.zip` (plus `ARAHelper.exe`) in `dist\1.1.0\`. If that folder already exists it stops, so that old files cannot slip in. Move it away first.
- `ARAHelper.exe` is compiled from `launcher\Launcher.cs` with the C# compiler that comes with Windows (.NET Framework 4). Nothing needs to be installed.
- It stops if the version in the headers of `ARAHelper.ps1` and `ARAHelperGUI.ps1`, or the exe's file version, is not the one given.
- Save `.ps1` and `lang\*.psd1` as UTF-8 with BOM. Windows PowerShell 5.1 misreads non-English text without a BOM.
- The fade script's `.package` is made at install time by zipping the `FadeFix` folder. It is not included in the release.
