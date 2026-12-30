#Requires AutoHotkey v2.0
#SingleInstance Force

;================================================
; MULTISHORTCUTS PRO v2.4.1 - 2026
; STARTER & FULL MODES - ; / ` / = SHORTCUT FAMILIES
;================================================
; © GnuKey LLC
; Implementation assisted by Claude (Anthropic)
; Code review by Gemini (Google)
; Part of the SpeedKee Ecosystem
;================================================
; Audit patch 2026-10-31:
;   - all modifier variants released on exit/reload (before the stats save)
;   - unclosed {key:/wait:/focus: tokens are typed as text, never run
;   - editor lists were made single-selection (-Multi). Since v2.1.3
;     they use standard multi-selection again: Ctrl+click adds or removes
;     a row, Shift+click selects a range. Delete, Copy Selected and
;     Export Selected use several rows; Edit, Test and double-click need
;     exactly one.
;   - leading punctuation alone no longer forces instant-fire hotstrings
;   - clipboard is always closed (finally) when setting private text
; Fix 2026-11-01:
;   - Alt+ commands pressed with Caps Lock / ` / ; held no longer leave
;     Alt stuck down in the window they open (RunCommand)
;   - Edit Shortcuts: Target / Expands To columns always wide enough to read
;   - symbol-only $$ shortcuts (!!$$, ??$$) fire right after other text,
;     so they work with SpaceSymbols.ahk (InstantOptions)
; Instant-fire rule 2026-11-01 (same as SpeedKee on the phone):
;   - your own shortcuts fire instantly only with $$ - the "Fire instantly"
;     box in every Add / Edit / Capture window adds it. Without it they
;     wait for a space or Enter. The built-in ; ` = families stay instant.
;   - launchers understand $$ too
;   - one-time update adds $$ to your shortcuts that fired instantly under
;     the old automatic rule, so they keep working (MigrateToInstantMarker)
;   - "abc" and "abc$$" can no longer become two hidden copies
; Space Symbols 2026-11-01 (tray option, off by default):
;   hold Space + a letter = a symbol (Space + J = !). Built in, so it
;   replaces the separate SpaceSymbols.ahk - don't run both.
; Fix 2026-11-04 (v2.1.1) - Ctrl/Alt stuck down, clicks not working:
;   - a hold key (Caps Lock, `, ;, middle button) let go while Windows
;     hid it from this script - a program running as administrator in
;     front, the lock screen, a UAC prompt - was never seen as let go, so
;     Ctrl/Alt stayed down and every click became Ctrl/Alt + click. The
;     hold now ends there (WaitHoldRelease) and says so in a tray notice.
;   - Shift + middle click: the same, for the middle button itself
;   - clicking or scrolling while holding a hold key no longer types its
;     character afterwards (hold ; + click used to add a ;)
;   - tray menu "Release Stuck Keys" lets go of Ctrl/Alt/Shift/Win and
;     the mouse buttons at once
;   - two keyboard-only shortcuts, for when the mouse doesn't work:
;       Ctrl+Alt+Shift+K  Key Check - which keys and buttons are down,
;                         what is in front, other scripts running
;       Ctrl+Alt+Shift+R  Release Stuck Keys
; v2.1.3 (2026-11-10) - security hardening and two conveniences:
;   - CSV import: launchers that start a program (.exe/.lnk), point to a
;     network share, use another app's link (zoommtg: ...) or http:// need
;     their own approval (a network path before anything checks it)
;   - new launchers: ftp:// refused, http:// only after a clear yes
;   - Edit Shortcuts: the Delete question belongs to the window (closing
;     it mid-question gave an error), and the list keeps the search
;   - Edit Shortcuts: Ctrl+click several rows to delete them at once
;   - tray menu "Space bar": Off / hold for symbols / hold for Shift
;     (hold Space, then a letter = a capital - same quarter-second hold)
;   - Ctrl+Alt+Space steps through the three choices
; v2.1.4 (2026-11-10):
;   - Edit Shortcuts: Copy Selected (plain "shortcut expansion" lines) /
;     Export Selected... (a CSV file in the Export to CSV format)
; v2.1.5 (2026-11-11) - Shortcut Triggers, the same as SpeedKee's
; (tray menu > Shortcut Triggers, all on by default):
;   - Double Tap: type the last letter twice and it expands (addrr)
;   - Number: a name ending in a digit fires instantly (sig2)
;   - Almost Auto: a name with a digit or symbol after its first
;     character, or ending in a capital, fires instantly (a.b, xN)
;   - Auto ($$): a name ending in $$ / "Fire instantly" fires instantly
;   - Auto Capitalization: type the name with a capital first letter
;     (Addr) and the expansion starts with a capital
;   - Auto Spacing: . , ! ? ; : straight after an expansion goes in
;     place of its space, and the space moves after the mark
;   - Swipe 2-letter is phone-only (no swipe on a PC keyboard)
; v2.1.6 (2026-11-14):
;   - space bar symbols: hold Space + R = Backspace (R for Remove),
;     + X = delete the last word (X to cross it out), + Z = undo the last
;     expansion (the same as Alt+Z, once per hold). Holding R or X
;     repeats. Only in "Hold for symbols" - with "Hold for Shift" they
;     stay capitals.
; v2.1.7 (2026-11-15):
;   - Undo (Alt+Z, Space + Z) removes the expansion completely: the
;     shortcut is no longer typed back
; v2.1.8 (2026-11-16):
;   - Edit Shortcuts: "Save as New" in the Edit window saves the edited
;     shortcut under a new name and keeps the original unchanged
; v2.1.9 (2026-11-17):
;   - Quick Expansion Picker (Alt+Q) expands placeholders and steps
;     ({date}, {clip}, {cursor}, {prompt:}, {key:}) like a typed shortcut
;   - CSV import asks once per launcher: the review window now carries
;     the "powerful system program" warning, and the separate yes/no
;     questions for the same launcher are skipped
;   - a shortcut ended with Enter, Tab or punctuation keeps that key:
;     addr + Enter makes a new line, "addr," keeps its comma (before,
;     the key was replaced by a space)
;   - {clip} safety warning shows the text around the risky part
;   - old shortcut|text files whose text has spaces are now converted
;     (before, those lines were skipped and then failed to load)
;   - text that already ends in a space gets no second space
; v2.1.10 (2026-11-18):
;   - Space bar commands (hold Space + a letter, with "Hold for symbols"
;     on): F = Add text expansion (Alt+T), C = Capture selection (Alt+C),
;     V = Screen clip (Alt+Shift+S). They run when Space is let go.
;     F and C are Full mode only. All the Alt keys still work.
;   - Space + B = Backspace (it was Space + R); Space + Y = ^ (it was
;     Space + C, which now captures, like Alt+C)
;   - tray menu shortened to 8 lines: Add a Shortcut, Edit Shortcuts,
;     Snip, Pause/Resume, Settings, Tools, Help, Exit (Starter: Show
;     Built-in Shortcuts, Unlock, Settings, Tools, Help, Exit)
; v2.2.0 (2026-11-20):
;   - picture shortcuts: {image:name.png} pastes a saved picture (a snip
;     or a picture file) - alone or with text. Tray > Add a Shortcut >
;     Picture, or "Add Picture..." in the text and Edit windows. Pictures
;     live in the images folder; {image:} can't read anything outside it.
;   - pictures are shown before they're saved, with a warning and Shrink
;     when one is large for text messages (limits in prefs.ini [Images])
;   - "Replace Picture" in the Edit window (same name, new picture)
;   - a shortcut with a picture never re-sends the Enter that ended it
; v2.2.1 (2026-11-20):
;   - Add Text Expansion window laid out again: wider, button labels fit,
;     date/time buttons show today's date and time as examples, new
;     Fill-in spot / Ask a question / Clipboard text buttons (each
;     explains itself when the mouse rests on it), and the full
;     placeholder list moved behind "More..."
; v2.2.2 (2026-11-23):
;   - security: what a placeholder produces ({date:}, {time:}, {user} ...)
;     is always plain text. Before, a date format like {date:{} could put
;     a "{" in front of key:#r} and build a {key:} step that the CSV import
;     review never showed.
;   - tray menu: Reload is back on the main menu, next to Exit; Pause/Resume
;     shows a tick while paused, and Resume puts the normal icon back
;   - Large Menu: one left-click on the tray icon opens big, clearly
;     labelled buttons (easier to read and to hit). A- / A+ change the
;     text size (saved in prefs.ini [BigMenu] FontSize, 10 to 28).
;     Right-click still shows the normal small menu.
;   - Large Settings and Tools: everything from the Settings, Tools and
;     Help sub-menus on one large screen, no sub-menus. Opened from the
;     Large Menu's "Settings and Tools" button, or press Alt+O anywhere
;     (works in Starter and Full mode, and while paused).
;   - Form Builder: list a form's fields top to bottom, pick what goes in
;     each (always this text / ask me / today's date / skip), and it
;     writes the form-filling shortcut - no {key:{Tab}} codes to type.
;     Tray > Add a Shortcut > Form, or the Large Menu's Add a Form.
;   - First start (and once after upgrading): a large tip box near the
;     tray says Alt+O opens Settings and a click opens the large menu.
;   - animated GIFs: choose a .gif file and it is kept as it is, then
;     pasted as a file (like File Explorer's Copy), so it keeps moving in
;     Gmail, Google Voice, Slack, Teams and Discord. Or use it as a still
;     picture. Same rules: images folder only, real GIFs only, size limit.
;   - GIF Shrink: texts often refuse GIFs over ~600 KB (prefs.ini [Images]
;     GifTargetKB). Shrink writes a smaller animated copy (GDI+ reads the
;     frames, Windows Imaging Component writes the GIF): up to 480 px,
;     then smaller, then fewer frames, until it fits.
; v2.2.3 (2026-11-23):
;   - one version again: the GIF work (above) and the menus, security
;     fix and Form Builder (above) were made in two separate copies that
;     were both called 2.2.2. This joins them. No other changes.
; v2.2.4 (2026-11-23):
;   - "GIF" in the picture buttons and menu (Add Picture or GIF), so
;     people know a moving GIF is possible before they start
; v2.3.0 (2026-11-27):
;   - web launchers can open in a chosen Chrome profile (work and personal
;     Google accounts): Add Website asks "Open in which Chrome profile?"
;     when Chrome has 2+ profiles; Edit Shortcuts has Chrome Profile...
;     Saved as {chrome:email}https://... - the email, not Chrome's folder
;     name, which differs between PCs. If no profile is signed in with that
;     email, nothing opens (never the wrong account).
;   - fixed: an edited shortcut could do nothing until a manual reload.
;     The file watcher now compares the file's text (OneDrive/antivirus
;     touching the time no longer restarts the script) and reloads only
;     the shortcut files in place; old Double Tap/capital variants are
;     switched off before the new shortcuts go on; every save checks the
;     shortcut is really on and says so if not.
; v2.4.0 (2026-12-10):
;   - Space bar (Hold for symbols / Shift): Space must now be held alone
;     350 ms instead of 250 before it acts, so a thumb resting on Space
;     no longer types symbols by accident. Settings > Space bar > How
;     long to hold Space... changes it (prefs.ini [HoldKeys] SpaceMs).
;   - Alt+X adds ANY kind of shortcut (X = multiple). It looks at what
;     is selected: a file or folder in File Explorer (read from Explorer,
;     no clipboard) -> app / document / folder launcher; a highlighted
;     web address -> website launcher; a highlighted email -> asks type
;     it or email it; other highlighted text -> text expansion (Alt+C);
;     nothing -> a small window to pick the kind. Alt+C's privacy rules
;     apply to highlighted text. Alt+T/A/W/C/D work as before.
;================================================
; HOTKEYS:
;   Alt+X  Add anything (looks at what is selected)
;   Alt+T  Add Text Expansion
;   Alt+A  Add App Launcher
;   Alt+C  Capture Selected Text as Expansion
;   Alt+D  Add Document Launcher
;   Alt+E  Edit Shortcuts GUI
;   Alt+W  Add Web/Email Launcher
;   Alt+B  Backup Now
;   Alt+Q  Quick Expansion Picker
;   Alt+Z  Undo Last Expansion
;   Alt+P  Pause/Resume
;   Alt+H  Help
;   Alt+R  Reload
;   Alt+Shift+S  Screen clip (Snip)
; SPACE BAR (hold Space + a letter, tray > Settings > Space bar >
; Hold for symbols):
;   Space+F  Add Text Expansion (Alt+T)     Space+B  Backspace
;   Space+C  Capture Selection (Alt+C)      Space+X  Delete last word
;   Space+V  Screen clip (Alt+Shift+S)      Space+Z  Undo last expansion
;   plus 19 symbols (Space+J = ! ...)
;================================================

;------------------------------------------------
; CONFIGURATION
;------------------------------------------------
; Version shown in every window title, tray tip and the tray tooltip.
; Change it here only.
global appVersion := "2.4.1"

global config := Map(
    "Hotkeys", Map(
        "AddExpansion",        "!t",
        "AddLauncher",         "!a",
        "CaptureExpansion",    "!c",
        "AddDocumentLauncher", "!d",
        "ShowEditGUI",         "!e",
        "AddWebLauncher",      "!w",
        "AddAnything",         "!x",    ; v2.4.0: one key adds any kind (X = multiple)
        "ImmediateBackup",     "!b",
        "QuickTextExpansion",  "!q",
        "ManageLaunchers",     "!l",
        "ManageExpansions",    "!m",
        "ShowAllShortcuts",    "!s",
        "ReloadScript",        "!r",
        "ShowHelp",            "!h",
        "PauseResume",         "!p",
        "UndoExpansion",       "!z",
        "SnipTool",            "!+s",
        "ShowSettings",        "!o"     ; v2.2.2: Large Settings and Tools (O = Options)
    ),
    "Security", Map(
        "ConfirmDangerousTargets", true,
        ; A .lnk whose destination Windows can't read is refused. Advanced
        ; exception: prefs.ini [Security] AllowUncheckedShortcuts=1 lets you
        ; add one after a warning - never through a CSV import.
        "AllowUncheckedShortcuts", false,
        "MaxShortcutLength", 50,
        "MinShortcutLength", 2,
        "BlockedProtocols", ["cmd", "powershell", "runas", "regedit",
                             "ms-settings", "vbscript", "javascript",
                             "wscript", "cscript", "ms-msdt", "search-ms",
                             "shell", "calculator", "ms-help", "file",
                             "ms-officecmd", "ms-appinstaller", "ms-cxh",
                             "ms-cxh-full", "mk", "its", "ms-its", "mhtml",
                             "hcp", "res", "ldap", "telnet"],
        ; Link types that open without a question. Any other (spotify:,
        ; zoommtg: ...) is allowed, but asks first when it is added.
        "KnownProtocols", ["tel", "callto", "sms", "ms-screenclip",
                           "ms-screensketch", "spotify", "zoommtg", "msteams",
                           "slack", "onenote", "steam", "discord", "skype"],
        ; File types a launcher may open. Anything else (scripts, installers,
        ; .com, .scr, .js, .reg ...) is refused. Folders are always allowed.
        "AllowedExtensions", ["exe", "lnk",
                              "pdf", "doc", "docx", "xls", "xlsx", "ppt", "pptx",
                              "odt", "ods", "odp", "rtf", "txt", "md", "csv", "log",
                              "png", "jpg", "jpeg", "gif", "bmp", "webp",
                              "mp3", "mp4", "wav", "m4a", "mov", "zip"]
    ),
    "Performance", Map(
        "MaxBackupFiles",     10,
        "FileRetryAttempts",  3,
        "FileRetryDelay",     100,
        "LargeTextThreshold", 6000,
        "FileWatchInterval",  5000,
        "SequenceDelay",      150,    ; ms between sequence tokens (key/wait/focus) - increase for slow apps
        "MaxWaitMs",          30000,  ; longest pause a {wait:} may make (30 s)
        "ClipWaitTimeout",    3,      ; seconds to wait for clipboard after Ctrl+C
        "ClipRestoreDelay",   250     ; ms after a paste before the old clipboard is put back
    ),
    "TextExpander", Map(
        "SmartTriggering", true,
        "AutoSpace",       true,
        "BackupOnSave",    true,
        "MaxHistorySize",  20
    ),
    "Triggers", Map(
        ; Trigger characters for the built-in shortcut families.
        ; User-editable via tray menu → "Trigger Keys Setup…"
        ; Persisted in prefs.ini [Triggers].
        "WinCmd",    ";",   ; Windows commands family  (e.g. ;c = Ctrl+C)
        "AppLaunch", "``"   ; Quick app launch family  (e.g. `S = Snip Tool)
    ),
    "Feedback", Map(
        "PlaySounds",    false,
        "ExpandSound",   "*48",
        "LaunchSound",   "*48",
        "ErrorSound",    "*64",
        "BackupSound",   "*48"
    )
)

;------------------------------------------------
; MODE: STARTER (default) vs FULL
; Starter = only ; ` = families active. Lightweight intro.
; Full    = everything: text expansion engine, launchers, GUI editor,
;           file watcher, CSV import/export, etc.
;
; Stored in prefs.ini [Mode] Level=starter | full
; One-way unlock via tray menu - once Full, stays Full.
;------------------------------------------------
global appMode := "starter"     ; flipped to "full" during init if prefs say so

;------------------------------------------------
; GLOBAL STATE
;------------------------------------------------
global launcherPath      := A_ScriptDir . "\launchers.ahk"
global textExpansionPath := A_ScriptDir . "\text_expansion.ahk"
global backupDir         := A_ScriptDir . "\backups"
global statsPath         := A_ScriptDir . "\usage_stats.ini"
global historyPath       := A_ScriptDir . "\expansion_history.ini"
global exportPath        := A_ScriptDir . "\shortcuts_export.csv"
global prefsPath         := A_ScriptDir . "\prefs.ini"
global loadedLaunchers       := Map()
global loadedExpansions      := Map()
global registeredLaunchers   := Map()  ; shortcut -> opts used for registration
global registeredExpansions  := Map()  ; shortcut -> opts used for registration
global instantExpansions     := Map()  ; shortcuts saved with the $$ instant-fire suffix
global instantLaunchers      := Map()  ; launchers saved with $$
global backupFailedFile  := ""        ; set when an automatic backup failed (see SavedNotice)
global privateTyping     := false     ; true = type expansions, never use the clipboard
; Shortcut Triggers (tray menu), the same as SpeedKee's - all on by default.
; Saved in prefs.ini [AutoTriggers] as 1 / 0.
global autoTrig := Map("DoubleTap", true, "Number", true, "AlmostAuto", true,
                       "Dollar", true, "AutoCap", true, "AutoSpacing", true)
global registeredVariants := Map()    ; extra hotstrings (Addr, addrr) -> opts
global autoTrigNews      := false     ; true = upgrade: show the one-time note
global autoSpaceHook     := ""        ; the InputHook waiting for . , ! ? after an expansion
global autoSpaceState    := ""        ; that hook's link to the expansion's Undo entry
global lastClickTick     := 0         ; last mouse click (Auto Spacing stands down after one)
global privateTypingMenu := "Type expansions directly (no clipboard)"
global hidePreviews      := false     ; true = lists show shortcut names only
global hidePreviewsMenu  := "Hide expansion text in lists"
global allowCapture      := true      ; Alt+C capture (uses the normal clipboard)
global allowCaptureMenu  := "Alt+C capture (uses the clipboard)"
global expansionHistory  := []
global usageStats        := Map()
global lvSortCol         := Map("launchers", 0, "expansions", 0)
global lvSortAsc         := Map("launchers", true, "expansions", true)
global holdKeysOn        := false     ; hold ; = Ctrl, hold ` = Alt (see HOLD KEYS)
global holdKeysMs        := 200
global holdKeysMenu      := "Hold `; for Ctrl, hold `` for Alt"
global holdKeysNews      := false     ; true = upgrade: show the one-time What's New
global capsKeyOn         := false     ; Caps Lock: tap = backtick, hold = Alt (on by default)
global capsKeyMenu       := "Caps Lock: tap = ``, hold = Alt"
global spaceSymOn        := false     ; hold Space does something (tray option, off by default)
global spaceMode         := "symbols" ; what a held Space does: "symbols" (Space + J = !) or "shift" (Space + a = A)
global spaceSubMenu      := ""        ; the tray sub-menu (rebuilt with the tray menu)
global spaceItemOff      := "Off - normal space bar"
global spaceItemSym      := "Hold for symbols   (Space + J = !)"
global spaceItemShift    := "Hold for Shift   (Space + a = A)"
global spaceSymMs        := 350       ; how long Space is held alone before it becomes the symbol layer (v2.4.0: was 250)
; Hold Space, then tap the letter. Order = how the list is shown.
global spaceSymbolList := [
    ["j", "!"],     ; right index, home row
    ["k", "?"],     ; right middle, home row
    ["l", "`""],    ; right ring, home row     - Literal quote
    ["g", "("],     ; left index, reach inward - opens on the left
    ["h", ")"],     ; right index, reach inward - closes on the right
    ["m", "-"],     ; right index, bottom row  - minus / dash
    ["p", "+"],     ; right pinky, top row     - plus
    ["t", "%"],     ; left index, top row      - per-cen-T
    ["i", ":"],     ; right middle, top row    - two stacked dots
    ["q", "?"],     ; left pinky, top row      - second question mark
    ["a", "@"],     ; At
    ["e", "="],     ; Equals
    ["d", "$"],     ; Dollar
    ["s", "*"],     ; Star
    ["n", "&"],     ; a-N-d
    ["u", "_"],     ; Underscore
    ["y", "^"],     ; Caret - Y sits under the 6 key, and ^ is Shift+6 (was C before v2.1.10)
    [",", "<"],     ; the comma key - < is printed on it
    [".", ">"]      ; the period key - > is printed on it
]
; Hold Space, then tap the letter: a key press instead of a symbol.
; Kept apart from spaceSymbolList, so "19 symbols" stays true and the
; help lists them on their own line. Letters must not be in the list above.
global spaceEditList := [
    ["b", "{BS}",  "Backspace"],   ; left index, bottom row - B for Back (was R before v2.1.10)
    ; X: select the word before the cursor, then delete it. Not Ctrl+Backspace:
    ; older Windows text boxes type a box character for that instead.
    ["x", "^+{Left}{BS}", "Delete word"],  ; left ring, bottom row - X to cross it out
    ["z", "undo", "Undo expansion"]        ; left pinky, bottom row - Z = undo, like Alt+Z
]
; Hold Space, then tap the letter: a command, the same as its Alt key.
; The command starts once Space is let go (RunCommand), so its window
; never opens while keys are still being held back. "full" = Full mode
; only (in Starter the letter types normally, after a space).
; Letters must not be in spaceSymbolList or spaceEditList.
global spaceCmdList := [
    ["f", "add",     "Add text expansion", "Alt+T", "full"],   ; F = Fast
    ["c", "capture", "Capture selection",  "Alt+C", "full"],   ; C = Capture, like Alt+C
    ["v", "snip",    "Screen clip",        "Alt+Shift+S", ""]  ; V = open scissors
]
global bigMenuItem       := "Large Menu (click the icon)"   ; v2.2.2 - tray item that opens it
global bigMenuGui        := ""        ; the large-button menu while it is open
global mouseKeyOn        := false     ; middle mouse button in use (on by default, like ;)
global mouseKeyMode      := "ctrl"    ; "alt"  = click types `, hold = Alt   (like Caps Lock)
                                      ; "ctrl" = click types ;, hold = Ctrl  (like the semicolon)
global mouseSubMenu      := ""        ; the tray sub-menu (rebuilt with the tray menu)
global mouseItemOff      := "Off - normal middle click"
global mouseItemAlt      := "Click = ``, hold = Alt   (like Caps Lock)"
global mouseItemCtrl     := "Click = `;, hold = Ctrl   (like the semicolon)"

;------------------------------------------------
; AUTO-RELOAD ON EXTERNAL FILE CHANGE
;------------------------------------------------
global lastLauncherMod := 0
global lastExpMod := 0
global lastReload      := 0
global lastSeenText    := Map()   ; v2.3.0: path -> text last loaded or saved here

CheckFileTimes() {
    global launcherPath, textExpansionPath, lastLauncherMod, lastExpMod, lastReload
    if (A_TickCount - lastReload < 5000)
        return
    ; Don't reload while a save is in progress (its lock is held open)
    for , lp in [launcherPath . ".lock", textExpansionPath . ".lock"] {
        if (LockIsHeld(lp))
            return
    }
    tLauncher := 0
    tExp      := 0
    if (FileExist(launcherPath))
        tLauncher := FileGetTime(launcherPath, "M")
    if (FileExist(textExpansionPath))
        tExp := FileGetTime(textExpansionPath, "M")
    if (tLauncher > lastLauncherMod || tExp > lastExpMod) {
        ; Verify files aren't mid-write by an external editor (no .lock file present)
        ; FileOpen read attempt will fail if file is exclusively locked by another process
        try {
            if (tLauncher > lastLauncherMod)
                FileOpen(launcherPath, "r").Close()
            if (tExp > lastExpMod)
                FileOpen(textExpansionPath, "r").Close()
        } catch {
            return  ; File still busy - skip this cycle, will retry on next poll
        }
        ; v2.3.0: judged by what the file SAYS, not only its time. OneDrive
        ; or a virus scanner can touch the time after the script's own save,
        ; which used to restart the whole script - and while it restarted,
        ; no shortcut worked.
        changedL := tLauncher > lastLauncherMod && FileChangedOutside(launcherPath)
        changedE := tExp > lastExpMod && FileChangedOutside(textExpansionPath)
        if (!changedL && !changedE) {
            lastLauncherMod := tLauncher
            lastExpMod      := tExp
            return
        }
        ; Don't reload while one of this script's windows is open - it would
        ; wipe unsaved input. The times aren't recorded yet, so the change
        ; is picked up on a later check once the window is closed.
        if (WinExist("ahk_class AutoHotkeyGUI ahk_pid " . DllCall("GetCurrentProcessId")))
            return
        lastLauncherMod := tLauncher
        lastExpMod      := tExp
        lastReload      := A_TickCount
        ; v2.3.0: the shortcut files are read again in place (the same as
        ; after a save in Edit Shortcuts) instead of restarting the script,
        ; so shortcuts keep working the whole time
        if (changedL)
            LoadLaunchers()
        if (changedE)
            LoadTextExpansions()
        TrayTip("Shortcuts Reloaded", "Reloaded shortcuts after an outside edit.", "Iconi")
    }
}

; True if the file's text differs from what this script last loaded or
; saved (an unreadable file counts as changed, so it is retried)
FileChangedOutside(path) {
    global lastSeenText
    try text := FileRead(path, "UTF-8")
    catch
        return true
    return !(lastSeenText.Has(path) && lastSeenText[path] == text)
}

ReloadScriptSilent() {
    Reload()
}

;------------------------------------------------
; INITIALIZATION
;------------------------------------------------
SafeInitialize()

SafeInitialize() {
    global backupDir, loadedLaunchers, loadedExpansions, appMode
    global launcherPath, textExpansionPath, lastLauncherMod, lastExpMod
    try {
        ; Mode + sound + triggers always load (cheap, needed in both modes)
        LoadSoundPrefs()
        LoadTriggerPrefs()
        LoadModePref()
        LoadHoldKeysPrefs()
        LoadSecurityPrefs()
        LoadAutoTriggerPrefs()
        LoadImagePrefs()

        ; Always set up the data files - seeding the built-in ; ` = families
        ; happens here. Starter mode users get them too.
        if (!DirExist(backupDir))
            DirCreate(backupDir)
        InitializeFiles()
        MigrateDateSyntax()
        MigratePipeSeparators()
        LoadLaunchers()
        LoadTextExpansions()
        MigrateToInstantMarker()
        ApplyHoldKeys()
        SetupRescueHotkeys()
        SetupSpaceToggleHotkey()

        ; The built-in families are registered as hotstrings via LoadTextExpansions
        ; and LoadLaunchers above. Those work in BOTH modes.
        ; What gets gated by Full mode is everything *else* - the editor, the
        ; user-customizable workflows, the heavy background machinery.

        ; v2.2.2: Alt+O opens Large Settings and Tools in BOTH modes, and
        ; while paused too ("S"), so settings are always one key away
        try Hotkey(config["Hotkeys"]["ShowSettings"],
                   (*) => RunCommand(() => ShowBigSettings()), "S")

        if (appMode = "full") {
            LoadUsageStats()
            LoadExpansionHistory()
            SetupHotkeys()
            SetTimer(SaveUsageStats, 60000)

            if (FileExist(launcherPath))
                lastLauncherMod := FileGetTime(launcherPath, "M")
            else
                lastLauncherMod := 0
            if (FileExist(textExpansionPath))
                lastExpMod := FileGetTime(textExpansionPath, "M")
            else
                lastExpMod := 0
            SetTimer(CheckFileTimes, config["Performance"]["FileWatchInterval"])
        }

        SetupTrayMenu()
        firstRun := CheckFirstRun()
        if (holdKeysNews && !firstRun)
            SetTimer(ShowHoldKeysNews, -1500)   ; after start-up, so it doesn't block it
        if (autoTrigNews && !firstRun)
            SetTimer(ShowAutoTriggerNews, holdKeysNews ? -2500 : -1500)
        if (firstRun)                           ; a new install starts with these rules
            try IniWrite("1", prefsPath, "Mode", "AutoTriggersNews")
        if (firstRun)                           ; a new install doesn't need the Alt+X news
            try IniWrite("1", prefsPath, "Mode", "AltXNews")
        ; v2.2.2: people upgrading see the Alt+O tip box once, after any
        ; other What's New message
        if (!firstRun && !EasyMenuTipShown())
            SetTimer(ShowEasyMenuTip, (holdKeysNews || autoTrigNews) ? -4000 : -2500)
        justUnlocked := (appMode = "full" && TakeQuickStartFlag())
        ; v2.4.0: people upgrading in Full mode hear about Alt+X once,
        ; after any other message (the Quick Start already lists it)
        if (!firstRun && appMode = "full" && TakeAltXNewsFlag() && !justUnlocked)
            SetTimer(ShowAltXNews, -6000)
        if (justUnlocked)
            SetTimer(ShowFullQuickStart, -1500)

        if (firstRun || justUnlocked) {
            ; the Quick Start message is on its way - no tray notice on top of it
        } else if (appMode = "full") {
            TrayTip("MultiShortcuts v" . appVersion . " - Full",
                "Online - " . loadedLaunchers.Count . " launchers, " .
                loadedExpansions.Count . " expansions`nClick the tray icon for the large, easy menu", "Iconi")
        } else {
            starterMsg := "Ready! Built-in shortcuts work right away."
            starterMsg .= "`nClick the tray icon for the large, easy menu."
            TrayTip("MultiShortcuts v" . appVersion . " - Starter", starterMsg, "Iconi")
        }
    } catch Error as err {
        MsgBox("Initialization failed: " . err.Message .
               "`n`nScript will continue in limited mode.", "Error", "Icon!")
    }
}

;------------------------------------------------
; FIRST RUN SETUP
;------------------------------------------------
; Saves the starting settings on a new install and shows the Quick Start.
; Returns true on a new install.
CheckFirstRun() {
    global prefsPath, holdKeysOn, capsKeyOn, mouseKeyOn, mouseKeyMode
    if (FileExist(prefsPath))
        return false

    try FileAppend("FirstRun=done`n", prefsPath)
    if (holdKeysOn)
        try IniWrite("1", prefsPath, "HoldKeys", "Enabled")
    if (capsKeyOn)
        try IniWrite("1", prefsPath, "HoldKeys", "CapsLock")
    try IniWrite(mouseKeyOn ? mouseKeyMode : "0", prefsPath, "HoldKeys", "MiddleButton")

    ; After start-up, so the hotkeys are live while the message is open.
    ; v2.2.2: when the welcome closes, the Alt+O tip box comes up.
    SetTimer(() => (ShowQuickStart(true), ShowEasyMenuTip()), -1000)
    return true
}

; Tray menu "Quick Start" and the first-run welcome
ShowQuickStart(firstRun := false) {
    global appMode
    if (appMode = "full") {
        ShowFullQuickStart()
        return
    }
    ShowStarterQuickStart(firstRun)
}

; Hold-key lines that match the current settings, then how to change them.
; Shared by the Quick Start and the one-time What's New message.
HoldKeysIntro() {
    global holdKeysOn, capsKeyOn, mouseKeyOn, mouseKeyMode, spaceSymOn, spaceMode
    msg := "CTRL AND ALT, NOW ON YOUR HOME ROW`n"
    if (holdKeysOn)
        msg .= "   SEMICOLON:  hold = Ctrl (hold `; + C = Copy),  tap = types `;`n"
    else
        msg .= "   SEMICOLON:  types `;  (hold for Ctrl is off)`n"
    if (capsKeyOn) {
        msg .= "   CAPS LOCK:  hold = Alt (hold + Tab = switch windows),`n"
        msg .= "      tap = `` for launchers (tap, then c = open Claude)`n"
        msg .= "      ALL CAPS?  Shift + Caps Lock turns real Caps Lock on/off.`n"
    } else {
        msg .= "   CAPS LOCK:  the normal Caps Lock`n"
    }
    if (!mouseKeyOn)
        msg .= "   MIDDLE MOUSE BUTTON:  the normal middle click`n"
    else if (mouseKeyMode = "alt")
        msg .= "   MIDDLE MOUSE BUTTON:  hold = Alt,  click = `` (click, then c = Claude)`n"
    else
        msg .= "   MIDDLE MOUSE BUTTON:  hold = Ctrl (highlight, hold, tap C = Copy),`n      click = `; (click, then v = Paste)`n"
    if (mouseKeyOn)
        msg .= "      Shift + middle click = the normal middle click.`n"
    if (spaceSymOn && spaceMode = "shift")
        msg .= "   SPACE BAR:  hold, then a letter = a capital (works like Shift)`n"
    else if (spaceSymOn) {
        msg .= "   SPACE BAR:  hold + a letter = a symbol (J = !  K = ?  A = @ ...),`n"
        msg .= "      B = Backspace,  X = delete the last word,  Z = undo the last expansion`n"
        msg .= "      " . SpaceCmdLine("eq") . "   (when you let go of Space)`n"
    }
    msg .= "`nCHANGE ANY OF IT - press Alt+O (or click the tray icon > Settings and Tools):`n"
    msg .= "   Hold `; for Ctrl, hold `` for Alt  -  tick or untick`n"
    msg .= "   Caps Lock: tap = ``, hold = Alt  -  untick for the normal Caps Lock`n"
    msg .= "   Middle mouse button  -  like `; (Ctrl), like Caps Lock (Alt), or Off`n"
    msg .= "   Space bar  -  Off, hold for symbols (Space + J = !), or hold for Shift`n"
    msg .= "      (or press Ctrl+Alt+Space to step through them)`n"
    msg .= "   Hold Keys Timing...  -  how long a hold takes (default 200 ms)`n`n"
    return msg
}

ShowStarterQuickStart(firstRun := false) {
    global config
    wc := config["Triggers"]["WinCmd"]
    al := config["Triggers"]["AppLaunch"]

    msg := firstRun ? "Welcome to MultiShortcuts Pro! All of this works now, in any app.`n`n" : ""
    msg .= "EASY TO SEE:  press Alt+O any time for all your settings on one large screen,`n"
    msg .= "   or click the green H tray icon for the large menu.`n`n"
    msg .= HoldKeysIntro()
    msg .= "TYPE THESE ANYWHERE`n"
    msg .= "   " . wc . "c  Copy       " . wc . "v  Paste      " . wc . "s  Save`n"
    msg .= "   " . al . "c  Claude     " . al . "S  Snip       -=  Today's date`n`n"
    msg .= "The large menu's Built-in Shortcuts button lists them all.`n"
    msg .= "Want your own shortcuts? Choose Unlock Full Features (free)."

    if (!firstRun || FileExist(GetStartupLinkPath())) {
        MsgBox(msg, "MultiShortcuts Pro - Quick Start", "Iconi")
        return
    }
    msg .= "`n`nStart MultiShortcuts Pro automatically with Windows?"
    if (MsgBox(msg, "MultiShortcuts Pro - Quick Start", "YesNo Iconi") = "Yes")
        ToggleStartup()
}

ShowFullQuickStart(*) {
    global config, capsKeyOn
    hk := config["Hotkeys"]
    msg := "Full features are on. Your built-in shortcuts still work.`n`n"
    msg .= "EASY TO SEE:  press Alt+O any time for all your settings on one large screen,`n"
    msg .= "   or click the green H tray icon for the large menu (A+ makes the text bigger).`n`n"
    msg .= "BUILD YOUR OWN`n"
    msg .= "   " . HotkeyLabel(hk["AddAnything"])         . "   Add anything: select text, a web address or a file first`n"
    msg .= "   " . HotkeyLabel(hk["AddExpansion"])        . "   Add text you type often`n"
    msg .= "   " . HotkeyLabel(hk["AddWebLauncher"])      . "   Add a website or email`n"
    msg .= "   " . HotkeyLabel(hk["AddLauncher"])         . "   Add an app`n"
    msg .= "   " . HotkeyLabel(hk["AddDocumentLauncher"]) . "   Add a document or folder`n"
    msg .= "   " . HotkeyLabel(hk["CaptureExpansion"])    . "   Turn selected text into a shortcut`n"
    msg .= "   Tray > Add a Shortcut > Picture   Snip once, paste it with a shortcut`n"
    msg .= "   " . HotkeyLabel(hk["ShowEditGUI"])         . "   See and edit every shortcut`n`n"
    if (capsKeyOn)
        msg .= "Tip: hold Caps Lock + T is the same as Alt+T - no reach.`n`n"
    msg .= HoldKeysIntro()
    msg .= HotkeyLabel(hk["ShowHelp"]) . " lists everything. "
    msg .= HotkeyLabel(hk["ReloadScript"]) . " reloads if a shortcut stops working."
    MsgBox(msg, "MultiShortcuts Pro - Quick Start", "Iconi")
}

; True once, on the first start after unlocking Full mode
TakeQuickStartFlag() {
    global prefsPath
    try {
        if (IniRead(prefsPath, "Mode", "ShowQuickStart", "0") = "1") {
            IniDelete(prefsPath, "Mode", "ShowQuickStart")
            return true
        }
    }
    return false
}

SetupHotkeys() {
    global config
    hk := config["Hotkeys"]
    try {
        ; Every command goes through RunCommand - see the note there
        Hotkey(hk["AddExpansion"],        (*) => RunCommand(AddNewExpansion))
        Hotkey(hk["AddLauncher"],         (*) => RunCommand(AddNewLauncher))
        Hotkey(hk["CaptureExpansion"],    (*) => RunCommand(CaptureSelectedText))
        Hotkey(hk["AddDocumentLauncher"], (*) => RunCommand(AddDocumentLauncher))
        Hotkey(hk["ShowEditGUI"],         (*) => RunCommand(() => ShowEditGUI("launchers")))
        Hotkey(hk["AddWebLauncher"],      (*) => RunCommand(AddWebLauncher))
        Hotkey(hk["AddAnything"],         (*) => RunCommand(SmartAdd))
        Hotkey(hk["ImmediateBackup"],     (*) => RunCommand(ImmediateBackup))
        Hotkey(hk["QuickTextExpansion"],  (*) => RunCommand(QuickTextExpansion))
        Hotkey(hk["ManageLaunchers"],     (*) => RunCommand(() => ShowEditGUI("launchers")))
        Hotkey(hk["ManageExpansions"],    (*) => RunCommand(() => ShowEditGUI("expansions")))
        Hotkey(hk["ShowAllShortcuts"],    (*) => RunCommand(() => ShowEditGUI("launchers")))
        Hotkey(hk["ReloadScript"],        (*) => RunCommand(ReloadScript))
        Hotkey(hk["ShowHelp"],            (*) => RunCommand(ShowHelp))
        Hotkey(hk["PauseResume"],         (*) => ToggleMacrosPause(), "S")
        Hotkey(hk["UndoExpansion"],       (*) => RunCommand(UndoLastExpansion))
        Hotkey(hk["SnipTool"],            (*) => RunCommand(() => Send("#+s")))
    } catch Error as err {
        MsgBox("Hotkey setup error: " . err.Message, "Warning", "Icon!")
    }
}

; Runs an Alt+ command (Alt+T, Alt+E ...) safely when it was pressed with a
; HOLD key acting as Alt or Ctrl (Caps Lock, `, ; or the middle button).
;
; The problem: the hold key's routine (HoldKey) presses Alt, then waits for
; the key to be let go. A command hotkey interrupts it - and a command that
; opens a window (InputBox, Gui) doesn't finish until that window closes.
; Until then the paused HoldKey can't send its "Alt up", so Windows keeps
; Alt down and typing in the new window turns into Alt shortcuts.
;
; The fix, in order:
;   1. wait (up to 2 s) for the hold key to be let go
;   2. release any modifier that is logically down but not physically held
;   3. end this hotkey thread, so HoldKey finishes cleanly, and start the
;      command a moment later in its own thread - no routine is left
;      paused under the window, so Caps Lock / ` / ; work inside it too
RunCommand(fn) {
    for , k in ["CapsLock", "vkC0", "vkBA", "MButton"] {
        if (GetKeyState(k, "P"))
            KeyWait(k, "T2")
    }
    ClearStuckModifiers()
    SetTimer(fn, -50)
}

; Releases every modifier that is down logically (sent by this script) but
; not physically held. A key the user really holds is left alone.
ClearStuckModifiers() {
    for , m in ["LAlt", "RAlt", "LCtrl", "RCtrl", "LShift", "RShift", "LWin", "RWin"] {
        if (GetKeyState(m) && !GetKeyState(m, "P")) {
            if (InStr(m, "Alt") || InStr(m, "Win"))
                Send("{Blind}{vkE8}")      ; mask: a lone Alt/Win release won't open a menu / Start
            Send("{Blind}{" . m . " up}")
        }
    }
}

HotkeyLabel(raw) {
    label := StrReplace(raw, "+", "Shift+")
    label := StrReplace(label, "!", "Alt+")
    label := StrReplace(label, "^", "Ctrl+")
    label := StrReplace(label, "#", "Win+")
    return StrUpper(label)
}

SetupTrayMenu() {
    global appMode
    A_TrayMenu.Delete()
    if (appMode = "starter") {
        SetupStarterTrayMenu()
    } else {
        SetupFullTrayMenu()
    }
    UpdateTrayTooltip()
}

; The tray menu's sub-menus (v2.1.10: the menu had grown to 36 lines).
; Rebuilt with the menu; TrayCheck finds an item in any of them.
; (Declared without a value: this line runs after start-up has built the
; menu, and a value here would wipe the list.)
global traySubMenus

; Ticks or unticks a tray item, wherever it is (main menu or a sub-menu)
TrayCheck(item, on) {
    global traySubMenus
    subs := IsSet(traySubMenus) && IsObject(traySubMenus) ? traySubMenus : []
    for , m in [A_TrayMenu, subs*] {
        try {
            if (on)
                m.Check(item)
            else
                m.Uncheck(item)
        }
    }
}

; Settings > ... - the same in Starter and Full (Full adds two privacy items)
BuildSettingsMenu() {
    global traySubMenus, holdKeysMenu, capsKeyMenu, appMode
    global privateTypingMenu, hidePreviewsMenu, allowCaptureMenu
    sm := Menu()
    sm.Add("Run on Windows Startup",       (*) => ToggleStartup())
    sm.Add("Sound Feedback",               (*) => ToggleSounds())
    sm.Add()
    sm.Add(holdKeysMenu,                   ToggleHoldKeys)
    sm.Add(capsKeyMenu,                    ToggleCapsKey)
    sm.Add("Space bar  (Ctrl+Alt+Space)",  BuildSpaceMenu())
    sm.Add("Middle mouse button",          BuildMouseMenu())
    sm.Add("Hold Keys Timing...",          SetHoldKeysTime)
    sm.Add()
    sm.Add("Trigger Keys Setup...",        (*) => ShowTriggerSetup())
    sm.Add("Shortcut Triggers",            BuildAutoTriggerMenu())
    pm := Menu()
    pm.Add(privateTypingMenu,              TogglePrivateTyping)
    if (appMode = "full") {
        pm.Add(hidePreviewsMenu,           ToggleHidePreviews)
        pm.Add(allowCaptureMenu,           ToggleAllowCapture)
    }
    sm.Add()
    sm.Add("Privacy",                      pm)
    traySubMenus.Push(sm, pm)
    return sm
}

; Puts the ticks on every item that has one (after a rebuild)
MarkTrayChecks() {
    global config, holdKeysOn, holdKeysMenu, capsKeyOn, capsKeyMenu
    global privateTyping, privateTypingMenu, hidePreviews, hidePreviewsMenu
    global allowCapture, allowCaptureMenu
    TrayCheck("Run on Windows Startup", FileExist(GetStartupLinkPath()) != "")
    TrayCheck("Sound Feedback",         config["Feedback"]["PlaySounds"])
    TrayCheck(holdKeysMenu,             holdKeysOn)
    TrayCheck(capsKeyMenu,              capsKeyOn)
    TrayCheck(privateTypingMenu,        privateTyping)
    TrayCheck(hidePreviewsMenu,         hidePreviews)
    TrayCheck(allowCaptureMenu,         allowCapture)
}

SetupStarterTrayMenu() {
    global traySubMenus
    traySubMenus := []
    A_TrayMenu.Add("MultiShortcuts (Starter)", (*) => 0)
    A_TrayMenu.Disable("MultiShortcuts (Starter)")
    A_TrayMenu.Add()
    A_TrayMenu.Add(bigMenuItem,                (*) => ShowBigMenu())
    A_TrayMenu.Add("Large Settings (Alt+O)",  (*) => ShowBigSettings())
    A_TrayMenu.Add("Show Built-in Shortcuts",  (*) => ShowHelp())
    A_TrayMenu.Add("* Unlock Full Features",   (*) => UnlockFullMode())
    A_TrayMenu.Add()
    A_TrayMenu.Add("Settings",                 BuildSettingsMenu())
    tm := Menu()
    tm.Add("Key Check (Ctrl+Alt+Shift+K)",          ShowKeyCheck)
    tm.Add("Release Stuck Keys (Ctrl+Alt+Shift+R)", ReleaseStuckKeys)
    A_TrayMenu.Add("Tools",                    tm)
    hm := Menu()
    hm.Add("Quick Start",                      (*) => ShowQuickStart())
    hm.Add("Show Built-in Shortcuts",          (*) => ShowHelp())
    A_TrayMenu.Add("Help",                     hm)
    traySubMenus.Push(tm, hm)
    A_TrayMenu.Add()
    ; v2.2.2: Reload sits next to Exit, where people look for it
    A_TrayMenu.Add("Reload",                   (*) => Reload())
    A_TrayMenu.Add("Exit",                     (*) => ExitApp())
    ; v2.2.2: one left-click opens the large-button menu
    A_TrayMenu.Default    := bigMenuItem
    A_TrayMenu.ClickCount := 1
    MarkTrayChecks()
}

; Eight lines; everything else is one level down
SetupFullTrayMenu() {
    global traySubMenus
    traySubMenus := []
    A_TrayMenu.Add(bigMenuItem,                (*) => ShowBigMenu())
    A_TrayMenu.Add("Large Settings (Alt+O)",  (*) => ShowBigSettings())
    A_TrayMenu.Add()
    am := Menu()
    am.Add("Anything... (Alt+X)",              (*) => ShowAddChooser())
    am.Add()
    am.Add("Text Expansion (Alt+T, Space+F)",  (*) => AddNewExpansion())
    am.Add("Picture or GIF (snip or file)...", (*) => AddPictureShortcut())
    am.Add("App Launcher (Alt+A)",             (*) => AddNewLauncher())
    am.Add("Document (Alt+D)",                 (*) => AddDocumentLauncher())
    am.Add("Web/Email (Alt+W)",                (*) => AddWebLauncher())
    am.Add("Form (fill out the same form)...",  (*) => AddFormShortcut())
    am.Add()
    am.Add("Capture Selection (Alt+C, Space+C)", (*) => CaptureSelectedText())
    A_TrayMenu.Add("Add a Shortcut",           am)
    A_TrayMenu.Add("Edit Shortcuts (Alt+E)",   (*) => ShowEditGUI("launchers"))
    A_TrayMenu.Add("Snip (Alt+Shift+S, Space+V)", (*) => Send("#+s"))
    A_TrayMenu.Add("Pause/Resume (Alt+P)",     (*) => ToggleMacrosPause())
    A_TrayMenu.Add()
    A_TrayMenu.Add("Settings",                 BuildSettingsMenu())
    tm := Menu()
    tm.Add("Quick Expansion Picker (Alt+Q)",   (*) => QuickTextExpansion())
    tm.Add("Undo Last Expansion (Alt+Z)",      (*) => UndoLastExpansion())
    tm.Add()
    tm.Add("Usage Statistics",                 (*) => ShowUsageStats())
    tm.Add("Backup Now (Alt+B)",               (*) => ImmediateBackup())
    tm.Add("Export to CSV",                    (*) => ExportToCSV())
    tm.Add("Import from CSV",                  (*) => ImportFromCSV())
    tm.Add()
    tm.Add("Key Check (Ctrl+Alt+Shift+K)",          ShowKeyCheck)
    tm.Add("Release Stuck Keys (Ctrl+Alt+Shift+R)", ReleaseStuckKeys)
    A_TrayMenu.Add("Tools",                    tm)
    hm := Menu()
    hm.Add("Quick Start",                      (*) => ShowQuickStart())
    hm.Add("Show Help (Alt+H)",                (*) => ShowHelp())
    A_TrayMenu.Add("Help",                     hm)
    traySubMenus.Push(am, tm, hm)
    A_TrayMenu.Add()
    ; v2.2.2: Reload sits next to Exit, where people look for it
    A_TrayMenu.Add("Reload (Alt+R)",           (*) => Reload())
    A_TrayMenu.Add("Exit",                     (*) => ExitApp())
    ; v2.2.2: one left-click opens the large-button menu
    A_TrayMenu.Default    := bigMenuItem
    A_TrayMenu.ClickCount := 1
    MarkTrayChecks()
    TrayCheck("Pause/Resume (Alt+P)", A_IsSuspended)
}

UpdateTrayTooltip() {
    global loadedLaunchers, loadedExpansions, appMode
    if (appMode = "starter") {
        A_IconTip := "MultiShortcuts (Starter) v" . appVersion .
                     "`nBuilt-in trigger families active" .
                     "`nClick = large menu, right-click = small menu"
        return
    }
    status   := A_IsSuspended ? "PAUSED" : "Active"
    A_IconTip := "MultiShortcuts (Full) v" . appVersion . " (" . status . ")"
              . "`nLaunchers: "  . loadedLaunchers.Count
              . "   Expansions: " . loadedExpansions.Count
              . "`nClick = large menu, right-click = small menu"
}

;------------------------------------------------
; LARGE MENU (v2.2.2)
;------------------------------------------------
; One left-click on the tray icon opens this window: big, clearly
; labelled buttons instead of the small Windows menu - easier to read and
; to hit. Right-click still shows the normal menu (all settings live
; there; "Settings and more..." opens it from here). The text size is
; changed with the A- / A+ buttons and saved in prefs.ini [BigMenu].
; Undo is left out on purpose: it deletes text in the window in front,
; and after this window closes that may not be the one you were typing in.
ShowBigMenu(*) {
    global bigMenuGui, appMode, prefsPath
    if (IsObject(bigMenuGui))               ; one large window at a time
        BigMenuClose(bigMenuGui)
    fs := 14
    try {
        v := IniRead(prefsPath, "BigMenu", "FontSize", "14")
        if (IsInteger(v) && v >= 10 && v <= 28)
            fs := Integer(v)
    }

    if (appMode = "full") {
        items := [
            ["Add Anything  (Alt+X)",  ShowAddChooser],
            ["Add Text",               AddNewExpansion],
            ["Add Picture or GIF",     AddPictureShortcut],
            ["Add App",                AddNewLauncher],
            ["Add Website / Email",    AddWebLauncher],
            ["Add Document / Folder",  AddDocumentLauncher],
            ["Add a Form",             AddFormShortcut],
            ["Capture Selected Text",  CaptureSelectedText],
            ["Edit Shortcuts",         () => ShowEditGUI("launchers")],
            ["Quick Picker",           QuickTextExpansion],
            ["Screen Clip (Snip)",     () => Send("#+s")],
            [A_IsSuspended ? "Resume  (paused now)" : "Pause", ToggleMacrosPause],
            ["Help",                   ShowHelp],
            ["Settings and Tools  (Alt+O)", ShowBigSettings],
            ["Reload",                 () => Reload()],
            ["Exit MultiShortcuts",    () => ExitApp()]
        ]
    } else {
        items := [
            ["Built-in Shortcuts",     ShowHelp],
            ["Quick Start",            () => ShowQuickStart()],
            ["Unlock Full Features",   UnlockFullMode],
            ["Key Check",              ShowKeyCheck],
            ["Release Stuck Keys",     ReleaseStuckKeys],
            ["Settings and Tools  (Alt+O)", ShowBigSettings],
            ["Reload",                 () => Reload()],
            ["Exit MultiShortcuts",    () => ExitApp()]
        ]
    }

    bw  := fs * 20                          ; button size grows with the text
    bh  := Round(fs * 3.2)
    gap := Round(fs * 0.6)
    g := Gui("+AlwaysOnTop -MinimizeBox", "MultiShortcuts v" . appVersion)
    g.BackColor := "FFFFFF"
    g.SetFont("s" . fs . " Bold", "Segoe UI")
    g.MarginX := gap * 2, g.MarginY := gap * 2
    g.Add("Text", "xm ym w" . (bw * 2 + gap) . " c1A1A2E",
          A_IsSuspended ? "MultiShortcuts - PAUSED" : "MultiShortcuts")
    g.SetFont("s" . fs . " Norm", "Segoe UI")
    for i, it in items {
        col := Mod(i - 1, 2)
        pos := (col = 0) ? "xm y+" . gap : "x+" . gap . " yp"
        g.Add("Button", pos . " w" . bw . " h" . bh, it[1])
            .OnEvent("Click", BigMenuRun.Bind(g, it[2]))
    }
    ; Text size row
    g.Add("Text", "xm y+" . (gap * 2) . " h" . bh . " +0x200 c444444", "Text size:")
    g.Add("Button", "x+" . gap . " yp w" . (fs * 5) . " h" . bh, "A -")
        .OnEvent("Click", (*) => BigMenuResize(g, fs - 2))
    g.Add("Button", "x+" . gap . " yp w" . (fs * 5) . " h" . bh, "A +")
        .OnEvent("Click", (*) => BigMenuResize(g, fs + 2))
    g.Add("Button", "x+" . gap . " yp w" . (fs * 7) . " h" . bh, "Close")
        .OnEvent("Click", (*) => BigMenuClose(g))
    g.OnEvent("Close",  (*) => BigMenuClose(g))
    g.OnEvent("Escape", (*) => BigMenuClose(g))
    bigMenuGui := g
    g.Show()                                 ; centred on the screen
}

; Closes the window first, then runs the choice in its own thread, so
; the choice's own windows open cleanly in front
BigMenuRun(g, fn, *) {
    BigMenuClose(g)
    SetTimer(fn, -100)
}

BigMenuClose(g) {
    global bigMenuGui
    try g.Destroy()
    bigMenuGui := ""
}

BigMenuResize(g, newSize) {
    global prefsPath
    newSize := Max(10, Min(28, newSize))
    try IniWrite(newSize, prefsPath, "BigMenu", "FontSize")
    BigMenuClose(g)
    ShowBigMenu()
}

;------------------------------------------------
; LARGE SETTINGS AND TOOLS (v2.2.2)
;------------------------------------------------
; Every setting and tool from the tray's Settings, Tools and Help
; sub-menus on one large screen - no sub-menus to open. Three columns:
; Your keys | Shortcut Triggers and Privacy | General, file, fixes, Help.
; A setting that is on reads "[ON]" in bold; clicking it switches it and
; the window redraws in the same place. Buttons ending in "..." open
; their own window. Text size is shared with the Large Menu.
ShowBigSettings(x := "", y := "") {
    global bigMenuGui, appMode, prefsPath, config
    global holdKeysOn, capsKeyOn, spaceSymOn, spaceMode, mouseKeyOn, mouseKeyMode
    global privateTyping, hidePreviews, allowCapture, autoTrig
    if (IsObject(bigMenuGui))
        BigMenuClose(bigMenuGui)            ; one large window at a time
    fs := 14
    try {
        v := IniRead(prefsPath, "BigMenu", "FontSize", "14")
        if (IsInteger(v) && v >= 10 && v <= 28)
            fs := Integer(v)
    }

    ; Entry kinds: head = section title, set = on/off setting,
    ; pick = one of several (Space bar, middle button),
    ; do = runs and redraws, open = closes this window and opens another
    ; v2.2.2 grouping: column 1 = your keys, column 2 = how your shortcuts
    ; behave, column 3 = program, data, fixes and help
    c1 := [
        ["head", "Hold Keys"],
        ["set",  "Hold `; = Ctrl, hold `` = Alt",   holdKeysOn, ToggleHoldKeys],
        ["set",  "Caps Lock: tap = ``, hold = Alt", capsKeyOn,  ToggleCapsKey],
        ["head", "Space Bar"],
        ["pick", "Normal space bar",            !spaceSymOn,                          () => SetSpaceMode("off")],
        ["pick", "Hold for symbols (Space+J = !)", spaceSymOn && spaceMode != "shift", () => SetSpaceMode("symbols")],
        ["pick", "Hold for Shift (Space+a = A)",   spaceSymOn && spaceMode = "shift",  () => SetSpaceMode("shift")],
        ["head", "Middle Mouse Button"],
        ["pick", "Normal middle click",          !mouseKeyOn,                          () => SetMouseMode("off")],
        ["pick", "Like Caps Lock (`` / Alt)",    mouseKeyOn && mouseKeyMode = "alt",   () => SetMouseMode("alt")],
        ["pick", "Like semicolon (`; / Ctrl)",   mouseKeyOn && mouseKeyMode != "alt",  () => SetMouseMode("ctrl")],
        ["head", "Fine-Tune Your Keys"],
        ["do",   "How long to hold...",          SetHoldKeysTime],
        ["do",   "How long to hold Space...",    SetSpaceHoldTime],
        ["open", "Change the " . config["Triggers"]["WinCmd"] . " and " . config["Triggers"]["AppLaunch"] . " keys...", () => ShowTriggerSetup()]
    ]

    shortNames := Map("DoubleTap", "Double Tap (addrr)", "Number", "Number at the end (sig2)",
                      "AlmostAuto", "Almost Auto (x-ray, xN)", "Dollar", "Name ends in $$",
                      "AutoCap", "Auto Capitalization", "AutoSpacing", "Auto Spacing")
    c2 := [["head", "Shortcut Triggers"]]
    for , it in AutoTriggerMenuItems() {
        if (it[1] = "")
            continue
        name := shortNames.Has(it[1]) ? shortNames[it[1]] : it[2]
        c2.Push(["set", name, autoTrig[it[1]],
                 ToggleAutoTrigger.Bind(it[1], it[2], "", 0, "")])
    }
    c2.Push(["do",   "What do these mean?...",
             () => MsgBox(AutoTriggerHelpText(), "Shortcut Triggers", "Iconi")])
    c2.Push(["head", "Privacy"])
    c2.Push(["set",  "Type directly (no clipboard)", privateTyping, TogglePrivateTyping])
    if (appMode = "full") {
        c2.Push(["set", "Hide expansion text in lists", hidePreviews, ToggleHidePreviews])
        c2.Push(["set", "Alt+C capture",                allowCapture, ToggleAllowCapture])
    }

    c3 := [
        ["head", "General"],
        ["set",  "Start with Windows",  FileExist(GetStartupLinkPath()) != "", ToggleStartup],
        ["set",  "Sound feedback",      config["Feedback"]["PlaySounds"],      ToggleSounds]
    ]
    if (appMode = "full") {
        c3.Push(["head", "Your Shortcuts File"])
        c3.Push(["do",   "Backup Now",          () => ImmediateBackup()])
        c3.Push(["open", "Export to CSV...",    () => ExportToCSV()])
        c3.Push(["open", "Import from CSV...",  () => ImportFromCSV()])
        c3.Push(["open", "Usage Statistics...", () => ShowUsageStats()])
    }
    c3.Push(["head", "Fix a Problem"])
    c3.Push(["do",   "Release Stuck Keys",      ReleaseStuckKeys])
    c3.Push(["open", "Key Check...",            ShowKeyCheck])
    c3.Push(["head", "Help"])
    c3.Push(["open", "Quick Start...",          () => ShowQuickStart()])
    c3.Push(["open", (appMode = "full") ? "Help..." : "Built-in Shortcuts...", ShowHelp])

    cw  := fs * 23                          ; column width (wider: bold [ON] labels)
    bh  := Round(fs * 2.5)                  ; button height
    hh  := Round(fs * 2)                    ; section title height
    gap := Round(fs * 0.5)
    m   := gap * 2
    g := Gui("-MinimizeBox", "MultiShortcuts - Settings and Tools")
    g.BackColor := "FFFFFF"
    g.MarginX := m, g.MarginY := m
    bottom := 0
    for colNum, col in [c1, c2, c3] {
        cx := m + (colNum - 1) * (cw + m * 2)
        cy := m
        for , e in col {
            if (e[1] = "head") {
                if (cy > m)
                    cy += gap                   ; a little air above each section
                g.SetFont("s" . fs . " Bold c1A4FA0", "Segoe UI")
                g.Add("Text", "x" . cx . " y" . cy . " w" . cw . " h" . hh . " +0x200", e[2])
                cy += hh
                continue
            }
            on := (e[1] = "set" || e[1] = "pick") && e[3]
            label := e[2]
            if (e[1] = "set")
                label .= on ? "   [ON]" : "   [off]"
            else if (on)
                label .= "   [ON]"
            g.SetFont("s" . fs . (on ? " Bold" : " Norm") . " c000000", "Segoe UI")
            fn := (e[1] = "set" || e[1] = "pick") ? e[4] : e[3]
            ; A long label gets a taller, two-line button (0x2000 = wrap)
            ; so its [ON] / [off] is never cut off
            h := StrLen(label) > 30 ? Round(bh * 1.7) : bh
            g.Add("Button", "x" . cx . " y" . cy . " w" . cw . " h" . h . " Left +0x2000", "  " . label)
                .OnEvent("Click", BigSettingsRun.Bind(g, e[1], fn))
            cy += h + Round(gap / 2)
        }
        bottom := Max(bottom, cy)
    }
    ; Bottom row: text size, back to the Large Menu, close
    g.SetFont("s" . fs . " Norm c444444", "Segoe UI")
    by := bottom + m
    g.Add("Text", "x" . m . " y" . by . " h" . bh . " +0x200", "Text size:")
    g.SetFont("s" . fs . " Norm c000000", "Segoe UI")
    g.Add("Button", "x+" . gap . " yp w" . (fs * 5) . " h" . bh, "A -")
        .OnEvent("Click", (*) => BigSettingsResize(g, fs - 2))
    g.Add("Button", "x+" . gap . " yp w" . (fs * 5) . " h" . bh, "A +")
        .OnEvent("Click", (*) => BigSettingsResize(g, fs + 2))
    g.Add("Button", "x+" . (gap * 4) . " yp w" . (fs * 11) . " h" . bh, "< Large Menu")
        .OnEvent("Click", (*) => (BigMenuClose(g), ShowBigMenu()))
    g.Add("Button", "x+" . gap . " yp w" . (fs * 7) . " h" . bh, "Close")
        .OnEvent("Click", (*) => BigMenuClose(g))
    g.OnEvent("Close",  (*) => BigMenuClose(g))
    g.OnEvent("Escape", (*) => BigMenuClose(g))
    bigMenuGui := g
    if (x != "" && y != "")
        g.Show("x" . x . " y" . y)          ; redraw where it was
    else
        g.Show()                             ; centred on the screen
}

; open = close this window, then run (the new window comes up in front).
; set / pick / do = run now, rebuild the tray menu so its ticks match,
; then redraw this window in the same place showing the new state.
BigSettingsRun(g, kind, fn, *) {
    if (kind = "open") {
        BigMenuRun(g, fn)
        return
    }
    x := "", y := ""
    try WinGetPos(&x, &y, , , g.Hwnd)
    try fn.Call()
    try SetupTrayMenu()
    BigMenuClose(g)
    ShowBigSettings(x, y)
}

; One-time tip box (v2.2.2): shown after the first-run welcome, or once
; to people upgrading. Large text, bottom right above the tray icon, stays
; until closed. Remembered in prefs.ini [Mode] EasyMenuTip=1.
EasyMenuTipShown() {
    global prefsPath
    try return IniRead(prefsPath, "Mode", "EasyMenuTip", "0") = "1"
    return false
}

ShowEasyMenuTip(*) {
    global prefsPath
    try IniWrite("1", prefsPath, "Mode", "EasyMenuTip")
    fs := 14
    try {
        v := IniRead(prefsPath, "BigMenu", "FontSize", "14")
        if (IsInteger(v) && v >= 10 && v <= 28)
            fs := Integer(v)
    }
    w := fs * 26
    t := Gui("+AlwaysOnTop -MinimizeBox +Owner", "MultiShortcuts - Tip")
    t.BackColor := "FFFDE7"
    t.MarginX := fs, t.MarginY := fs
    t.SetFont("s" . (fs + 2) . " Bold c1A4FA0", "Segoe UI")
    t.Add("Text", "xm w" . w, "Easy to see, easy to change")
    t.SetFont("s" . fs . " Norm c000000", "Segoe UI")
    t.Add("Text", "xm w" . w . " y+" . Round(fs * 0.6),
          "Press  Alt + O  any time for all your settings on one large screen.")
    t.Add("Text", "xm w" . w . " y+" . Round(fs * 0.6),
          "Or click the green H icon down here for the large menu.  A+ makes the text bigger.")
    bh := Round(fs * 2.6)
    t.Add("Button", "xm w" . (fs * 15) . " h" . bh . " y+" . fs, "Show me now")
        .OnEvent("Click", (*) => (t.Destroy(), ShowBigSettings()))
    t.Add("Button", "x+" . fs . " yp w" . (fs * 8) . " h" . bh . " Default", "Got it")
        .OnEvent("Click", (*) => t.Destroy())
    t.OnEvent("Escape", (*) => t.Destroy())
    ; Bottom right of the work area, just above the tray
    t.Show("Hide")
    t.GetPos(, , &gw, &gh)
    MonitorGetWorkArea(MonitorGetPrimary(), , , &right, &bottom)
    t.Show("x" . (right - gw - 16) . " y" . (bottom - gh - 16))
}

BigSettingsResize(g, newSize) {
    global prefsPath
    newSize := Max(10, Min(28, newSize))
    try IniWrite(newSize, prefsPath, "BigMenu", "FontSize")
    BigMenuClose(g)
    ShowBigSettings()
}

;------------------------------------------------
; SHARED HELPERS
;------------------------------------------------
; Record the current file times after this script writes a data file, so
; the file watcher doesn't treat our own save as an external change and
; reload the whole script.
MarkOwnWrite() {
    global launcherPath, textExpansionPath, lastLauncherMod, lastExpMod
    try lastLauncherMod := FileExist(launcherPath) ? FileGetTime(launcherPath, "M") : 0
    try lastExpMod      := FileExist(textExpansionPath) ? FileGetTime(textExpansionPath, "M") : 0
}

; The lock is the lock file held OPEN with no sharing for the whole save.
; While it is open, no other copy of this script can open (or delete) it,
; however long the save takes - there is no "stale after N seconds" guess.
; It is opened delete-on-close, so Windows removes it when the save ends,
; and also if the program crashes or the PC loses power mid-save (the
; handle closes with the process). A leftover lock file from an older
; version is simply taken over.
;
; Waits up to 5 seconds for another save to finish. Returns the lock
; handle, or 0 if the file is still locked (caller must not write).
AcquireLock(lockPath) {
    loop 50 {    ; 5 s - allows for OneDrive/Dropbox sync delays
        ; GENERIC_READ|GENERIC_WRITE|DELETE, no sharing, OPEN_ALWAYS,
        ; FILE_FLAG_DELETE_ON_CLOSE
        h := DllCall("CreateFile", "Str", lockPath, "UInt", 0xC0010000, "UInt", 0,
                     "Ptr", 0, "UInt", 4, "UInt", 0x04000080, "Ptr", 0, "Ptr")
        if (h != -1)
            return h
        Sleep(100)
    }
    return 0
}

ReleaseLock(h) {
    if (h)
        DllCall("CloseHandle", "Ptr", h)    ; delete-on-close removes the file
}

; True while some save (this copy or another) holds the lock
LockIsHeld(lockPath) {
    if (!FileExist(lockPath))
        return false
    h := DllCall("CreateFile", "Str", lockPath, "UInt", 0x80000000, "UInt", 0,
                 "Ptr", 0, "UInt", 3, "UInt", 0x80, "Ptr", 0, "Ptr")
    if (h = -1)
        return (A_LastError = 32)           ; ERROR_SHARING_VIOLATION = in use
    DllCall("CloseHandle", "Ptr", h)
    return false                            ; a leftover file, not a live lock
}

; Data files store one entry per line, so real line breaks are written as
; [NEWLINE]. Text that itself contains "[NEWLINE]" gets an extra backslash
; ("[NEWLINE\]", "[NEWLINE\\]" ...) so it reads back exactly as typed
; instead of turning into a line break. DecodeNewlines reverses this.
EncodeNewlines(text) {
    text := RegExReplace(text, "\[NEWLINE(\\*)\]", "[NEWLINE$1\]")
    text := StrReplace(text, "`r`n", "`n")
    text := StrReplace(text, "`r", "`n")
    return StrReplace(text, "`n", "[NEWLINE]")
}

DecodeNewlines(text) {
    out := ""
    pos := 1
    while (found := RegExMatch(text, "\[NEWLINE(\\*)\]", &m, pos)) {
        out .= SubStr(text, pos, found - pos)
        out .= (StrLen(m[1]) = 0) ? "`n" : "[NEWLINE" . SubStr(m[1], 2) . "]"
        pos := found + m.Len
    }
    return out . SubStr(text, pos)
}

CheckShortcutConflict(shortcut, existingMap) {
    if (!existingMap.Has(shortcut))
        return true
    result := MsgBox("Shortcut '" . shortcut . "' already exists.`n`nOverwrite it?",
                     "Shortcut Exists", "YesNo Icon?")
    return result = "Yes"
}

CheckGlobalConflict(shortcut) {
    global loadedLaunchers, loadedExpansions
    hits := []
    if (loadedLaunchers.Has(shortcut))
        hits.Push("Launcher  (launchers.ahk)")
    if (loadedExpansions.Has(shortcut))
        hits.Push("Text Expansion  (text_expansion.ahk)")
    if (hits.Length = 0)
        return true
    whereList := ""
    for , h in hits
        whereList .= "  * " . h . "`n"
    answer := MsgBox(
        "Shortcut '" . shortcut . "' already exists in:`n`n" . whereList .
        "`nOverwrite it everywhere?",
        "Shortcut Conflict", "YesNo Icon?")
    return answer = "Yes"
}

; Saves one shortcut. Returns true once the shortcut itself is on disk
; (callers keep their input window open until then). Notices show only
; the shortcut name - never the expansion text, which may be private.
; instant = true: saved with the $$ marker (fires without a space)
SaveEntry(filePath, shortcut, target, reloadFn, successTitle, successMsg, instant := false) {
    global config, loadedLaunchers, loadedExpansions, launcherPath, textExpansionPath
    try {
        ; True overwrite: if shortcut exists, rewrite file instead of appending
        ownerMap    := ""
        ownerHeader := ""
        if (filePath = launcherPath) {
            ownerMap    := loadedLaunchers
            ownerHeader := "; Launcher file - Format: shortcut target"
        } else if (filePath = textExpansionPath) {
            ownerMap    := loadedExpansions
            ownerHeader := "; Text Expansion file - Format: shortcut expansion"
        }
        if (ownerMap != "" && ownerMap.Has(shortcut)) {
            ownerMap[shortcut] := target
            instSet := InstantSetFor(filePath)
            if (instant)
                instSet[shortcut] := true
            else if (instSet.Has(shortcut))
                instSet.Delete(shortcut)
            ok := RewriteFile(filePath, ownerMap, ownerHeader)    ; backs up first
        } else {
            ok := LockedFileAppend(filePath, shortcut . (instant ? "$$" : "") . " "
                                   . EncodeNewlines(target) . "`n",
                                   config["TextExpander"]["BackupOnSave"])
        }
        if (!ok) {
            reloadFn.Call()      ; put memory back in step with the file on disk
            return false
        }
        ; "Overwrite it everywhere": if the same trigger also exists in the
        ; other file, remove it there so two hotstrings don't fight over it.
        otherOk   := true
        otherKind := ""
        if (filePath = launcherPath && loadedExpansions.Has(shortcut)) {
            loadedExpansions.Delete(shortcut)
            otherOk   := RewriteFile(textExpansionPath, loadedExpansions,
                                     "; Text Expansion file - Format: shortcut expansion")
            otherKind := "text expansion"
            LoadTextExpansions()        ; memory matches the disk either way
        } else if (filePath = textExpansionPath && loadedLaunchers.Has(shortcut)) {
            loadedLaunchers.Delete(shortcut)
            otherOk   := RewriteFile(launcherPath, loadedLaunchers,
                                     "; Launcher file - Format: shortcut target")
            otherKind := "launcher"
            LoadLaunchers()
        }
        reloadFn.Call()
        if (!WarnIfNotLive(shortcut, filePath = launcherPath))
            return true          ; saved - the warning says why it isn't on yet
        if (!otherOk) {
            PlayFeedback("ErrorSound")
            MsgBox("'" . shortcut . "' was saved, but the old " . otherKind .
                   " with the same name could not be removed, so both are still there " .
                   "and may clash.`n`nOpen Edit Shortcuts (" .
                   HotkeyLabel(config["Hotkeys"]["ShowEditGUI"]) .
                   ") and delete the one you don't want.",
                   "Saved - One Problem", "Icon!")
            return true          ; the new shortcut itself is safely on disk
        }
        SavedNotice(successTitle, successMsg)
        return true
    } catch Error as err {
        MsgBox("Failed to save: " . err.Message, "Error", "Icon!")
        return false
    }
}

; instSet = which names keep the $$ instant-fire marker (default: the
; loaded set for that file); passed when writing a map that isn't loaded yet
RewriteFile(filePath, dataMap, headerComment, instSet := "") {
    global config
    if (!IsObject(instSet))
        instSet := InstantSetFor(filePath)
    content := headerComment . "`n"
    for shortcut, target in dataMap {
        key := shortcut
        ; Keep the $$ instant-fire marker on shortcuts that have it
        if (instSet.Has(shortcut))
            key .= "$$"
        content .= key . " " . EncodeNewlines(target) . "`n"
    }
    err := ReplaceFileSafely(filePath, content, config["TextExpander"]["BackupOnSave"] ? 1 : 0)
    if (err != "") {
        MsgBox("Could not save:`n" . filePath . "`n`n" . err, "Save Failed", "Icon!")
        return false
    }
    return true
}

; v2.3.0: after a save, check the shortcut really is switched on. If it
; isn't, say so (once) instead of leaving a shortcut that silently does
; nothing until a reload.
WarnIfNotLive(name, isLauncher) {
    global registeredLaunchers, registeredExpansions, config
    if ((isLauncher ? registeredLaunchers : registeredExpansions).Has(name))
        return true
    PlayFeedback("ErrorSound")
    MsgBox("'" . name . "' was saved, but it could not be switched on, so typing it " .
           "won't do anything yet.`n`nReload MultiShortcuts (" .
           HotkeyLabel(config["Hotkeys"]["ReloadScript"]) . ", or right-click the tray icon " .
           "> Reload) and try it again.", "Saved - Not Switched On", "Icon!")
    return false
}

; Success notice for a save - with a warning added if the automatic
; backup failed, so a missing backup is never hidden behind "saved"
SavedNotice(title, msg) {
    global backupFailedFile, backupDir
    if (backupFailedFile = "") {
        TrayTip(title, msg, "Iconi")
        return
    }
    TrayTip(title, msg . "`nBut the automatic backup of " . backupFailedFile .
            " failed - check the backups folder.", "Icon!")
    backupFailedFile := ""
}

; The one way this script changes a data file - additions, edits,
; deletes and migrations alike: takes the lock, writes a temp file, swaps
; it in with a single Windows call, and keeps a .bak copy until the swap
; has worked. The live file is never written to directly.
;   newContent - the new text, or a function that is given the file's
;                current text (read inside the lock) and returns the new text
;   backup     - 0 = none; 1 = dated copy in the backups folder first, and
;                if that fails save anyway but flag it (SavedNotice);
;                2 = dated copy required - don't change the file without it
; Returns "" on success (or when nothing needed changing), otherwise the
; reason it failed. On failure the original file is left as it was.
ReplaceFileSafely(filePath, newContent, backup := 0) {
    global backupFailedFile, lastSeenText
    lockPath := filePath . ".lock"
    tempPath := filePath . ".tmp"
    backPath := filePath . ".bak"
    lock := AcquireLock(lockPath)
    if (!lock)
        return "Another save is still using this file (or another copy of MultiShortcuts " .
               "is busy with it).`nWait a moment and try again."
    try {
        if (IsObject(newContent)) {
            old := FileExist(filePath) ? FileRead(filePath, "UTF-8") : ""
            newContent := newContent.Call(old)
            if (newContent == old)
                return ""                 ; nothing to change
        }
        if (backup && FileExist(filePath) && !BackupFile(filePath)) {
            if (backup = 2)
                throw Error("The backup copy could not be made, so the file was not changed.")
            SplitPath(filePath, &bName)
            backupFailedFile := bName
        }
        if (FileExist(tempPath))
            FileDelete(tempPath)
        FileAppend(newContent, tempPath, "UTF-8")
        ; Keep a copy of the original in case the replace fails
        if (FileExist(filePath))
            FileCopy(filePath, backPath, 1)
        ; Atomic OS-level file replacement - safe against power loss/crash
        if (!DllCall("ReplaceFile",
                "Str", filePath, "Str", tempPath, "Ptr", 0,
                "UInt", 1, "Ptr", 0, "Ptr", 0)) {
            ; Fallback (e.g. the file doesn't exist yet). A move on the same
            ; drive is all-or-nothing too, unlike copying over the file.
            if (!DllCall("MoveFileEx", "Str", tempPath, "Str", filePath, "UInt", 0x9))
                throw Error("Windows could not replace the file (error " . A_LastError . ")")
        }
        try FileDelete(backPath)
        lastSeenText[filePath] := newContent    ; our own save is never an "outside edit"
        MarkOwnWrite()
        return ""
    } catch Error as err {
        try FileDelete(tempPath)
        ; Restore from the copy if the file went missing
        if (FileExist(backPath) && !FileExist(filePath))
            try FileCopy(backPath, filePath, 1)
        msg := err.Message
        if (FileExist(backPath))
            msg .= "`n`nA copy of the file from before this save is kept here:`n" . backPath
        return msg
    } finally {
        ReleaseLock(lock)
    }
}

; Adds entries to the end of a data file. Goes through ReplaceFileSafely
; like every other change: the current file is read inside the lock, the
; new lines are added in memory, and the whole file is swapped in at once
; - so a failed save can never leave half a line in the live file.
LockedFileAppend(filePath, content, backup := 0) {
    addLines(old) {
        if (old != "" && SubStr(old, -1) != "`n")
            old .= "`n"                     ; never join onto a last line
        return old . content
    }
    err := ReplaceFileSafely(filePath, addLines, backup)
    if (err != "") {
        MsgBox("Could not save to:`n" . filePath . "`n`n" . err, "Save Failed", "Icon!")
        return false
    }
    return true
}

; Asks for a shortcut name, with the "Fire instantly" box. Returns the
; name ("" = cancelled) and sets instant. Typing $$ at the end of the name
; works the same as ticking the box.
PromptShortcut(prompt, title, &instant) {
    instant := false
    res := {name: "", inst: false}
    g := Gui("+AlwaysOnTop +ToolWindow", title)
    g.SetFont("s10", "Segoe UI")
    g.Add("Text", "x10 y10 w350", prompt)
    ed := g.Add("Edit", "x10 y+8 w350 h24")
    cb := InstantCheckbox(g, "x10 y+10")
    g.Add("Button", "x10 y+12 w100 h28 Default", "OK")
        .OnEvent("Click", (*) => (res.name := ed.Value, res.inst := cb.Value, g.Destroy()))
    g.Add("Button", "x+10 w100 h28", "Cancel")
        .OnEvent("Click", (*) => g.Destroy())
    g.OnEvent("Close",  (*) => g.Destroy())
    g.OnEvent("Escape", (*) => g.Destroy())
    hwnd := g.Hwnd
    g.Show("w370")
    ed.Focus()
    WinWaitClose("ahk_id " . hwnd)

    shortcut := Trim(res.name)
    if (shortcut = "")
        return ""
    instant := StripInstantSuffix(&shortcut) || res.inst
    if (!IsValidShortcut(shortcut)) {
        MsgBox("Invalid shortcut. It needs at least 2 characters, with no spaces or | character.",
               "Invalid Input", "Icon!")
        return ""
    }
    return shortcut
}

; The "Fire instantly" box, the same in every window that names a shortcut
InstantCheckbox(g, pos, checked := false) {
    cb := g.Add("CheckBox", pos . " w350" . (checked ? " Checked" : ""),
                "Fire &instantly - no space needed  ($$)")
    g.Add("Text", "xp+18 y+2 w332 cGray", "Off: needs a space - see tray > Settings > Shortcut Triggers")
    return cb
}

; "abc$$" -> "abc", returns true. Typing $$ by hand = ticking the box, so
; "abc" and "abc$$" are always the same shortcut, never two copies.
StripInstantSuffix(&name) {
    if (StrLen(name) > 2 && SubStr(name, -2) = "$$") {
        name := RTrim(SubStr(name, 1, StrLen(name) - 2))
        return true
    }
    return false
}

; The set of $$ names for a data file
InstantSetFor(filePath) {
    global launcherPath, instantLaunchers, instantExpansions
    return (filePath = launcherPath) ? instantLaunchers : instantExpansions
}

;------------------------------------------------
; AUTO-BACKUP
;------------------------------------------------
; Returns true only if a complete copy was written to the backups folder
BackupFile(filePath) {
    global backupDir
    if (!FileExist(filePath))
        return false
    try {
        if (!DirExist(backupDir))
            DirCreate(backupDir)
        SplitPath(filePath, &fName)
        timestamp := FormatTime(, "yyyyMMdd_HHmmss") . "_" . A_MSec
        destPath  := backupDir . "\" . fName . "." . timestamp . ".bak"
        FileCopy(filePath, destPath, 1)
        if (!FileExist(destPath) || FileGetSize(destPath) != FileGetSize(filePath))
            return false
    } catch {
        return false
    }
    try PruneBackups(fName)
    return true
}

PruneBackups(baseName) {
    global backupDir, config
    maxFiles := config["Performance"]["MaxBackupFiles"]
    backups  := []
    loop files, backupDir . "\" . baseName . ".*.bak" {
        backups.Push([A_LoopFileFullPath, A_LoopFileTimeCreated])
    }
    loop backups.Length - 1 {
        i := A_Index + 1
        while (i > 1 && backups[i][2] < backups[i-1][2]) {
            tmp           := backups[i]
            backups[i]    := backups[i-1]
            backups[i-1]  := tmp
            i--
        }
    }
    while (backups.Length > maxFiles) {
        try FileDelete(backups[1][1])
        backups.RemoveAt(1)
    }
}

SortArray(arr) {
    if (arr.Length = 0)
        return []

    joined := ""
    for , val in arr
        joined .= val "`n"

    sorted_str := Sort(joined, "D`n C")

    result := StrSplit(sorted_str, "`n")
    while (result.Length > 0 && result[result.Length] = "")
        result.Pop()
    return result
}

;------------------------------------------------
; ADD NEW ENTRY FUNCTIONS
;------------------------------------------------
; v2.4.0: prefillPath = the program Alt+X found selected in File Explorer
; (no file picker then). It is checked exactly like a picked file.
AddNewLauncher(prefillPath := "") {
    global launcherPath, loadedLaunchers
    shortcut := PromptShortcut(
        (prefillPath != "")
            ? "Shortcut name to open this app:`n" . NoMnemonic(prefillPath) . "`n`nExample: 'word'"
            : "Enter shortcut trigger name:`n`nExample: 'word' to open Microsoft Word",
        "Add App Launcher", &instant)
    if (shortcut = "")
        return
    if (!CheckGlobalConflict(shortcut))
        return
    selectedFile := (prefillPath != "") ? prefillPath
        : FileSelect(1, A_ProgramFiles, "Select Application Executable",
                     "Applications (*.exe; *.lnk)")
    if (selectedFile = "")
        return
    ; IsAllowedTarget resolves .lnk files and checks what they point to
    if (!IsAllowedTarget(selectedFile))
        return
    SaveEntry(launcherPath, shortcut, selectedFile, LoadLaunchers,
              "App Launcher Added", "'" . shortcut . "' saved", instant)
}

; v2.4.0: prefillPath = the document or folder Alt+X found selected
AddDocumentLauncher(prefillPath := "") {
    global launcherPath, loadedLaunchers
    isDir := (prefillPath != "") && InStr(FileExist(prefillPath), "D")
    shortcut := PromptShortcut(
        (prefillPath != "")
            ? "Shortcut name to open this " . (isDir ? "folder" : "document") . ":`n"
              . NoMnemonic(prefillPath) . "`n`nExample: '" . (isDir ? "taxes" : "resume") . "'"
            : "Enter shortcut name for the document:`n`nExample: 'resume'",
        isDir ? "Add Folder Launcher" : "Add Document Launcher", &instant)
    if (shortcut = "")
        return
    if (!CheckGlobalConflict(shortcut))
        return
    selectedFile := (prefillPath != "") ? prefillPath
        : FileSelect(1, A_MyDocuments, "Select Document",
                     "Documents (*.doc;*.docx;*.pdf;*.txt;*.xlsx;*.pptx;*.csv)")
    if (selectedFile = "")
        return
    if (!IsAllowedTarget(selectedFile))
        return
    SaveEntry(launcherPath, shortcut, selectedFile, LoadLaunchers,
              "Document Launcher Added", "'" . shortcut . "' saved", instant)
}

;----------------------------------------------
; TARGET VALIDATION
;----------------------------------------------
; Splits a launcher target into the program/file path and any arguments.
; Handles quoted paths, unquoted paths containing spaces
; (C:\Program Files (x86)\App\app.exe --flag) and bare names (calc.exe).
SplitTarget(t, &path, &args) {
    t    := Trim(t)
    path := t
    args := ""
    if (RegExMatch(t, '^"([^"]+)"\s*(.*)$', &m)) {
        path := m[1]
        args := m[2]
        return
    }
    if (FileExist(t))
        return
    ; Unquoted path followed by arguments: find the shortest prefix
    ; (ending at a space) that is an existing file.
    pos := 0
    while (pos := InStr(t, " ", , pos + 1)) {
        cand := SubStr(t, 1, pos - 1)
        attr := FileExist(cand)
        if (attr != "" && !InStr(attr, "D")) {
            path := cand
            args := LTrim(SubStr(t, pos + 1))
            return
        }
    }
    ; File not present right now (e.g. offline drive) - split after .exe/.lnk
    if (RegExMatch(t, "i)^(.+?\.(?:exe|lnk))\s+(.*)$", &m)) {
        path := m[1]
        args := m[2]
    }
}

; Returns true if a launcher target is safe to save (action = "add"),
; to import from a CSV file (action = "import") or to run (action =
; "launch"). Launchers are checked again every time they fire, so a target
; written into launchers.ahk by anything other than this script (a sync
; conflict, another program, a hand edit) is still checked.
; keepScheme: "http" = the caller already had the user approve an http://
; address; "existing" = the target is already saved and unchanged (a rename
; in Edit Shortcuts), so older http:// and ftp:// launchers keep working.
IsAllowedTarget(target, action := "add", depth := 0, keepScheme := "") {
    global config
    raw     := Trim(target)
    cleaned := StrLower(raw)
    verb    := (action = "launch") ? "launch" : "add"

    if (cleaned = "")
        return false

    ; Block environment variable references like %comspec%
    if (RegExMatch(cleaned, "%\w+%")) {
        MsgBox("Environment variable references (e.g. %comspec%) are not permitted.`n" .
               "Use a full path instead.`n`n" . raw,
               "Security Block", "Icon!")
        return false
    }

    ; v2.3.0: {chrome:email}https://... = open in that Chrome profile. The
    ; email must be a plain address and the rest a web address, which then
    ; gets every normal link check below.
    if (SubStr(cleaned, 1, 8) = "{chrome:") {
        if (!SplitChromeTarget(raw, &cEmail, &cUrl) || !IsSafeChromeEmail(cEmail)) {
            MsgBox("The Chrome profile part of this launcher isn't valid. It must look like`n" .
                   "   {chrome:name@example.com}https://example.com`n`n" . raw,
                   "Security Block", "Icon!")
            return false
        }
        if (!IsSafeChromeUrl(cUrl)) {
            MsgBox("A Chrome profile can only be set for a web address (https://...) " .
                   "with no spaces or quote marks in it.`n`n" . raw,
                   "Security Block", "Icon!")
            return false
        }
        return IsAllowedTarget(cUrl, action, depth, keepScheme)
    }

    ; ftp:// isn't used by any feature and is unencrypted: refused for new
    ; and imported launchers. One that is already saved still works.
    if (RegExMatch(cleaned, "^ftp://")) {
        if (action = "launch" || keepScheme = "existing")
            return true
        MsgBox("ftp:// links are not permitted for new launchers - they are not encrypted.`n" .
               "Use an https:// address instead.`n`n" . raw,
               "Security Block", "Icon!")
        return false
    }

    ; http:// is not encrypted: a new launcher needs a clear yes first.
    ; (Imports ask in ReviewImportedLauncher; saved ones keep working.)
    if (RegExMatch(cleaned, "^http://")) {
        if (action = "add" && keepScheme = ""
            && MsgBox("This address uses http://, so the connection is not encrypted - " .
                      "what you send or see there could be read or changed on the way.`n`n" .
                      raw . "`n`nUse an https:// address if the site has one. Add it anyway?",
                      "Unencrypted Link", "YesNo Icon! Default2") != "Yes")
            return false
        return true
    }

    ; Web and email links open in the browser / mail client
    if (RegExMatch(cleaned, "^(https://|mailto:)"))
        return true

    ; Protocol handlers such as ms-screenclip:  (two or more letters, so a
    ; drive letter like C: is not mistaken for a protocol)
    if (RegExMatch(cleaned, "^([a-z][a-z0-9+.\-]+):", &pm)) {
        for , proto in config["Security"]["BlockedProtocols"] {
            if (pm[1] = proto) {
                MsgBox("Blocked protocol: '" . proto . ":'`n" .
                       "Only web links, email, normal programs, documents and folders are permitted.`n`n" . raw,
                       "Security Block", "Icon!")
                return false
            }
        }
        if (action != "launch") {
            known := false
            for , proto in config["Security"]["KnownProtocols"] {
                if (pm[1] = proto) {
                    known := true
                    break
                }
            }
            ; An import shows every link like this in its review window
            ; (ImportLauncherKind "protocol") - don't ask twice
            if (!known && action != "import" && MsgBox("This launcher uses a '" . pm[1] . ":' link, which hands the " .
                       "address to another program on your PC.`n`n" . raw . "`n`n" .
                       "Only add it if you trust where it came from. Add it?",
                       "Unfamiliar Link Type", "YesNo Icon!") != "Yes")
                return false
        }
        return true
    }

    ; Local program, document or folder
    SplitTarget(raw, &path, &args)

    ; Run() does not go through a command shell, so these characters can't
    ; chain commands - but there's no legitimate reason for them in launcher
    ; arguments, so refuse them as a precaution.
    if (args != "" && RegExMatch(args, "[&|<>]")) {
        MsgBox("The characters & | < > are not permitted in launcher arguments.`n`n" . raw,
               "Security Block", "Icon!")
        return false
    }

    ; Arguments change what a program does, so show them before adding
    ; (an import or a hand-typed target; the file picker never adds any).
    ; An imported .exe/.lnk shows its arguments in the review window
    ; instead (ImportLauncherKind) - only one question for one launcher.
    ; Any other imported target with arguments isn't reviewed, so it's
    ; still asked about here.
    if (args != "" && action != "launch"
        && !(action = "import" && RegExMatch(path, "i)\.(exe|lnk)$"))
        && MsgBox("This launcher runs:`n   " . path . "`nwith these extra instructions:`n   " . args .
                  "`n`nOnly add it if you trust where it came from. Add it?",
                  "Launcher With Extra Instructions", "YesNo Icon!") != "Yes")
        return false

    if (DirExist(path))
        return true    ; folders open in File Explorer

    SplitPath(path, &fileName, , &ext)
    ext := StrLower(ext)
    allowed := false
    for , okExt in config["Security"]["AllowedExtensions"] {
        if (ext = okExt) {
            allowed := true
            break
        }
    }
    if (!allowed) {
        MsgBox("File type '" . (ext = "" ? "(none)" : "." . ext) . "' is not permitted as a launcher target.`n`n" .
               "Launchers can open programs (.exe), shortcuts (.lnk), common documents, " .
               "media files and folders. Scripts and installers are blocked.`n`n" . raw,
               "Security Block", "Icon!")
        return false
    }

    ; A .lnk can point anywhere - check what it actually opens
    if (ext = "lnk" && depth >= 2) {
        MsgBox("This shortcut points to another shortcut, which points to another.`n" .
               "Point the launcher at the program itself instead.`n`n" . raw,
               "Security Block", "Icon!")
        return false
    }
    if (ext = "lnk") {
        ; A deleted .lnk at launch: let LaunchTarget report it as missing
        if (action = "launch" && InStr(path, "\") && !FileExist(path))
            return true
        lnkTarget := "", lnkArgs := ""
        try FileGetShortcut(path, &lnkTarget, , &lnkArgs)
        if (lnkTarget = "") {
            ; Windows can't say what it opens (some installers make Start menu
            ; shortcuts like this), so it can't be checked: refused. The
            ; advanced setting allows one after a warning, but never for an
            ; import - a file from elsewhere is exactly where this matters.
            if (!config["Security"]["AllowUncheckedShortcuts"] || action = "import") {
                MsgBox("Windows can't tell what this shortcut opens, so it can't be checked " .
                       "and is not permitted.`n`n" . raw .
                       "`n`nPoint the launcher at the program (.exe) itself instead.",
                       "Security Block", "Icon!")
                return false
            }
            if (action != "launch"
                && MsgBox("Windows can't tell what this shortcut opens, so it can't be checked.`n`n" .
                          raw . "`n`nOnly add it if you made it yourself or trust where it came from. " .
                          "Add it anyway?", "Unchecked Shortcut", "YesNo Icon!") != "Yes")
                return false
            return true
        }
        ; A shortcut can carry hidden extra instructions - show them
        if (lnkArgs != "" && action != "launch" && action != "import"   ; import: review window
            && MsgBox("This shortcut runs:`n   " . lnkTarget . "`nwith these extra instructions:`n   " .
                      lnkArgs . "`n`nOnly add it if you trust where it came from. Add it?",
                      "Shortcut With Extra Instructions", "YesNo Icon!") != "Yes")
            return false
        if (StrLower(lnkTarget) != StrLower(path))
            return IsAllowedTarget(lnkTarget, action, depth + 1, keepScheme)
        return true
    }

    ; Ask before adding or running powerful system tools. An import shows
    ; this warning in its review window instead (one question per launcher).
    if (config["Security"]["ConfirmDangerousTargets"] && action != "import"
        && IsPowerfulSystemTarget(path, action != "launch")) {
        question := (verb = "launch")
            ? "Are you sure you want to run it?"
            : "Are you sure you want to add this launcher?"
        if (MsgBox("Warning: This target is a powerful system program.`n`n" .
                   raw . "`n`n" . question,
                   "Security Warning", "YesNo Icon!") != "Yes")
            return false
    }

    return true
}

;---------------------------------------------
; True for cmd.exe, powershell.exe and the other tools that can run
; anything. With anySystemFolder (when adding or importing), also for any
; other program in the Windows system folders - not checked on every
; launch, where it would nag about ordinary tools like notepad.exe.
IsPowerfulSystemTarget(path, anySystemFolder := true) {
    static dangerousExes := ["cmd.exe", "powershell.exe", "pwsh.exe", "wscript.exe",
                             "cscript.exe", "mshta.exe", "regsvr32.exe", "rundll32.exe",
                             "msiexec.exe", "wmic.exe", "forfiles.exe", "regedit.exe",
                             "certutil.exe", "bitsadmin.exe", "schtasks.exe", "reg.exe"]
    SplitPath(path, &fileName)
    lowName := StrLower(fileName)
    for , exe in dangerousExes
        if (lowName = exe)
            return true
    if (anySystemFolder)
        for , dir in ["\system32\", "\syswow64\", "\sysnative\"]
            if (InStr(StrLower(path), dir))
                return true
    return false
}

;---------------------------------------------
; v2.4.0: prefill = the web address or email Alt+X found highlighted. It
; is shown in the address box to check or change, then checked as usual.
AddWebLauncher(prefill := "") {
    global launcherPath, loadedLaunchers
    shortcut := PromptShortcut(
        (prefill != "")
            ? "Shortcut name to open:`n" . NoMnemonic(SubStr(prefill, 1, 200)) . "`n`nExample: 'gmail' or 'news'"
            : "Enter trigger name:`n`nExample: 'gmail' or 'news'",
        "Web/Email Launcher", &instant)
    if (shortcut = "")
        return
    if (!CheckGlobalConflict(shortcut))
        return
    I2 := InputBox(
        "Enter URL or Email address:`n`nExamples:`nhttps://gmail.com`njohn@example.com",
        "Target Address", "w400 h160", (prefill != "") ? prefill : "https://")
    if (I2.Result = "Cancel" || I2.Value = "")
        return
    target := Trim(I2.Value)
    if (InStr(target, "@") && !InStr(target, "://") && !InStr(target, "mailto:"))
        target := "mailto:" . target
    ; Plain HTTP is unencrypted: offer HTTPS, and keep HTTP only on a clear "No"
    keep := ""
    if (RegExMatch(target, "i)^http://")) {
        result := MsgBox("This address uses http://, so the connection is not encrypted.`n`n" .
                         target . "`n`n" .
                         "Yes = use https:// instead (recommended)`n" .
                         "No = keep http:// (unencrypted)`n" .
                         "Cancel = don't add it",
                         "Unencrypted Link", "YesNoCancel Icon!")
        if (result = "Cancel")
            return
        if (result = "Yes")
            target := "https://" . SubStr(target, 8)
        else
            keep := "http"          ; approved just now - don't ask twice
    }
    if (!IsAllowedTarget(target, "add", 0, keep))
        return
    ; v2.3.0: a web address can open in a chosen Chrome profile. Asked only
    ; when Chrome has two or more profiles and one is signed in to Google.
    if (RegExMatch(target, "i)^https?://") && IsSafeChromeUrl(target)) {
        pick := PickChromeProfile(shortcut, "", "", true)
        if (!pick.ok)
            return
        target := WithChromeProfile(target, pick.email)
    }
    SaveEntry(launcherPath, shortcut, target, LoadLaunchers,
              "Web Launcher Added", "'" . shortcut . "' saved", instant)
}

; v2.2.0: AddPictureShortcut opens this window with the name already
; chosen and the picture in the text (prefill). created = pictures made
; for this window; any it doesn't end up using are deleted again.
AddNewExpansion(shortcut := "", instant := false, prefill := "", created := "") {
    global textExpansionPath, loadedExpansions
    if (!IsObject(created))
        created := []
    if (shortcut = "") {
        shortcut := PromptShortcut(
            "Enter abbreviation to expand:`n`nExample: 'addr' for your address",
            "Add Text Expansion", &instant)
        if (shortcut = "")
            return
        if (!CheckGlobalConflict(shortcut))
            return
    }

    ; v2.2.1: laid out again - wider, every button label fits on one line,
    ; and the long placeholder list moved behind "More..." so nothing is cut off
    gExp := Gui("+ToolWindow +AlwaysOnTop", "Add Text Expansion - " . shortcut)
    gExp.SetFont("s10", "Segoe UI")
    hdr := gExp.Add("Text", "x12 y12 w536", "What should '" . shortcut . "' type?")
    hdr.SetFont("s10 Bold")
    editVal := gExp.Add("Edit", "x12 y36 w536 h150 +Multi +WantReturn", prefill)
    gExp.Add("Text", "x12 y196 w536 cGray",
        "Insert at the cursor. Dates and times fill in when you use the shortcut.")
    ; Each insert button explains itself when the mouse rests on it
    InsertButton(pos, label, code, tip) {
        b := gExp.Add("Button", pos, label)
        b.OnEvent("Click", (*) => InsertIntoEdit(editVal, code))
        AddHoverTip(b, tip)
    }
    picBtn := gExp.Add("Button", "x12 y218 w128 h30", "P&icture or GIF...")
    picBtn.OnEvent("Click", (*) => InsertPicture(gExp, editVal, shortcut, created))
    AddHoverTip(picBtn, "Add a picture: snip the screen, use a copied picture, or pick a photo.`nAn animated GIF file stays moving.")
    InsertButton("x148 y218 w100 h30", FormatTime(, "yyyy-MM-dd"), "{date}",
        "The date the shortcut is used, written like this.")
    InsertButton("x256 y218 w100 h30", FormatTime(, "dd/MM/yyyy"), "{date:dd/MM/yyyy}",
        "The date the shortcut is used, written like this.")
    InsertButton("x364 y218 w80 h30", FormatTime(, "HH:mm"), "{time}",
        "The time the shortcut is used, written like this.")
    InsertButton("x452 y218 w96 h30", FormatTime(, "h:mm tt"), "{time:h:mm tt}",
        "The time the shortcut is used, written like this.")
    InsertButton("x12 y254 w128 h30", "Fill-in spot", "{cursor}",
        "After the text is typed, your cursor waits here so you can fill in a name or detail.`n" .
        "Example: Dear {cursor}, ... puts the cursor right after 'Dear '.")
    InsertButton("x148 y254 w128 h30", "Ask a question", "{prompt:Question?}",
        "When you use the shortcut, a box asks this question and types your answer here.`n" .
        "Change 'Question?' to your own question.")
    InsertButton("x284 y254 w128 h30", "Clipboard text", "{clip}",
        "Types whatever text you last copied (Ctrl+C).")
    moreBtn := gExp.Add("Button", "x420 y254 w128 h30", "M&ore...")
    moreBtn.OnEvent("Click", (*) => (gExp.Opt("+OwnDialogs"), MsgBox(PlaceholderHelpText(), "Placeholders", "Iconi")))
    AddHoverTip(moreBtn, "Every code you can use in a shortcut, with what it does.")
    gExp.Add("Text", "x12 y296 w536 h1 0x10")               ; a thin line
    saveBtn := gExp.Add("Button", "x12 y308 w110 h30", "&Save")
    saveBtn.OnEvent("Click", DoSave)
    gExp.Add("Button", "x130 y308 w110 h30", "&Preview")
        .OnEvent("Click", (*) => (gExp.Opt("+OwnDialogs"), MsgBox(UnshieldBraces(ResolvePlaceholders(editVal.Value)),
                                        "Preview", "Iconi")))
    gExp.Add("Button", "x248 y308 w110 h30", "Cancel")
        .OnEvent("Click", CloseUnsaved)
    gExp.OnEvent("Close", CloseUnsaved)
    ; About storage on disk only - expanding itself keeps its privacy protections
    gExp.Add("Text", "x12 y348 w536 h36 cGray",
        "Shortcuts are saved on this PC as readable text. Don't store passwords, " .
        "2FA codes, banking logins or other secrets in them.")
    gExp.Show("w560 h392")
    editVal.Focus()
    if (prefill != "")
        SendMessage(0xB1, StrLen(prefill), StrLen(prefill), editVal)   ; caret after the picture

    ; Cancel / close: pictures made here and not used anywhere are removed
    CloseUnsaved(*) {
        gExp.Destroy()
        DeleteUnusedPictures(created)
    }

    DoSave(*) {
        expansion := editVal.Value
        if (expansion = "") {
            MsgBox("Expansion text cannot be empty.", "Validation", "Icon!")
            return
        }
        ; Keep the window open until the save has worked, so a failed save
        ; (file locked, disk full) never loses what was typed
        gExp.Opt("+OwnDialogs")
        saveBtn.Enabled := false
        ; The notice names the shortcut only - expansion text may be private
        ok := SaveEntry(textExpansionPath, shortcut, expansion, LoadTextExpansions,
                        "Expansion Added", "'" . shortcut . "' saved", instant)
        if (ok) {
            gExp.Destroy()
            DeleteUnusedPictures(created)     ; e.g. a picture added, then deleted from the text
            return
        }
        saveBtn.Enabled := true
        editVal.Focus()
    }
}

;------------------------------------------------
; FORM BUILDER (v2.2.2)
;------------------------------------------------
; Builds a form-filling shortcut without typing any codes. You list the
; form's fields top to bottom and say what goes in each: always the same
; text, ask me each time, today's date, or skip. The builder writes an
; ordinary text expansion with Tab between the fields, e.g.
;   {prompt:Patient name?}{key:{Tab}}{date:MM/dd/yyyy}{key:{Tab}}Dr. Smith
; To use it: click in the form's first box and type the shortcut. Every
; question is asked first, then the whole form fills in one go.
AddFormShortcut(*) {
    global textExpansionPath
    instant := false
    shortcut := PromptShortcut(
        "Name for this form shortcut (what you'll type in the form's first box):`n`n" .
        "Example: intakeF  or  recreqF",
        "New Form Shortcut", &instant)
    if (shortcut = "")
        return
    if (!CheckGlobalConflict(shortcut))
        return

    dateUS := FormatTime(, "MM/dd/yyyy")
    kinds := ["Always type this:", "Ask me each time", "Today's date (" . dateUS . ")", "Skip this field"]
    fields := []                                   ; each: {name, kind, text}

    g := Gui("+AlwaysOnTop", "Form Builder - " . shortcut)
    g.SetFont("s10", "Segoe UI")
    g.BackColor := "FFFFFF"
    hd := g.Add("Text", "x14 y12 w600", "Fill out the same form every time")
    hd.SetFont("s12 Bold c1A4FA0")
    g.Add("Text", "x14 y+6 w600",
        "1.  Add the form's fields in order, top to bottom - the same order Tab moves through them.`n" .
        "2.  For each one, choose what goes in it.`n" .
        "3.  To use it: click in the form's first box and type " . shortcut . ".  Any questions come first,`n" .
        "     then the whole form fills in.")
    g.Add("Text", "x14 y+6 w600 cGray",
        "Tip: Chrome already fills plain name-and-address forms. Use this for the forms you fill again`n" .
        "and again at work - intake, referrals, records requests - in any program, not just Chrome.")

    lv := g.Add("ListView", "x14 y+10 w600 h170 -Multi NoSortHdr", ["#", "Field", "What goes in it"])
    lv.ModifyCol(1, 34), lv.ModifyCol(2, 200), lv.ModifyCol(3, 340)

    g.Add("Text", "x14 y+12 w100", "Field name:")
    edName := g.Add("Edit", "x120 yp-3 w200")
    g.Add("Text", "x334 yp+3 w60", "Fills with:")
    ddKind := g.Add("DropDownList", "x400 yp-3 w214 Choose1", kinds)
    g.Add("Text", "x14 y+10 w100", "Text to type:")
    edText := g.Add("Edit", "x120 yp-3 w494")
    ddKind.OnEvent("Change", (*) => (edText.Enabled := (ddKind.Value = 1)))

    g.Add("Button", "x14 y+10 w120 h30 Default", "&Add Field").OnEvent("Click", AddField)
    g.Add("Button", "x+8 w100 h30", "&Remove").OnEvent("Click", RemoveField)
    g.Add("Button", "x+8 w100 h30", "Move &Up").OnEvent("Click", (*) => MoveField(-1))
    g.Add("Button", "x+8 w110 h30", "Move &Down").OnEvent("Click", (*) => MoveField(1))

    cbEnter := g.Add("Checkbox", "x14 y+14 w600",
        "Press Enter at the end (submits the form - leave off to check it first)")
    cbSlow := g.Add("Checkbox", "x14 y+6 w600",
        "Slow form: wait a moment between fields (for web pages that lag)")

    g.Add("Text", "x14 y+10 w600 h1 0x10")
    saveBtn := g.Add("Button", "x14 y+10 w110 h30", "&Save")
    saveBtn.OnEvent("Click", DoSave)
    g.Add("Button", "x+8 w110 h30", "&Preview").OnEvent("Click", DoPreview)
    g.Add("Button", "x+8 w110 h30", "Cancel").OnEvent("Click", (*) => g.Destroy())
    g.OnEvent("Close",  (*) => g.Destroy())
    g.OnEvent("Escape", (*) => g.Destroy())
    g.Add("Text", "x14 y+10 w600 cGray",
        "Saved as a normal text shortcut: change it later in Edit Shortcuts (Alt+E). Don't put passwords in it.")
    g.Show()
    edName.Focus()

    Describe(f) {
        switch f.kind {
            case 1: return "Always: " . f.text
            case 2: return "Ask me: " . Question(f)
            case 3: return "Today's date"
            default: return "(skip)"
        }
    }

    Question(f) => RegExMatch(f.name, "\?$") ? f.name : f.name . "?"

    Refresh(sel := 0) {
        lv.Delete()
        for i, f in fields
            lv.Add(i = sel ? "Select Focus Vis" : "", i, f.name, Describe(f))
    }

    AddField(*) {
        g.Opt("+OwnDialogs")
        name := Trim(edName.Value)
        txt  := edText.Value
        k    := ddKind.Value
        if (name = "") {
            MsgBox("Type the field's name first (for example: Patient name).", "Form Builder", "Icon!")
            edName.Focus()
            return
        }
        ; Braces and | would be read as codes - keep form text plain
        if (RegExMatch(name, "[{}|]") || (k = 1 && RegExMatch(txt, "[{}]"))) {
            MsgBox("Please leave out the characters  {  }  |  - they have a special meaning in shortcuts.",
                   "Form Builder", "Icon!")
            return
        }
        if (k = 1 && txt = "") {
            MsgBox("Type the text this field should always get, or choose `"Ask me each time`".",
                   "Form Builder", "Icon!")
            edText.Focus()
            return
        }
        fields.Push({name: name, kind: k, text: (k = 1 ? txt : "")})
        Refresh(fields.Length)
        edName.Value := "", edText.Value := ""
        edName.Focus()
    }

    RemoveField(*) {
        r := lv.GetNext()
        if (!r)
            return
        fields.RemoveAt(r)
        Refresh(Min(r, fields.Length))
    }

    MoveField(dir) {
        r := lv.GetNext()
        n := r + dir
        if (!r || n < 1 || n > fields.Length)
            return
        tmp := fields[r], fields[r] := fields[n], fields[n] := tmp
        Refresh(n)
    }

    Build() {
        out := ""
        tab := (cbSlow.Value ? "{wait:400}" : "") . "{key:{Tab}}"
        for i, f in fields {
            if (i > 1)
                out .= tab
            switch f.kind {
                case 1: out .= f.text
                case 2: out .= "{prompt:" . Question(f) . "}"
                case 3: out .= "{date:MM/dd/yyyy}"
            }
        }
        if (cbEnter.Value)
            out .= "{key:{Enter}}"
        else
            out .= "{wait:50}"      ; ends on a step, so no stray space lands in the last field
        return out
    }

    DoPreview(*) {
        g.Opt("+OwnDialogs")
        if (fields.Length = 0) {
            MsgBox("Add at least one field first.", "Form Builder", "Iconi")
            return
        }
        msg := "When you type " . shortcut . " in the form's first box:`n`n"
        asks := 0
        for , f in fields
            asks += (f.kind = 2)
        if (asks)
            msg .= "First it asks " . asks . (asks = 1 ? " question" : " questions") . ". Then:`n"
        for i, f in fields
            msg .= "   " . i . ".  " . f.name . "  =  " . Describe(f) . "`n"
        msg .= cbEnter.Value ? "`nThen it presses Enter to submit." : "`nIt stops there, so you can check before you submit."
        MsgBox(msg, "Preview - " . shortcut, "Iconi")
    }

    DoSave(*) {
        g.Opt("+OwnDialogs")
        if (fields.Length = 0) {
            MsgBox("Add at least one field first.", "Form Builder", "Icon!")
            return
        }
        saveBtn.Enabled := false
        ok := SaveEntry(textExpansionPath, shortcut, Build(), LoadTextExpansions,
                        "Form Shortcut Added", "'" . shortcut . "' saved", instant)
        if (ok) {
            g.Destroy()
            return
        }
        saveBtn.Enabled := true
    }
}

; Hover help for buttons: AddHoverTip(ctrl, "text") shows the text while
; the mouse rests on that control. One WM_MOUSEMOVE handler for all
; windows; a short timer hides the tip once the mouse leaves the control.
global hoverTips := Map()
global hoverTipHwnd := 0
AddHoverTip(ctrl, text) {
    global hoverTips
    static hooked := false
    hoverTips[ctrl.Hwnd] := text
    if (!hooked) {
        OnMessage(0x200, HoverTipMove)        ; WM_MOUSEMOVE
        hooked := true
    }
    return ctrl
}
HoverTipMove(wParam, lParam, msg, hwnd) {
    global hoverTips, hoverTipHwnd
    if (hwnd = hoverTipHwnd)
        return
    if (!hoverTips.Has(hwnd)) {
        if (hoverTipHwnd)                     ; moved onto another part of our window
            HoverTipHide()
        return
    }
    hoverTipHwnd := hwnd
    ToolTip(hoverTips[hwnd], , , 19)
    SetTimer(HoverTipCheck, 250)
}
HoverTipCheck() {
    global hoverTips, hoverTipHwnd
    over := 0
    try MouseGetPos(, , , &over, 2)
    if (over = hoverTipHwnd)
        return
    HoverTipHide()
}
HoverTipHide() {
    global hoverTips, hoverTipHwnd
    ToolTip(, , , 19)
    hoverTipHwnd := 0
    SetTimer(HoverTipCheck, 0)
    ; Forget controls whose windows are gone
    gone := []
    for h in hoverTips {
        if (!DllCall("IsWindow", "Ptr", h))
            gone.Push(h)
    }
    for , h in gone
        hoverTips.Delete(h)
}

; Every placeholder, for the "More..." button in the Add Text window
PlaceholderHelpText() {
    return "DATE AND TIME`n"
        . "   {date}   {date:dd/MM/yyyy}   {date:locale}`n"
        . "   {date:+7} = a week from today`n"
        . "   {time}   {time:h:mm tt}`n"
        . "   {day}   {month}   {year}`n`n"
        . "CLIPBOARD AND QUESTIONS`n"
        . "   {clip} = the copied text`n"
        . "   {clip:trim}   {clip:lower}   {clip:upper}   {clip:100}`n"
        . "   {prompt:Question?} = ask when used`n"
        . "   {prompt:Question?|default answer}`n`n"
        . "CURSOR`n"
        . "   {cursor} = fill-in spot: the cursor waits here`n"
        . "   {cursor:5} = 5 characters left of the end`n`n"
        . "PICTURES`n"
        . "   {image:logo.png} = paste a saved picture`n"
        . "   {image:hello.gif} = paste an animated GIF`n`n"
        . "WHO AND WHERE`n"
        . "   {user} = login name     {comp} = computer name`n`n"
        . "KEYS AND STEPS`n"
        . "   {key:F6} = press a key     {key:^s} = Ctrl+S`n"
        . "   {key:{Tab}} = Tab     {wait:500} = pause 0.5 s`n"
        . "   {focus:Notepad} = switch to that window"
}

;------------------------------------------------
; CAPTURE SELECTED TEXT AS EXPANSION
;------------------------------------------------
CaptureSelectedText() {
    global textExpansionPath, loadedExpansions, allowCapture, privateTyping, prefsPath

    ; Capture has to ask the other app to Copy (Ctrl+C). That app puts the
    ; text on the normal clipboard WITHOUT the privacy markers this script
    ; uses for its own pastes, so Windows clipboard history (Win+V), cloud
    ; clipboard sync or a clipboard manager may keep a copy - even though
    ; the old clipboard is put back afterwards. This script can't prevent
    ; that, so it says so: it can be turned off in the tray menu, and with
    ; "Type expansions directly" on (clinical use) it asks every time.
    if (!allowCapture) {
        MsgBox("Alt+C capture is turned off (tray menu > Settings > Privacy).`n`n" .
               "Use Alt+T and type or paste the text instead.", "Capture Off", "Iconi")
        return
    }
    warned := ""
    try warned := IniRead(prefsPath, "Privacy", "CaptureWarned", "0")
    if (privateTyping || warned != "1") {
        msg := "Alt+C copies your selection with the other app's normal Copy.`n`n"
        msg .= "Windows clipboard history (Win+V), cloud clipboard and clipboard "
        msg .= "managers may keep a copy of it.`n`n"
        msg .= "Don't use Alt+C for confidential text (passwords, account numbers, "
        msg .= "patient or client details) - "
        msg .= "use Alt+T and type it instead.`n`nCapture the selection now?"
        if (MsgBox(msg, "Capture Uses the Clipboard", "YesNo Icon! Default2") != "Yes")
            return
        try IniWrite("1", prefsPath, "Privacy", "CaptureWarned")
    }

    ; The old clipboard is put back only if nothing has changed the
    ; clipboard since the last step this script controls (Windows counts
    ; every change: GetClipboardSequenceNumber) - so something copied in
    ; the meantime is never overwritten
    clipSaved := ClipboardAll()
    A_Clipboard := ""
    seqCleared := DllCall("GetClipboardSequenceNumber", "UInt")
    Send("^c")
    if (!ClipWait(config["Performance"]["ClipWaitTimeout"])) {
        if (DllCall("GetClipboardSequenceNumber", "UInt") = seqCleared)
            A_Clipboard := clipSaved
        MsgBox("No text was selected.`n`nHighlight some text first, then press Alt+C.",
               "Nothing Selected", "Iconi")
        return
    }
    selectedText := A_Clipboard
    seqCopied := DllCall("GetClipboardSequenceNumber", "UInt")
    Sleep(50)                ; let the other app finish its Copy
    if (DllCall("GetClipboardSequenceNumber", "UInt") = seqCopied)
        A_Clipboard := clipSaved

    if (Trim(selectedText) = "") {
        MsgBox("No text was selected.`n`nHighlight some text first, then press Alt+C.",
               "Nothing Selected", "Iconi")
        return
    }
    ShowCaptureWindow(selectedText)
}

; The "name this text" window of Alt+C, also used by Alt+X (v2.4.0)
ShowCaptureWindow(selectedText) {
    global textExpansionPath
    preview := StrLen(selectedText) > 150
               ? SubStr(selectedText, 1, 147) . "..."
               : selectedText

    gCap := Gui("+ToolWindow +AlwaysOnTop", "Capture Text as Expansion")
    gCap.SetFont("s10", "Segoe UI")
    gCap.Add("Text", "x10 y10 w440 cGray", "Captured text:")
    previewCtrl := gCap.Add("Edit", "x10 y30 w440 h80 +ReadOnly +Multi", preview)
    previewCtrl.SetFont("s9", "Consolas")
    gCap.Add("Text", "x10 y120 w440", "Enter a shortcut trigger for this text:")
    scEdit := gCap.Add("Edit", "x10 y142 w440 h24")
    instCb := InstantCheckbox(gCap, "x10 y174")
    saveBtn := gCap.Add("Button", "x10 y222 w120 h28", "Save")
    saveBtn.OnEvent("Click", DoCaptureSave)
    gCap.Add("Button", "x138 y222 w120 h28", "Cancel")
        .OnEvent("Click", (*) => gCap.Destroy())
    gCap.Show("w460 h262")
    scEdit.Focus()

    DoCaptureSave(*) {
        gCap.Opt("+OwnDialogs")
        shortcut := Trim(scEdit.Value)
        instant  := StripInstantSuffix(&shortcut) || instCb.Value
        if (shortcut = "") {
            MsgBox("Please enter a shortcut name.", "Required", "Icon!")
            return
        }
        if (!IsValidShortcut(shortcut)) {
            MsgBox("Invalid shortcut. Cannot be empty or contain the | character.",
                   "Invalid", "Icon!")
            return
        }
        if (!CheckGlobalConflict(shortcut))
            return
        ; Keep the window (and the captured text) until the save has worked,
        ; so a failed save can simply be tried again
        saveBtn.Enabled := false
        ; The notice names the shortcut only - captured text may be private
        if (SaveEntry(textExpansionPath, shortcut, selectedText, LoadTextExpansions,
                      "Expansion Captured", "'" . shortcut . "' saved", instant)) {
            gCap.Destroy()
            return
        }
        saveBtn.Enabled := true
        scEdit.Focus()
    }
}

;------------------------------------------------
; ADD ANYTHING - ALT+X (v2.4.0)
;------------------------------------------------
; One key for every kind of shortcut (X = multiple). It looks at what is
; selected and opens the matching Add window, already filled in:
;   - a file or folder selected in File Explorer -> app / document /
;     folder launcher. Read from Explorer itself: no clipboard.
;   - a highlighted web address                  -> website launcher
;   - a highlighted email address                -> asks: type it, or
;                                                   start an email to it
;   - other highlighted text                     -> text expansion (Alt+C)
;   - nothing                                    -> a small window to pick
;                                                   the kind
; Highlighted text can only be read with the other app's Copy, so Alt+C's
; privacy rules apply: with capture off or "Type expansions directly" on,
; Alt+X never copies; it opens the pick-the-kind window instead. Whatever
; is found only fills in the box: every target is still checked exactly
; as when it is added by hand (IsAllowedTarget), and nothing is saved
; until a name is given.
SmartAdd() {
    global allowCapture, privateTyping, prefsPath
    hwnd := WinExist("A")
    cls  := ""
    pid  := 0
    try cls := WinGetClass("ahk_id " . hwnd)
    try pid := WinGetPID("ahk_id " . hwnd)

    ; One of this script's own windows is in front: nothing to look at
    if (!hwnd || pid = ProcessExist())
        return ShowAddChooser()

    ; 1. File Explorer: ask Explorer what is selected
    if (cls = "CabinetWClass" || cls = "ExploreWClass") {
        paths := ExplorerSelection(hwnd)
        if (paths.Length > 1) {
            MsgBox("More than one item is selected.`n`n" .
                   "Select just one file or folder, then press Alt+X.",
                   "Add a Shortcut", "Iconi")
            return
        }
        if (paths.Length = 1)
            return AddFromPath(paths[1])
        return ShowAddChooser()
    }

    ; 2. Highlighted text (or a file on the desktop): needs Copy
    if (!allowCapture || privateTyping)
        return ShowAddChooser()
    warned := "0"
    try warned := IniRead(prefsPath, "Privacy", "CaptureWarned", "0")
    if (warned != "1") {
        msg := "Alt+X looks for highlighted text with the other app's normal Copy, "
        msg .= "the same as Alt+C.`n`n"
        msg .= "Windows clipboard history (Win+V), cloud clipboard and clipboard "
        msg .= "managers may keep a copy of it. Don't use it on confidential text "
        msg .= "(passwords, account numbers, patient or client details).`n`n"
        msg .= "Files selected in File Explorer never use the clipboard.`n`n"
        msg .= "Let Alt+X and Alt+C copy highlighted text?"
        if (MsgBox(msg, "Alt+X Uses the Clipboard", "YesNo Icon! Default2") != "Yes")
            return ShowAddChooser()
        try IniWrite("1", prefsPath, "Privacy", "CaptureWarned")
        ; The question took the focus: give it back before copying
        try {
            WinActivate("ahk_id " . hwnd)
            WinWaitActive("ahk_id " . hwnd, , 1)
        }
    }
    sel := CopySelection(&isFiles)
    if (Trim(sel, " `t`r`n") = "")
        return ShowAddChooser()

    if (isFiles) {                       ; e.g. a file selected on the desktop
        paths := StrSplit(Trim(sel, "`r`n"), "`n", "`r")
        if (paths.Length > 1) {
            MsgBox("More than one item is selected.`n`n" .
                   "Select just one file or folder, then press Alt+X.",
                   "Add a Shortcut", "Iconi")
            return
        }
        return AddFromPath(paths[1])
    }

    switch ClassifySelection(sel, &target) {
        case "web":
            return AddWebLauncher(target)
        case "email":
            r := MsgBox("You highlighted an email address:`n`n" . target . "`n`n" .
                        "Yes = a shortcut that TYPES it`n" .
                        "No = a shortcut that STARTS AN EMAIL to it",
                        "Add a Shortcut", "YesNoCancel Iconi")
            if (r = "Yes")
                return ShowCaptureWindow(target)
            if (r = "No")
                return AddWebLauncher(target)
            return
        case "path":
            return AddFromPath(target)
        default:
            return ShowCaptureWindow(sel)
    }
}

; Copies the selection of the window in front and puts the old clipboard
; back - the same rules as Alt+C: it is only put back if nothing else has
; changed the clipboard in the meantime. Returns "" when nothing was
; highlighted. isFiles = true when files were copied (desktop icons);
; the text is then their paths, one per line.
CopySelection(&isFiles) {
    isFiles := false
    clipSaved := ClipboardAll()
    A_Clipboard := ""
    seqCleared := DllCall("GetClipboardSequenceNumber", "UInt")
    Send("^c")
    ; A short wait: with nothing highlighted most apps copy nothing, and
    ; the pick-the-kind window shouldn't keep you waiting
    if (!ClipWait(1)) {
        if (DllCall("GetClipboardSequenceNumber", "UInt") = seqCleared)
            A_Clipboard := clipSaved
        return ""
    }
    isFiles := DllCall("IsClipboardFormatAvailable", "UInt", 15)   ; CF_HDROP
    text := A_Clipboard
    seqCopied := DllCall("GetClipboardSequenceNumber", "UInt")
    Sleep(50)                ; let the other app finish its Copy
    if (DllCall("GetClipboardSequenceNumber", "UInt") = seqCopied)
        A_Clipboard := clipSaved
    return text
}

; What kind of shortcut highlighted text suggests: "web" (target = the
; address), "email" (target = the address), "path" (target = an existing
; file or folder) or "text"
ClassifySelection(sel, &target) {
    target := ""
    t := Trim(sel, " `t`r`n")
    ; Anything long or on several lines is text to type
    if (StrLen(t) > 2048 || RegExMatch(t, "[\r\n]"))
        return "text"
    if (RegExMatch(t, "i)^(https?://|mailto:)\S+$")) {
        target := t
        return "web"
    }
    if (RegExMatch(t, "i)^www\.[^\s/.]+\.\S+$")) {
        target := "https://" . t
        return "web"
    }
    if (RegExMatch(t, "^[^@\s<>()\[\]:;,`"]+@[^@\s<>()\[\]:;,`"]+\.[A-Za-z]{2,}$")) {
        target := t
        return "email"
    }
    p := Trim(t, '"')
    if (RegExMatch(p, "^(?:[A-Za-z]:\\|\\\\)") && FileExist(p)) {
        target := p
        return "path"
    }
    return "text"
}

; A path or address shown in a window's text: & would otherwise underline
; the next letter instead of showing ("Tom & Jerry" -> "Tom _Jerry")
NoMnemonic(t) {
    return StrReplace(t, "&", "&&")
}

; Opens the right Add window for a file or folder
AddFromPath(p) {
    attr := FileExist(p)
    if (attr = "") {
        MsgBox("That item isn't a regular file or folder on this PC, so a shortcut " .
               "can't open it.`n`n" . p, "Add a Shortcut", "Iconi")
        return
    }
    if (InStr(attr, "D"))
        return AddDocumentLauncher(p)
    SplitPath(p, , , &ext)
    ext := StrLower(ext)
    ; An Internet shortcut (.url): use the web address inside it
    if (ext = "url") {
        url := ""
        try url := Trim(IniRead(p, "InternetShortcut", "URL", ""))
        if (url != "")
            return AddWebLauncher(url)
    }
    if (ext = "exe" || ext = "lnk")
        return AddNewLauncher(p)
    return AddDocumentLauncher(p)
}

; The full paths of the items selected in a File Explorer window. Asks
; Explorer itself (Shell.Application), so the clipboard isn't used.
; Stops after 2: Alt+X adds one at a time.
ExplorerSelection(hwnd) {
    paths := []
    ; Windows 11 tabs share one window: find the tab in front
    activeTab := 0
    try activeTab := ControlGetHwnd("ShellTabWindowClass1", "ahk_id " . hwnd)
    try {
        for w in ComObject("Shell.Application").Windows {
            try {
                if (w.HWND != hwnd)
                    continue
                if (activeTab) {
                    ; SID_STopLevelBrowser, IID_IShellBrowser
                    sb := ComObjQuery(w, "{4C96BE40-915C-11CF-99D3-00AA004AE837}",
                                         "{000214E2-0000-0000-C000-000000000046}")
                    thisTab := 0
                    ComCall(3, sb, "Ptr*", &thisTab)     ; IOleWindow::GetWindow
                    if (thisTab != activeTab)
                        continue
                }
                for item in w.Document.SelectedItems {
                    paths.Push(item.Path)
                    if (paths.Length > 1)
                        break
                }
                return paths
            }
        }
    }
    return paths
}

; Alt+X with nothing selected: pick what to add. The letters work on
; their own (T, W, A, D, I, F) while this window is in front.
ShowAddChooser() {
    global allowCapture, privateTyping
    g := Gui("+AlwaysOnTop +ToolWindow", "Add a Shortcut")
    g.SetFont("s11", "Segoe UI")
    hdr := g.Add("Text", "x14 y12 w392", "What do you want to add?")
    hdr.SetFont("s11 Bold")
    items := [
        ["&Text you type often",  AddNewExpansion],
        ["&Website or email",     AddWebLauncher],
        ["&App",                  AddNewLauncher],
        ["&Document or folder",   AddDocumentLauncher],
        ["P&icture or GIF",       AddPictureShortcut],
        ["&Form",                 AddFormShortcut]
    ]
    for i, it in items {
        pos := (Mod(i, 2) = 1) ? "x14 y+8" : "x+12 yp"
        g.Add("Button", pos . " w190 h40", it[1])
            .OnEvent("Click", AddChooserPick.Bind(g, it[2]))
    }
    tip := (allowCapture && !privateTyping)
        ? "Next time, highlight text or a web address, or select a file in File " .
          "Explorer, before pressing Alt+X: it fills it in for you."
        : "Next time, select a file in File Explorer before pressing Alt+X: it " .
          "fills it in for you. (Highlighted text isn't read, because Alt+C " .
          "capture is off or Type expansions directly is on.)"
    g.SetFont("s9")
    g.Add("Text", "x14 y+12 w392 cGray", tip)
    g.SetFont("s10")
    g.Add("Button", "x306 y+10 w100 h30", "Cancel").OnEvent("Click", (*) => g.Destroy())
    g.OnEvent("Close",  (*) => g.Destroy())
    g.OnEvent("Escape", (*) => g.Destroy())
    g.Show("w420")
}

; Closes the pick window first, so the chosen Add window opens cleanly
AddChooserPick(g, fn, *) {
    g.Destroy()
    SetTimer(fn, -100)
}

;------------------------------------------------
; IMMEDIATE BACKUP
;------------------------------------------------
ImmediateBackup() {
    global launcherPath, textExpansionPath
    failed := []
    for , p in [launcherPath, textExpansionPath] {
        if (!BackupFile(p)) {
            SplitPath(p, &name)
            failed.Push(name)
        }
    }
    if (failed.Length = 0) {
        PlayFeedback("BackupSound")
        TrayTip("Backup Complete", "Both files backed up to the \backups\ folder", "Iconi")
        return
    }
    PlayFeedback("ErrorSound")
    msg := "Backup failed for:`n"
    for , name in failed
        msg .= "   " . name . "`n"
    if (failed.Length = 1)
        msg .= "`nThe other file was backed up."
    msg .= "`n`nCheck that this folder exists, isn't full and can be written to:`n" . backupDir
    MsgBox(msg, "Backup Failed", "Icon!")
}

;------------------------------------------------
; QUICK TEXT EXPANSION
;------------------------------------------------
QuickTextExpansion() {
    global loadedExpansions, hidePreviews
    prevWin := WinExist("A")      ; where the text should go
    if (loadedExpansions.Count = 0) {
        MsgBox("No text expansions defined yet.`n`nUse Alt+T to add one.",
               "No Expansions", "Iconi")
        return
    }
    items := []
    for shortcut, expansion in loadedExpansions {
        if (hidePreviews) {                 ; names only - nothing private on screen
            items.Push(shortcut)
            continue
        }
        previewText := StrReplace(StrReplace(expansion, "`r`n", " <- "), "`n", " <- ")
        preview := StrLen(previewText) > 60
                   ? SubStr(previewText, 1, 57) . "..."
                   : previewText
        items.Push(shortcut . "  ->  " . preview)
    }
    items := SortArray(items)

    gPick := Gui("+ToolWindow +AlwaysOnTop", "Quick Text Expansion")
    gPick.SetFont("s10", "Segoe UI")
    gPick.BackColor := "FFFFFF"
    gPick.Add("Text", "x10 y10 w380 cGray",
              "Search and double-click or press Enter to paste:")
    searchBox := gPick.Add("Edit", "x10 y32 w380 h24 vSearch")
    lv := gPick.Add("ListView", "x10 y62 w380 h240 -Hdr Grid", [""])
    lv.ModifyCol(1, 370)
    PopulateQuickList(lv, items, "")
    searchBox.OnEvent("Change", (*) => PopulateQuickList(lv, items, searchBox.Value))

    PasteSelected(*) {
        row := lv.GetNext(0, "Focused")
        if (!row)
            row := lv.GetNext()
        if (!row)
            return
        rowText := lv.GetText(row, 1)
        sc := Trim(StrSplit(rowText, "  ->  ")[1])
        if (loadedExpansions.Has(sc)) {
            gPick.Destroy()
            ; Go back to the window that was active before the picker, and
            ; don't type if that fails (private text, wrong window)
            if (!prevWin || !WinExist("ahk_id " . prevWin)) {
                TrayTip("Not Pasted", "The window you were typing in is gone.", "Icon!")
                return
            }
            try WinActivate("ahk_id " . prevWin)
            if (!WinWaitActive("ahk_id " . prevWin, , 1)) {
                TrayTip("Not Pasted", "Couldn't switch back to the window you were typing in.", "Icon!")
                return
            }
            Sleep(50)
            ; v2.1.9: the same path as typing the shortcut, so {date},
            ; {clip}, {cursor}, {prompt:} and {key:} steps work here too,
            ; and private typing, Undo and usage counts behave the same.
            ; (Before, the raw text was typed, placeholders and all.)
            DoExpand(loadedExpansions[sc], sc)
        }
    }

    lv.OnEvent("DoubleClick", PasteSelected)
    gPick.Add("Button", "x10 y312 w180 h28", "Paste Selected")
        .OnEvent("Click", PasteSelected)
    gPick.Add("Button", "x200 y312 w190 h28", "Cancel")
        .OnEvent("Click", (*) => gPick.Destroy())
    gPick.Show("w400 h352")
    searchBox.Focus()
}

PopulateQuickList(lv, items, filter := "") {
    lv.Delete()
    ; Fix 8: use default parameter instead of ?? operator for v2 compatibility
    for , item in items {
        if (filter = "" || InStr(item, filter))
            lv.Add("", item)
    }
    if (lv.GetCount() > 0)
        lv.Modify(1, "Select Focus")
}

;------------------------------------------------
; UNDO LAST EXPANSION
;------------------------------------------------
UndoLastExpansion() {
    global expansionHistory
    if (expansionHistory.Length = 0) {
        TrayTip("Nothing to Undo", "No recent expansions in history", "Iconi")
        return
    }
    last     := expansionHistory[expansionHistory.Length]
    ; What was really typed (Addr, addrr, "addr." after Auto Spacing) -
    ; known for this session; after a restart, the shortcut name
    original := last.Has("original") ? last["original"] : last["shortcut"]
    delCount := last.Has("length") ? last["length"] : -1
    if (delCount < 0) {
        expansionHistory.Pop()
        SaveExpansionHistory()
        TrayTip("Can't Undo",
                "'" . original . "' sent keystrokes or moved the cursor, so it can't be undone automatically.",
                "Iconi")
        return
    }
    ; v2.1.7: the expansion goes away completely - the shortcut is NOT
    ; typed back. An expansion that fires by accident means you wanted
    ; something else there, not the shortcut name (and typing it back
    ; could fire it again). A . , ! ? that Auto Spacing moved after the
    ; expansion goes too: kept alone it would be a stray mark.
    Send("{BS " . delCount . "}")
    expansionHistory.Pop()
    SaveExpansionHistory()
    TrayTip("Undone", "Removed the '" . original . "' expansion", "Iconi")
}

; typedLength = exact number of characters typed (including any trailing
; space), or -1 when the expansion can't be undone by backspacing.
RecordExpansionHistory(shortcut, original, typedLength) {
    global expansionHistory, config, appMode
    if (appMode != "full")
        return    ; Undo is a Full-mode feature - don't write history in Starter
    maxSize := config["TextExpander"]["MaxHistorySize"]
    ; Store only shortcut + timestamp + length - NOT the expanded text
    ; This protects patient data, private messages, and sensitive content
    expansionHistory.Push(Map(
        "shortcut", shortcut,
        "original", original,
        "length",   typedLength,
        "time",     A_Now
    ))
    while (expansionHistory.Length > maxSize)
        expansionHistory.RemoveAt(1)
    SaveExpansionHistory()
}

;------------------------------------------------
; EXPANSION HISTORY PERSISTENCE
;------------------------------------------------
SaveExpansionHistory() {
    global expansionHistory, historyPath
    try {
        content := ""
        for entry in expansionHistory {
            sc  := StrReplace(entry["shortcut"], "|", "[PIPE]")
            len := entry.Has("length") ? entry["length"] : 0
            content .= sc . "|" . len . "|" . entry["time"] . "`n"
        }
        SaveSideFile(historyPath, content, "undo history")
    }
}

; Saves the history / statistics files the same safe way as the shortcut
; files (temp file + atomic swap), so a failed save can't erase them. A
; failure is mentioned once per session rather than on every expansion.
SaveSideFile(path, content, what) {
    static warned := Map()
    err := ReplaceFileSafely(path, content, 0)
    if (err != "" && !warned.Has(path)) {
        warned[path] := true
        TrayTip("Save Warning", "Could not save the " . what . ".`n" . SubStr(err, 1, 150), "Icon!")
    }
}

LoadExpansionHistory() {
    global expansionHistory, historyPath, config
    expansionHistory := []
    if (!FileExist(historyPath))
        return
    try {
        maxSize := config["TextExpander"]["MaxHistorySize"]
        content := FileRead(historyPath, "UTF-8")
        for line in StrSplit(content, "`n", "`r") {
            line := Trim(line)
            if (line = "")
                continue
            parts := StrSplit(line, "|", , 3)
            if (parts.Length >= 3) {
                expansionHistory.Push(Map(
                    "shortcut", StrReplace(parts[1], "[PIPE]", "|"),
                    "length",   Integer(parts[2]),
                    "time",     parts[3]
                ))
            }
        }
        while (expansionHistory.Length > maxSize)
            expansionHistory.RemoveAt(1)
    } catch Error as err {
        ; Silent
    }
}

;------------------------------------------------
; USAGE STATS PERSISTENCE
;------------------------------------------------
SaveUsageStats() {
    global usageStats, statsPath
    try {
        content := ""
        for key, data in usageStats
            content .= key . "|" . data["count"] . "|" . data["lastUsed"] . "`n"
        SaveSideFile(statsPath, content, "usage statistics")
    }
}

LoadUsageStats() {
    global usageStats, statsPath
    usageStats := Map()
    if (!FileExist(statsPath))
        return
    try {
        content := FileRead(statsPath, "UTF-8")
        for line in StrSplit(content, "`n", "`r") {
            line := Trim(line)
            if (line = "")
                continue
            ; Each line: type|shortcut|count|lastUsed
            parts := StrSplit(line, "|", , 4)
            if (parts.Length >= 4 && IsInteger(parts[3]))
                usageStats[parts[1] . "|" . parts[2]] := Map(
                    "count",    Integer(parts[3]),
                    "lastUsed", parts[4])
        }
    } catch Error as err {
        ; Silent
    }
}

TrackUsage(shortcut, type) {
    global usageStats
    key := type . "|" . shortcut
    if (!usageStats.Has(key))
        usageStats[key] := Map("count", 0, "lastUsed", "")
    usageStats[key]["count"]++
    usageStats[key]["lastUsed"] := A_Now
    ; Stats are saved to disk by a background timer every 60 seconds
    ; rather than on every keystroke to prevent disk thrashing
}

;------------------------------------------------
; USAGE STATS GUI
;------------------------------------------------
ShowUsageStats() {
    global usageStats
    if (usageStats.Count = 0) {
        MsgBox("No usage data yet.`n`nShortcuts are tracked as you use them.",
               "Usage Statistics", "Iconi")
        return
    }
    rows := []
    for key, data in usageStats {
        parts := StrSplit(key, "|", , 2)
        rows.Push([data["count"], parts[2], parts[1], data["lastUsed"]])
    }
    loop rows.Length - 1 {
        i := A_Index + 1
        while (i > 1 && rows[i][1] > rows[i-1][1]) {
            tmp       := rows[i]
            rows[i]   := rows[i-1]
            rows[i-1] := tmp
            i--
        }
    }
    gStats := Gui("+ToolWindow +Resize", "Usage Statistics")
    gStats.SetFont("s10", "Segoe UI")
    gStats.Add("Text", "x10 y10 w560 cGray", "Most-used shortcuts (all time):")
    lv := gStats.Add("ListView", "x10 y32 w560 h320 Grid",
                     ["Shortcut", "Type", "Uses", "Last Used"])
    loop lv.GetCount("Col")
        lv.ModifyCol(A_Index, "AutoHdr")
    for row in rows {
        lastUsed := row[4] != "" ? FormatTime(row[4], "yyyy-MM-dd  HH:mm") : "-"
        lv.Add("", row[2], row[3], row[1], lastUsed)
    }
    gStats.Add("Button", "x10 y362 w120 h28", "Clear Stats")
        .OnEvent("Click", (*) => ClearStats(gStats))
    gStats.Add("Button", "x138 y362 w120 h28", "Export Stats")
        .OnEvent("Click", (*) => ExportStats(rows))
    gStats.Add("Button", "x448 y362 w120 h28", "Close")
        .OnEvent("Click", (*) => gStats.Destroy())
    gStats.OnEvent("Close",  (*) => gStats.Destroy())
    gStats.OnEvent("Escape", (*) => gStats.Destroy())
    gStats.Show("w580 h402")
}

ClearStats(gStats) {
    global usageStats
    if (MsgBox("Clear all usage statistics?", "Confirm", "YesNo Icon?") = "Yes") {
        usageStats := Map()
        SaveUsageStats()
        gStats.Destroy()
        TrayTip("Cleared", "Usage stats reset", "Iconi")
    }
}

ExportStats(rows) {
    savePath := FileSelect("S", A_ScriptDir . "\usage_stats_export.csv",
                           "Export Usage Stats", "CSV Files (*.csv)")
    if (savePath = "")
        return
    try {
        content := "Shortcut,Type,Uses,Last Used`n"
        for row in rows {
            lastUsed := row[4] != "" ? FormatTime(row[4], "yyyy-MM-dd HH:mm") : ""
            content .= EscapeCSV(row[2]) . "," . EscapeCSV(row[3]) . ","
                     . row[1] . "," . EscapeCSV(lastUsed) . "`n"
        }
        ; temp file + atomic swap: an existing export is never lost
        err := ReplaceFileSafely(savePath, content, 0)
        if (err != "")
            throw Error(err)
        TrayTip("Stats Exported", "Saved to " . savePath, "Iconi")
    } catch Error as err {
        MsgBox("Export failed: " . err.Message, "Error", "Icon!")
    }
}

;------------------------------------------------
; EXPORT TO CSV
;------------------------------------------------
ExportToCSV() {
    global loadedLaunchers, loadedExpansions, exportPath, instantExpansions, instantLaunchers
    savePath := FileSelect("S", exportPath, "Export Shortcuts to CSV",
                           "CSV Files (*.csv)")
    if (savePath = "")
        return
    try {
        content := "Type,Shortcut,Target/Expansion`n"
        for sc, target in loadedLaunchers
            content .= "Launcher," . EscapeCSV(sc . (instantLaunchers.Has(sc) ? "$$" : "")) . "," . EscapeCSV(target) . "`n"
        for sc, exp in loadedExpansions
            content .= "Expansion," . EscapeCSV(sc . (instantExpansions.Has(sc) ? "$$" : "")) . "," . EscapeCSV(exp) . "`n"
        ; temp file + atomic swap: an existing export is never lost
        err := ReplaceFileSafely(savePath, content, 0)
        if (err != "")
            throw Error(err)
        MsgBox("Exported " . (loadedLaunchers.Count + loadedExpansions.Count) .
               " shortcuts to:`n" . savePath, "Export Complete", "Iconi")
    } catch Error as err {
        MsgBox("Export failed: " . err.Message, "Error", "Icon!")
    }
}

EscapeCSV(val) {
    ; Line breaks become [NEWLINE] (a literal "[NEWLINE]" is kept distinct)
    val := EncodeNewlines(val)
    ; Prefix cells starting with formula characters to prevent Excel injection
    ; e.g. =cmd|, @SUM, +calc, -1+1+cmd|
    if (RegExMatch(val, "^[=@+\-]"))
        val := "'" . val
    if (InStr(val, ",") || InStr(val, '"')) {
        val := StrReplace(val, '"', '""')
        return '"' . val . '"'
    }
    return val
}

;------------------------------------------------
; IMPORT FROM CSV
;------------------------------------------------
; Splits a whole CSV file into records (arrays of fields). A quoted field
; may contain commas, "" and line breaks - the way Excel and other
; programs write them - so one record can span several physical lines.
; A quote only opens a quoted field at the start of a field (after any
; spaces); anywhere else it is ordinary text. Returns "" if a quoted field
; is never closed: a broken file must not swallow the rest of the file
; into one shortcut.
ParseCSVRecords(text) {
    text    := StrReplace(StrReplace(text, "`r`n", "`n"), "`r", "`n")
    records := []
    fields  := []
    field   := ""
    inQ     := false
    i       := 1
    n       := StrLen(text)
    while (i <= n) {
        ch := SubStr(text, i, 1)
        if (inQ) {
            if (ch = '"') {
                if (SubStr(text, i + 1, 1) = '"') {
                    field .= '"'
                    i += 2
                    continue
                }
                inQ := false
            } else {
                field .= ch             ; includes line breaks inside quotes
            }
        } else if (ch = '"' && Trim(field) = "") {
            inQ   := true
            field := ""
        } else if (ch = ",") {
            fields.Push(field)
            field := ""
        } else if (ch = "`n") {
            fields.Push(field)
            records.Push(FinishCSVRecord(fields))
            fields := []
            field  := ""
        } else {
            field .= ch
        }
        i++
    }
    if (inQ)
        return ""
    if (field != "" || fields.Length) {
        fields.Push(field)
        records.Push(FinishCSVRecord(fields))
    }
    return records
}

; Hand-made files may leave commas in the last column unquoted
FinishCSVRecord(fields) {
    while (fields.Length > 3) {
        last := fields.Pop()
        fields[fields.Length] .= "," . last
    }
    return fields
}

IsBlankCSVRecord(f) => (f.Length = 1 && Trim(f[1]) = "")
IsCSVHeader(f)      => (f.Length >= 2 && Trim(f[1]) = "Type" && InStr(f[2], "Shortcut"))

; Reverses what EscapeCSV did on export
UnescapeCSVValue(val) {
    ; Export prefixes ' to values starting with = @ + - (spreadsheet
    ; formula guard). Remove it so -= comes back as -= and not '-=.
    if (RegExMatch(val, "^'[=@+\-]"))
        val := SubStr(val, 2)
    return DecodeNewlines(val)
}

ImportFromCSV() {
    global loadedLaunchers, loadedExpansions, launcherPath, textExpansionPath
    ; Warn user about trusted sources before importing
    result := MsgBox("Only import shortcut files from sources you trust.`n`n" .
                     "Imported expansions may send keystrokes, use clipboard content,`n" .
                     "or activate windows on your computer. Imported launchers that start`n" .
                     "a program or open another app's link are shown to you one by one.`n`n" .
                     "Continue with import?",
                     "Import Warning", "YesNo Icon!")
    if (result != "Yes")
        return
    filePath := FileSelect(1, A_ScriptDir, "Import Shortcuts from CSV",
                           "CSV Files (*.csv)")
    if (filePath = "")
        return

    try {
        records := ParseCSVRecords(FileRead(filePath, "UTF-8"))
    } catch Error as err {
        MsgBox("Could not read the file: " . err.Message, "Import Failed", "Icon!")
        return
    }
    if (!IsObject(records)) {
        MsgBox("This file has a quoted value that is never closed (a missing `" mark), " .
               "so it can't be read safely. Nothing was imported.", "Import Failed", "Icon!")
        return
    }

    ; ── Automation review. {key:...} presses keys, {focus:...} switches
    ; windows and {wait:...} pauses - an imported {key:#r} would open Run,
    ; {key:^w} would close the active window. Such shortcuts are NOT imported unless each one is
    ; approved after seeing exactly what it does. Approval is per record, so
    ; a later copy of the same name can't ride on an earlier approval.
    risky := []      ; [record number, shortcut, actions, text]
    for i, f in records {
        if (IsBlankCSVRecord(f) || (i = 1 && IsCSVHeader(f)))
            continue
        if (f.Length < 3 || Trim(f[1]) != "Expansion")
            continue
        ; Shortcuts you already have are skipped on import (including the
        ; built-in ; and = families), so they aren't a risk - don't count them
        sc  := RegExReplace(UnescapeCSVValue(Trim(f[2])), "\$\$$")
        val := UnescapeCSVValue(f[3])
        if (loadedExpansions.Has(sc) || loadedLaunchers.Has(sc))
            continue
        acts := AutomationTokens(val)
        if (acts != "")
            risky.Push([i, sc, acts, val])
    }
    approved := Map()          ; record number -> true
    if (risky.Length > 0) {
        warn := risky.Length . " shortcut(s) in this file press keys, switch windows "
        warn .= "or pause ({key:}, {focus:} or {wait:}). These can close windows, open "
        warn .= "dialogs or run Win+R when triggered.`n`n"
        warn .= "Yes = show me each one, and I'll decide one by one`n"
        warn .= "No = skip all of them (import only the plain-text shortcuts)`n"
        warn .= "Cancel = stop the import"
        choice := MsgBox(warn, "Shortcuts That Press Keys", "YesNoCancel Icon! Default2")
        if (choice = "Cancel")
            return
        if (choice = "Yes") {
            for n, r in risky {
                ans := ReviewImportedShortcut(n, risky.Length, r[2], r[3], r[4])
                if (ans = "stop")
                    break
                if (ans = "import")
                    approved[r[1]] := true
            }
        }
    }

    ; ── Launcher review. An imported launcher that starts a program (.exe),
    ; opens a Windows shortcut (.lnk), points to a network share, hands a
    ; link to another app (zoommtg:, steam: ...) or uses unencrypted
    ; http:// is only added after it is
    ; approved on its own, showing exactly what it opens. This gate exists so
    ; a shortcut file from elsewhere can never silently add something that
    ; launches a program or a protocol handler. It comes on top of
    ; IsAllowedTarget, never instead of it.
    lnCount := 0
    lnSeen  := Map()
    for i, f in records {
        if (IsBlankCSVRecord(f) || (i = 1 && IsCSVHeader(f)))
            continue
        if (f.Length < 3 || Trim(f[1]) != "Launcher")
            continue
        sc   := UnescapeCSVValue(Trim(f[2]))
        base := RegExReplace(sc, "\$\$$")
        if (!IsValidShortcut(sc, false) || !IsValidShortcut(base, false) || lnSeen.Has(base)
            || loadedLaunchers.Has(base) || loadedExpansions.Has(base))
            continue
        lnSeen[base] := true
        lnTgt := Trim(UnescapeCSVValue(f[3]))
        ; ftp:// is refused outright later, so it isn't one to review
        if (ImportLauncherKind(lnTgt, &kp, &ka) != "" && !RegExMatch(StrLower(lnTgt), "^ftp://"))
            lnCount++
    }
    ln := {mode: "review", n: 0, skip: 0}   ; mode: "review" each one, or "skip" them all
    if (lnCount > 0) {
        warn := lnCount . " launcher(s) in this file start a program (.exe), open a Windows "
        warn .= "shortcut (.lnk), point to another computer or network share, hand a link "
        warn .= "to another app (such as zoommtg: or steam:) or use an unencrypted http:// link.`n`n"
        warn .= "Yes = show me each one, and I'll decide one by one`n"
        warn .= "No = skip all of them (import the other shortcuts)`n"
        warn .= "Cancel = stop the import"
        choice := MsgBox(warn, "Launchers That Start Programs", "YesNoCancel Icon! Default2")
        if (choice = "Cancel")
            return
        if (choice = "No")
            ln.mode := "skip"
    }

    imported := 0
    skipped  := 0
    dupes    := 0
    autoSkip := 0
    seen     := Map()   ; shortcuts already taken from this file (by real name)
    addL     := ""      ; new launcher lines  } each file is saved once, at
    addE     := ""      ; new expansion lines } the end, in one safe replace
    nL       := 0
    nE       := 0
    for i, f in records {
        if (IsBlankCSVRecord(f) || (i = 1 && IsCSVHeader(f)))
            continue
        if (f.Length < 3) {
            skipped++
            continue
        }
        type := Trim(f[1])
        sc   := UnescapeCSVValue(Trim(f[2]))
        val  := UnescapeCSVValue(f[3])
        if (type = "Launcher")
            val := Trim(val)
        ; The name the shortcut really gets once loaded: the $$ instant-fire
        ; marker is stripped, so "abc" and "abc$$" are the same shortcut
        base := RegExReplace(sc, "\$\$$")
        if (!IsValidShortcut(sc, false) || !IsValidShortcut(base, false) || Trim(val) = "") {
            skipped++
            continue
        }
        if (seen.Has(base)) {
            dupes++      ; listed twice in this file - only the first is kept
            continue
        }
        if (loadedLaunchers.Has(base) || loadedExpansions.Has(base)) {
            skipped++    ; never overwrite existing shortcuts on import
            continue
        }
        if (type = "Launcher") {
            ; Approval gate (see "Launcher review" above) - nothing that can
            ; start a program or open another app's link is added without it.
            ; A network path is approved BEFORE IsAllowedTarget, because
            ; checking it already makes Windows connect to that computer.
            kind := ImportLauncherKind(val, &kPath, &kArgs)
            if (kind = "network" && !ImportLauncherApproved(ln, base, kind, val, kPath, kArgs))
                continue
            if (IsAllowedTarget(val, "import")) {
                if (kind != "" && kind != "network"
                    && !ImportLauncherApproved(ln, base, kind, val, kPath, kArgs))
                    continue
                addL .= sc . " " . EncodeNewlines(val) . "`n"
                seen[base] := true
                nL++
            } else {
                skipped++
            }
        } else if (type = "Expansion") {
            if (AutomationTokens(val) != "" && !approved.Has(i)) {
                autoSkip++
                continue
            }
            addE .= sc . " " . EncodeNewlines(val) . "`n"
            seen[base] := true
            nE++
        } else {
            skipped++
        }
    }
    if (addL != "") {
        if (LockedFileAppend(launcherPath, addL))
            imported += nL
        else
            skipped += nL
    }
    if (addE != "") {
        if (LockedFileAppend(textExpansionPath, addE))
            imported += nE
        else
            skipped += nE
    }
    LoadLaunchers()
    LoadTextExpansions()
    MsgBox("Import complete.`n`nImported: " . imported .
           "`nSkipped: " . skipped .
           (autoSkip > 0 ? "`nPress keys / switch windows / pause, not approved: " . autoSkip : "") .
           (ln.skip > 0 ? "`nLaunchers that start programs or open links, not approved: " . ln.skip : "") .
           (dupes > 0 ? "`nListed twice in the file (only the first kept): " . dupes : "") .
           (skipped > 0 ? "`n`n(Existing shortcuts are never overwritten by an import.)" : ""),
           "Import Results", "Iconi")
}

; Approval window for one imported shortcut. Shows EVERY action and the
; COMPLETE text, in scrolling boxes, so nothing that will run is hidden
; behind a cut-off. Skip is the default (Enter, Esc and closing the window
; all skip). Returns "import", "skip" or "stop" (skip this and the rest).
ReviewImportedShortcut(n, total, sc, acts, txt) {
    res := {v: "skip"}
    g := Gui("+AlwaysOnTop", "Review Imported Shortcut " . n . " of " . total)
    g.SetFont("s10", "Segoe UI")
    g.Add("Text", "x10 y10 w620", "Shortcut:   " . sc)
    g.Add("Text", "x10 y36 w620",
          "Every action it will take when typed (complete list - scroll to see all):")
    ea := g.Add("Edit", "x10 y58 w620 h130 ReadOnly Multi VScroll",
                StrReplace(RTrim(acts, "`n"), "`n", "`r`n"))
    ea.SetFont("s9", "Consolas")
    g.Add("Text", "x10 y198 w620",
          "Complete text, nothing shortened (" . StrLen(txt) . " characters - scroll to see all):")
    et := g.Add("Edit", "x10 y220 w620 h200 ReadOnly Multi VScroll",
                StrReplace(StrReplace(txt, "`r`n", "`n"), "`n", "`r`n"))
    et.SetFont("s9", "Consolas")
    g.Add("Text", "x10 y428 w620 cGray",
          "Only import it if you understand every action above and trust where the file came from.")
    g.Add("Button", "x10 y454 w160 h30", "&Import this one")
        .OnEvent("Click", (*) => (res.v := "import", g.Destroy()))
    g.Add("Button", "x180 y454 w160 h30 Default", "&Skip it")
        .OnEvent("Click", (*) => (res.v := "skip", g.Destroy()))
    g.Add("Button", "x350 y454 w200 h30", "Skip this and &all the rest")
        .OnEvent("Click", (*) => (res.v := "stop", g.Destroy()))
    g.OnEvent("Close",  (*) => (res.v := "skip", g.Destroy()))
    g.OnEvent("Escape", (*) => (res.v := "skip", g.Destroy()))
    hwnd := g.Hwnd
    g.Show("w640 h496")
    WinWaitClose("ahk_id " . hwnd)
    return res.v
}

; Which imported launchers need their own approval (see ImportFromCSV):
;   "exe" program, "lnk" Windows shortcut, "network" a \\computer\share
;   path, "protocol" another app's link (zoommtg:, steam: ...), "http"
;   unencrypted web link. "" = no approval needed (https://, mailto:, a
;   local document or folder). Uses the same tests as IsAllowedTarget and
;   LaunchTarget. path/args are set for exe/lnk. A network path is
;   recognised by its text alone - nothing on the network is touched.
ImportLauncherKind(val, &path, &args) {
    path := ""
    args := ""
    SplitChromeTarget(val, &cEmail, &val)   ; v2.3.0: judge the address itself
    low  := StrLower(Trim(val))
    if (RegExMatch(low, "^(https://|mailto:)"))
        return ""
    if (RegExMatch(low, "^http://"))
        return "http"
    if (RegExMatch(low, "^[a-z][a-z0-9+.\-]+:"))
        return "protocol"
    if (RegExMatch(low, '^"?[\\/]{2}'))
        return "network"
    SplitTarget(Trim(val), &path, &args)
    if (DirExist(path))
        return ""
    SplitPath(path, , , &ext)
    ext := StrLower(ext)
    return (ext = "exe" || ext = "lnk") ? ext : ""
}

; One approval for ImportFromCSV. ln = {mode, n, skip}: once "Skip this
; and all the rest" (or "No" in the summary) is chosen, the rest are skipped
; without asking. Returns true only for "Import this one".
ImportLauncherApproved(ln, name, kind, val, path, args) {
    ans := "skip"
    if (ln.mode = "review") {
        ln.n++
        ans := ReviewImportedLauncher(ln.n, name, kind, val, path, args)
        if (ans = "stop")
            ln.mode := "skip"
    }
    if (ans = "import")
        return true
    ln.skip++
    return false
}

; Approval window for one imported launcher that can start a program or
; hand a link to another app. Shows the full path, what a .lnk really opens
; and any extra instructions. Skip is the default (Enter, Esc and closing
; the window all skip). Returns "import", "skip" or "stop".
ReviewImportedLauncher(n, sc, kind, target, path, args) {
    global config
    lines := ""
    lnkTarget := ""
    if (kind = "exe") {
        what  := "This imported shortcut can LAUNCH A PROGRAM on your PC when you type it."
        lines .= "Program:`r`n   " . path . "`r`n"
        lines .= "Extra instructions:`r`n   " . (args != "" ? args : "(none)") . "`r`n"
    } else if (kind = "lnk") {
        what  := "This imported shortcut opens a Windows shortcut (.lnk), which can LAUNCH A PROGRAM."
        lnkTarget := "", lnkArgs := ""
        try FileGetShortcut(path, &lnkTarget, , &lnkArgs)
        lines .= ".lnk file:`r`n   " . path . "`r`n"
        lines .= "It opens:`r`n   " . (lnkTarget != "" ? lnkTarget : "(Windows can't tell)") . "`r`n"
        lines .= "Its extra instructions:`r`n   " . (lnkArgs != "" ? lnkArgs : "(none)") . "`r`n"
        if (args != "")
            lines .= "Launcher's extra instructions:`r`n   " . args . "`r`n"
    } else if (kind = "network") {
        what  := "This imported shortcut points to ANOTHER COMPUTER or network share. Checking or "
        what  .= "opening it connects to that computer, and it may LAUNCH A PROGRAM."
        lines .= "Target:`r`n   " . target . "`r`n"
    } else if (kind = "http") {
        what  := "This imported shortcut opens an http:// link. The connection is NOT encrypted."
        lines .= "Address:`r`n   " . target . "`r`n"
    } else {
        scheme := RegExMatch(target, "^[A-Za-z][A-Za-z0-9+.\-]+:", &pm) ? pm[0] : "custom"
        what  := "This imported shortcut hands a '" . scheme . "' link to another program on your PC, "
        what  .= "which may START that program."
        lines .= "Link:`r`n   " . target . "`r`n"
    }
    ; The warning IsAllowedTarget gives when adding by hand (it doesn't ask
    ; on an import, so it's shown here - one question per launcher)
    if (kind = "exe" || kind = "lnk") {
        sysPath := (kind = "lnk" && lnkTarget != "") ? lnkTarget : path
        loop 2 {                       ; a .lnk may open another .lnk (2 deep at most)
            if (!RegExMatch(sysPath, "i)\.lnk$"))
                break
            nextT := ""
            try FileGetShortcut(sysPath, &nextT)
            if (nextT = "")
                break
            sysPath := nextT
        }
        if (config["Security"]["ConfirmDangerousTargets"] && IsPowerfulSystemTarget(sysPath))
            lines := "WARNING: a powerful system program (it can run anything).`r`n`r`n" . lines
    }
    res := {v: "skip"}
    g := Gui("+AlwaysOnTop", "Review Imported Launcher " . n)
    g.SetFont("s10", "Segoe UI")
    g.Add("Text", "x10 y10 w620", "Shortcut:   " . sc)
    g.Add("Text", "x10 y36 w620 h40", what)
    ed := g.Add("Edit", "x10 y80 w620 h170 ReadOnly Multi VScroll", RTrim(lines, "`r`n"))
    ed.SetFont("s9", "Consolas")
    g.Add("Text", "x10 y258 w620 cGray",
          "Only import it if you recognize it and trust where the file came from.")
    g.Add("Button", "x10 y284 w160 h30", "&Import this one")
        .OnEvent("Click", (*) => (res.v := "import", g.Destroy()))
    g.Add("Button", "x180 y284 w160 h30 Default", "&Skip it")
        .OnEvent("Click", (*) => (res.v := "skip", g.Destroy()))
    g.Add("Button", "x350 y284 w200 h30", "Skip this and &all the rest")
        .OnEvent("Click", (*) => (res.v := "stop", g.Destroy()))
    g.OnEvent("Close",  (*) => (res.v := "skip", g.Destroy()))
    g.OnEvent("Escape", (*) => (res.v := "skip", g.Destroy()))
    hwnd := g.Hwnd
    g.Show("w640 h326")
    WinWaitClose("ahk_id " . hwnd)
    return res.v
}

; Lists the {key:...}, {focus:...} and {wait:...} actions in an expansion,
; one per line ("" if there are none) - so an import can show exactly what
; would run. Nothing is shortened. A pause longer than the cap is flagged.
AutomationTokens(val) {
    global config
    out := ""
    pos := 1
    while (found := RegExMatch(val, "\{(key|focus|wait):((?:[^{}]|\{[^{}]*\})*)\}?", &m, pos)) {
        tok := m[0]
        if (m[1] = "focus") {
            out .= "   switch to window: " . tok . "`n"
        } else if (m[1] = "wait") {
            ms   := Trim(m[2])
            note := ""
            if (IsInteger(ms) && Integer(ms) > config["Performance"]["MaxWaitMs"])
                note := "   (TOO LONG - will be cut to " . (config["Performance"]["MaxWaitMs"] // 1000) . " s)"
            out .= "   pause: " . tok . note . "`n"
        } else {
            out .= "   press keys: " . tok . "`n"
        }
        pos := found + Max(m.Len, 1)
    }
    return out
}

;------------------------------------------------
; RUN ON STARTUP
;------------------------------------------------
GetStartupLinkPath() {
    return A_Startup . "\MultiShortcuts.lnk"
}

ToggleStartup() {
    linkPath := GetStartupLinkPath()
    if (FileExist(linkPath)) {
        FileDelete(linkPath)
        TrayCheck("Run on Windows Startup", false)
        TrayTip("Startup Disabled", "Script will not run on login", "Iconi")
    } else {
        FileCreateShortcut(A_ScriptFullPath, linkPath, A_ScriptDir)
        TrayCheck("Run on Windows Startup", true)
        TrayTip("Startup Enabled", "Script will run automatically on login", "Iconi")
    }
}

LoadSoundPrefs() {
    global prefsPath, config
    if (!FileExist(prefsPath))
        return
    try {
        saved := IniRead(prefsPath, "Settings", "PlaySounds", "unset")
        if (saved != "unset") {
            config["Feedback"]["PlaySounds"] := (saved = "true")
        }
    }
}

; Advanced setting, off unless prefs.ini has [Security] AllowUncheckedShortcuts=1
LoadSecurityPrefs() {
    global prefsPath, config, privateTyping, hidePreviews, allowCapture
    if (!FileExist(prefsPath))
        return
    try config["Security"]["AllowUncheckedShortcuts"] :=
        (IniRead(prefsPath, "Security", "AllowUncheckedShortcuts", "0") = "1")
    try privateTyping := (IniRead(prefsPath, "Privacy", "TypeDirectly", "0") = "1")
    try hidePreviews  := (IniRead(prefsPath, "Privacy", "HidePreviews", "0") = "1")
    try allowCapture  := (IniRead(prefsPath, "Privacy", "AllowCapture", "1") = "1")
}

; Tray menu: turn Alt+C capture off - for clinical use, where selected
; text may be patient information (see CaptureSelectedText)
ToggleAllowCapture(*) {
    global allowCapture, allowCaptureMenu, prefsPath
    allowCapture := !allowCapture
    try IniWrite(allowCapture ? "1" : "0", prefsPath, "Privacy", "AllowCapture")
    if (allowCapture) {
        TrayCheck(allowCaptureMenu, true)
        TrayTip("Alt+C Capture On", "Alt+C copies the selection with the clipboard.", "Iconi")
    } else {
        TrayCheck(allowCaptureMenu, false)
        TrayTip("Alt+C Capture Off", "Use Alt+T and type or paste the text instead.", "Iconi")
    }
}

; Tray menu: the Quick Expansion Picker and the editor list show shortcut
; names only, so private text isn't on screen (e.g. while screen sharing)
ToggleHidePreviews(*) {
    global hidePreviews, hidePreviewsMenu, prefsPath
    hidePreviews := !hidePreviews
    try IniWrite(hidePreviews ? "1" : "0", prefsPath, "Privacy", "HidePreviews")
    if (hidePreviews) {
        TrayCheck(hidePreviewsMenu, true)
        TrayTip("Expansion Text Hidden",
                "Lists now show shortcut names only.`nDouble-click a shortcut in Edit Shortcuts to see or edit its text.", "Iconi")
    } else {
        TrayCheck(hidePreviewsMenu, false)
        TrayTip("Expansion Text Shown", "Lists show the start of each expansion again.", "Iconi")
    }
}

; Tray menu: type every expansion key by key, never via the clipboard
TogglePrivateTyping(*) {
    global privateTyping, privateTypingMenu, prefsPath
    privateTyping := !privateTyping
    try IniWrite(privateTyping ? "1" : "0", prefsPath, "Privacy", "TypeDirectly")
    if (privateTyping) {
        TrayCheck(privateTypingMenu, true)
        TrayTip("Private Typing On",
                "Expansions are typed directly and never put on the clipboard.`n" .
                "Long expansions take a little longer to appear.", "Iconi")
    } else {
        TrayCheck(privateTypingMenu, false)
        TrayTip("Private Typing Off",
                "Expansions are pasted (faster), with clipboard-history protection.", "Iconi")
    }
}

ToggleSounds() {
    global config, prefsPath
    ; Toggle the boolean value in memory
    currentStatus := config["Feedback"]["PlaySounds"]
    newStatus := !currentStatus
    config["Feedback"]["PlaySounds"] := newStatus

    ; Properly save only the PlaySounds key to the [Settings] section
    try {
        IniWrite(newStatus ? "true" : "false", prefsPath, "Settings", "PlaySounds")
    }

    if (newStatus) {
        TrayCheck("Sound Feedback", true)
        try SoundPlay("*48")
        TrayTip("Sounds On", "Sound feedback enabled", "Iconi")
    } else {
        TrayCheck("Sound Feedback", false)
        TrayTip("Sounds Off", "Sound feedback disabled", "Iconi")
    }
}

;------------------------------------------------
; TRIGGER KEYS  (; family for Windows commands, ` family for app launch)
;------------------------------------------------
LoadTriggerPrefs() {
    global prefsPath, config
    if (!FileExist(prefsPath))
        return
    try {
        winCmd := IniRead(prefsPath, "Triggers", "WinCmd", "unset")
        if (winCmd != "unset" && winCmd != "")
            config["Triggers"]["WinCmd"] := winCmd
        appLaunch := IniRead(prefsPath, "Triggers", "AppLaunch", "unset")
        if (appLaunch != "unset" && appLaunch != "")
            config["Triggers"]["AppLaunch"] := appLaunch
    }
}

; Returns false if prefs.ini couldn't be written (both or neither is kept)
SaveTriggerPrefs(winCmd, appLaunch) {
    global prefsPath
    oldWin := "", oldApp := ""
    try oldWin := IniRead(prefsPath, "Triggers", "WinCmd", "")
    try oldApp := IniRead(prefsPath, "Triggers", "AppLaunch", "")
    try {
        IniWrite(winCmd,    prefsPath, "Triggers", "WinCmd")
        IniWrite(appLaunch, prefsPath, "Triggers", "AppLaunch")
        return true
    } catch {
        ; put back whatever was there before, so the two keys stay a pair
        try {
            if (oldWin != "")
                IniWrite(oldWin, prefsPath, "Triggers", "WinCmd")
            else
                IniDelete(prefsPath, "Triggers", "WinCmd")
        }
        try {
            if (oldApp != "")
                IniWrite(oldApp, prefsPath, "Triggers", "AppLaunch")
            else
                IniDelete(prefsPath, "Triggers", "AppLaunch")
        }
        return false
    }
}

;------------------------------------------------
; MODE: Starter / Full
;------------------------------------------------
LoadModePref() {
    global prefsPath, appMode
    if (!FileExist(prefsPath))
        return
    try {
        saved := IniRead(prefsPath, "Mode", "Level", "starter")
        if (saved = "full")
            appMode := "full"
    }
}

SaveModePref(level) {
    global prefsPath
    try IniWrite(level, prefsPath, "Mode", "Level")
}

UnlockFullMode() {
    global appMode, prefsPath
    if (appMode = "full") {
        TrayTip("Already Unlocked",
                "Full features are already active.", "Iconi")
        return
    }
    msg := "Unlock MultiShortcuts Full?`n`n"
    msg .= "Full mode adds:`n"
    msg .= "  * Custom text expansions and app launchers`n"
    msg .= "  * Edit Shortcuts GUI`n"
    msg .= "  * Capture selected text as expansion`n"
    msg .= "  * Quick Expansion Picker - Undo - Backups`n"
    msg .= "  * CSV import/export - Usage stats`n`n"
    msg .= "All free. The built-in shortcuts you already use will keep working.`n`n"
    msg .= "This is a one-way unlock - Starter mode won't be available after.`n`n"
    msg .= "Continue?"
    if (MsgBox(msg, "Unlock Full Features", "YesNo Icon?") != "Yes")
        return
    SaveModePref("full")
    try IniWrite("1", prefsPath, "Mode", "ShowQuickStart")   ; Quick Start after the reload
    TrayTip("Unlocking Full Mode",
            "Reloading MultiShortcuts...", "Iconi")
    SetTimer(ReloadScriptSilent, -600)
}

; Validate a candidate trigger character.
; Must be a single character, not whitespace, not used by other families,
; and not a character that breaks hotstring registration.
IsValidTriggerChar(ch, otherTrigger) {
    if (StrLen(ch) != 1)
        return "Trigger must be exactly one character."
    if (ch = " " || ch = "`t")
        return "Trigger cannot be whitespace."
    ; Block characters that would conflict with other families or break parsing.
    ; '=' is reserved by the date/utility family.
    ; '|' is the file separator in the data files.
    ; '"' would break the quoted string in the file.
    reserved := ["=", "|", '"', "/", "\"]
    for , r in reserved {
        if (ch = r)
            return "The character '" . ch . "' is reserved and cannot be used as a trigger."
    }
    if (ch = otherTrigger)
        return "That character is already in use by the other trigger family."
    ; Block plain letters/digits - they'd fire mid-word constantly
    if (RegExMatch(ch, "[A-Za-z0-9]"))
        return "Letters and digits make poor triggers (they fire mid-word).`nUse a punctuation character like comma, period, or tilde."
    return ""  ; empty string = valid
}

ShowTriggerSetup() {
    global config
    curWinCmd    := config["Triggers"]["WinCmd"]
    curAppLaunch := config["Triggers"]["AppLaunch"]

    g := Gui("+ToolWindow", "Trigger Keys Setup")
    g.SetFont("s10", "Segoe UI")
    g.BackColor := "FFFFFF"

    g.Add("Text", "x15 y15 w470",
        "Customize the prefix character for the two built-in shortcut families.`n" .
        "Changes apply on save. Existing shortcuts using the old prefix will be migrated.")

    g.Add("Text", "x15 y65 w200", "Windows Commands family (default semicolon)")
    edWinCmd := g.Add("Edit", "x230 y62 w40 Limit1 Center", curWinCmd)

    g.Add("Text", "x290 y65 w200 cGray", "e.g. semicolon-c = Copy, semicolon-v = Paste")

    g.Add("Text", "x15 y100 w200", "App Launch family (default backtick)")
    edAppLaunch := g.Add("Edit", "x230 y97 w40 Limit1 Center", curAppLaunch)

    g.Add("Text", "x290 y100 w200 cGray", "e.g. backtick-S = Snip, backtick-C = Calc")

    g.Add("Text", "x15 y140 w470 cGray",
        "Tip: avoid letters and digits - they fire in the middle of words.`n" .
        "Good choices: comma, period, tilde, or slash  (each character must be unique)")

    g.Add("Button", "x230 y195 w90 Default", "Save").OnEvent("Click", SaveTriggers)
    g.Add("Button", "x330 y195 w90", "Cancel").OnEvent("Click", (*) => g.Destroy())

    g.OnEvent("Escape", (*) => g.Destroy())
    g.Show("w500 h240")

    SaveTriggers(*) {
        newWin := edWinCmd.Value
        newApp := edAppLaunch.Value

        ; Validate each character (each must be valid against the *other* new value)
        err := IsValidTriggerChar(newWin, newApp)
        if (err != "") {
            MsgBox("Windows Commands trigger:`n`n" . err, "Invalid Trigger", "Icon!")
            return
        }
        err := IsValidTriggerChar(newApp, newWin)
        if (err != "") {
            MsgBox("App Launch trigger:`n`n" . err, "Invalid Trigger", "Icon!")
            return
        }

        ; No-op if nothing changed
        if (newWin = curWinCmd && newApp = curAppLaunch) {
            g.Destroy()
            return
        }

        ; Move existing family shortcuts to the new prefixes. Everything is
        ; worked out first; the files are written, then the setting - and if
        ; any step fails, what was already written is put back, so the
        ; files, the setting and memory never disagree. (Memory itself is
        ; only refreshed by the reload at the end.)
        g.Opt("+OwnDialogs")
        migrated := ApplyTriggerChange(curWinCmd, newWin, curAppLaunch, newApp)
        if (migrated < 0)
            return               ; already explained - window stays open

        ; Re-seed defaults under the new prefixes (won't overwrite anything that exists)
        SeedDefaultExpansions()

        g.Destroy()
        msg := "Triggers updated:`n   Windows Commands: " . newWin
        msg .= "`n   App Launch: " . newApp
        if (migrated > 0)
            msg .= "`n`n" . migrated . " existing shortcut(s) migrated to the new prefix."
        msg .= "`n`nReloading..."
        TrayTip("Trigger Keys Updated", msg, "Iconi")
        SetTimer(ReloadScriptSilent, -800)
    }
}

;------------------------------------------------
; TRIGGER PREFIX MIGRATION
; A shortcut is a "family member" if it is the old prefix plus exactly one
; character (everything the seeder uses) - a user's longer shortcut that
; happens to start with the prefix is never touched. ; family entries live
; in text_expansion.ahk, ` family entries in launchers.ahk.
;------------------------------------------------
; Returns the number of shortcuts moved, or -1 if nothing was changed
; (the user has been told why).
ApplyTriggerChange(oldWin, newWin, oldApp, newApp) {
    global loadedExpansions, loadedLaunchers, instantExpansions, instantLaunchers
    global textExpansionPath, launcherPath, config
    hdrE  := "; Text Expansion file - Format: shortcut expansion"
    hdrL  := "; Launcher file - Format: shortcut target"
    pairs := [[oldWin, newWin], [oldApp, newApp]]
    expPlan := PlanPrefixMigration(loadedExpansions, pairs, instantExpansions)
    lnPlan  := PlanPrefixMigration(loadedLaunchers, pairs, instantLaunchers)
    ; A renamed shortcut may not land on a name that is already used - in
    ; its own file or the other one. Any clash stops the whole change, so a
    ; built-in is never quietly left behind under the old trigger key.
    clashes := expPlan.clash
    for , r in expPlan.renamed
        if (lnPlan.map.Has(r[2]))
            clashes.Push(r[1] . "  ->  " . r[2] . "   (a launcher already uses " . r[2] . ")")
    for , r in lnPlan.renamed
        if (expPlan.map.Has(r[2]))
            clashes.Push(r[1] . "  ->  " . r[2] . "   (a text expansion already uses " . r[2] . ")")
    for , c in lnPlan.clash
        clashes.Push(c)
    if (clashes.Length) {
        list := ""
        for i, c in clashes {
            if (i > 12) {
                list .= "   ...and " . (clashes.Length - 12) . " more`n"
                break
            }
            list .= "   " . c . "`n"
        }
        MsgBox("These shortcuts can't move to the new trigger keys because the new " .
               "name is already in use:`n`n" . list .
               "`nNothing was changed. Rename or delete the shortcuts that are in the " .
               "way (Edit Shortcuts), or pick different trigger keys.",
               "Trigger Keys Not Changed", "Icon!")
        return -1
    }
    notChanged := "`n`nThe trigger keys were not changed, and your shortcuts are as they were."
    if (expPlan.count && !RewriteFile(textExpansionPath, expPlan.map, hdrE, expPlan.inst)) {
        MsgBox("Couldn't update text_expansion.ahk." . notChanged, "Trigger Keys Not Changed", "Icon!")
        return -1
    }
    if (lnPlan.count && !RewriteFile(launcherPath, lnPlan.map, hdrL, lnPlan.inst)) {
        RollBackTriggerFiles(expPlan.count, false)
        MsgBox("Couldn't update launchers.ahk." . notChanged, "Trigger Keys Not Changed", "Icon!")
        return -1
    }
    if (!SaveTriggerPrefs(newWin, newApp)) {
        RollBackTriggerFiles(expPlan.count, lnPlan.count)
        MsgBox("Couldn't save the new trigger keys to prefs.ini." . notChanged,
               "Trigger Keys Not Changed", "Icon!")
        return -1
    }
    config["Triggers"]["WinCmd"]    := newWin
    config["Triggers"]["AppLaunch"] := newApp
    return expPlan.count + lnPlan.count
}

; Puts the data files back as they are in memory (= before the change)
RollBackTriggerFiles(expChanged, lnChanged) {
    global loadedExpansions, loadedLaunchers, textExpansionPath, launcherPath
    ok := true
    if (expChanged)
        ok := RewriteFile(textExpansionPath, loadedExpansions,
                          "; Text Expansion file - Format: shortcut expansion") && ok
    if (lnChanged)
        ok := RewriteFile(launcherPath, loadedLaunchers,
                          "; Launcher file - Format: shortcut target") && ok
    if (!ok)
        MsgBox("Putting the shortcut files back also failed. Copies from before the " .
               "change are in the backups folder.", "Trigger Keys", "Icon!")
}

; Works out the renamed copy of a map without changing anything.
; Returns {map, inst, count, renamed, clash}:
;   inst    = names keeping the $$ marker
;   renamed = [old, new] pairs
;   clash   = descriptions of renames whose new name is already taken
;             (the caller refuses the whole change if there are any)
PlanPrefixMigration(dataMap, pairs, instSet) {
    dest := Map()
    for sc in dataMap {
        d := sc
        for , p in pairs {
            if (p[1] != "" && p[2] != "" && !(p[1] == p[2])
                && StrLen(sc) = StrLen(p[1]) + 1 && SubStr(sc, 1, StrLen(p[1])) == p[1]) {
                d := p[2] . SubStr(sc, StrLen(p[1]) + 1)
                break
            }
        }
        dest[sc] := d
    }
    newMap := Map()
    final  := Map()
    for sc, target in dataMap {          ; names that stay as they are first
        if (dest[sc] == sc) {
            newMap[sc] := target
            final[sc]  := sc
        }
    }
    count   := 0
    renamed := []
    clash   := []
    for sc, target in dataMap {          ; then the renamed ones
        if (dest[sc] == sc)
            continue
        if (newMap.Has(dest[sc])) {
            clash.Push(sc . "  ->  " . dest[sc] . "   (" . dest[sc] . " already exists)")
            continue
        }
        newMap[dest[sc]] := target
        final[sc]        := dest[sc]
        renamed.Push([sc, dest[sc]])
        count++
    }
    inst := Map()
    for sc, name in final
        if (instSet.Has(sc))
            inst[name] := true
    return {map: newMap, inst: inst, count: count, renamed: renamed, clash: clash}
}

;------------------------------------------------
; EDIT GUI
;------------------------------------------------
ShowEditGUI(startTab := "launchers") {
    gEdit := Gui("+Resize +MinSize640x460", "MultiShortcuts v" . appVersion . " - Manage Shortcuts")
    gEdit.SetFont("s10", "Segoe UI")
    gEdit.BackColor := "F5F5F5"
    tabs := gEdit.Add("Tab3", "x8 y8 w784 h460 +BackgroundF5F5F5",
                      ["Launchers", "Text Expansions"])

    ; --- TAB 1: LAUNCHERS ---
    tabs.UseTab(1)
    gEdit.Add("Text", "x18 y48 w60 h24 +0x200", "Search:")
    searchL := gEdit.Add("Edit", "x80 y46 w260 h24 vSearchL")
    gEdit.Add("Button", "x346 y46 w24 h24", "X")
        .OnEvent("Click", (*) => (searchL.Value := "", RefreshLauncherTab(lvL, searchL, countL)))
    countL := gEdit.Add("Text", "x380 y48 w390 h20 +Right cGray vCountL", "")
    ; Standard multi-selection (no -Multi): Ctrl+click adds or removes a
    ; row, Shift+click selects a range. Delete, Copy Selected and Export
    ; Selected take every selected row (SelectedRows); Edit, Test and
    ; double-click need one (PickOneRow).
    lvL := gEdit.Add("ListView", "x18 y76 w764 h320 Grid +LV0x10000 vLvL",
                     ["Shortcut", "Target", "Type"])
    ; Fixed widths: "Auto" here would size the columns to an empty list
    ; (rows are added later), leaving the Target column too narrow to read
    lvL.ModifyCol(1, 160)
    lvL.ModifyCol(2, 480)
    lvL.ModifyCol(3, 100)
    gEdit.Add("Button", "x18  y406 w96 h26", "&Edit")
        .OnEvent("Click", (*) => EditSelectedRow(lvL, "launchers", gEdit, searchL, countL))
    gEdit.Add("Button", "x120 y406 w96 h26", "&Delete")
        .OnEvent("Click", (*) => DeleteSelectedRow(lvL, "launchers", gEdit, countL, searchL))
    gEdit.Add("Button", "x222 y406 w96 h26", "&Add New")
        .OnEvent("Click", (*) => (gEdit.Hide(), AddNewLauncher(), gEdit.Show(),
                                   RefreshLauncherTab(lvL, searchL, countL)))
    gEdit.Add("Button", "x324 y406 w96 h26", "&Test")
        .OnEvent("Click", (*) => TestSelectedRow(lvL, "launchers"))
    gEdit.Add("Button", "x426 y406 w112 h26", "Copy Selected")
        .OnEvent("Click", (*) => CopySelectedRows(lvL, "launchers", gEdit))
    gEdit.Add("Button", "x544 y406 w118 h26", "Export Selected...")
        .OnEvent("Click", (*) => ExportSelectedRows(lvL, "launchers", gEdit))
    gEdit.Add("Button", "x668 y406 w114 h26", "&Reload")
        .OnEvent("Click", (*) => RefreshLauncherTab(lvL, searchL, countL))
    lvL.OnEvent("DoubleClick", (*) => EditSelectedRow(lvL, "launchers", gEdit, searchL, countL))
    lvL.OnEvent("ColClick",    (lv, col) => SortLV(lv, col, "launchers", searchL, countL))
    searchL.OnEvent("Change",  (*) => RefreshLauncherTab(lvL, searchL, countL))

    ; --- TAB 2: EXPANSIONS ---
    tabs.UseTab(2)
    gEdit.Add("Text", "x18 y48 w60 h24 +0x200", "Search:")
    searchE := gEdit.Add("Edit", "x80 y46 w260 h24 vSearchE")
    gEdit.Add("Button", "x346 y46 w24 h24", "X")
        .OnEvent("Click", (*) => (searchE.Value := "", RefreshExpansionTab(lvE, searchE, countE)))
    countE := gEdit.Add("Text", "x380 y48 w390 h20 +Right cGray vCountE", "")
    ; Same selection rules as the Launchers list above
    lvE := gEdit.Add("ListView", "x18 y76 w764 h320 Grid +LV0x10000 vLvE",
                     ["Shortcut", "Expands To"])
    ; Fixed widths, so "Expands To" is always wide enough to read
    lvE.ModifyCol(1, 160)
    lvE.ModifyCol(2, 580)
    gEdit.Add("Button", "x18  y406 w96 h26", "&Edit")
        .OnEvent("Click", (*) => EditSelectedRow(lvE, "expansions", gEdit, searchE, countE))
    gEdit.Add("Button", "x120 y406 w96 h26", "&Delete")
        .OnEvent("Click", (*) => DeleteSelectedRow(lvE, "expansions", gEdit, countE, searchE))
    gEdit.Add("Button", "x222 y406 w96 h26", "&Add New")
        .OnEvent("Click", (*) => (gEdit.Hide(), AddNewExpansion(), gEdit.Show(),
                                   RefreshExpansionTab(lvE, searchE, countE)))
    gEdit.Add("Button", "x324 y406 w96 h26", "&Test")
        .OnEvent("Click", (*) => TestSelectedRow(lvE, "expansions"))
    gEdit.Add("Button", "x426 y406 w112 h26", "Copy Selected")
        .OnEvent("Click", (*) => CopySelectedRows(lvE, "expansions", gEdit))
    gEdit.Add("Button", "x544 y406 w118 h26", "Export Selected...")
        .OnEvent("Click", (*) => ExportSelectedRows(lvE, "expansions", gEdit))
    gEdit.Add("Button", "x668 y406 w114 h26", "&Reload")
        .OnEvent("Click", (*) => RefreshExpansionTab(lvE, searchE, countE))
    lvE.OnEvent("DoubleClick", (*) => EditSelectedRow(lvE, "expansions", gEdit, searchE, countE))
    lvE.OnEvent("ColClick",    (lv, col) => SortLV(lv, col, "expansions", searchE, countE))
    searchE.OnEvent("Change",  (*) => RefreshExpansionTab(lvE, searchE, countE))

    tabs.UseTab()
    gEdit.Add("Text", "x8 y474 w784 h20 BackgroundE0E0E0 c444444",
              "  Double-click a row to edit   |   Ctrl+click or Shift+click to select several   |   Click column header to sort")

    RefreshLauncherTab(lvL, searchL, countL)
    RefreshExpansionTab(lvE, searchE, countE)
    if (startTab = "expansions")
        tabs.Value := 2
    gEdit.OnEvent("Close",  (*) => gEdit.Destroy())
    gEdit.OnEvent("Escape", (*) => gEdit.Destroy())
    gEdit.Show("w800 h500")
}

; False once the Edit Shortcuts window has been closed
CtrlAlive(ctrl) {
    try {
        return ctrl.Hwnd != 0
    } catch {
        return false
    }
}

RefreshLauncherTab(lv, search, countCtrl) {
    global loadedLaunchers
    if (!CtrlAlive(lv))
        return               ; the window was closed - nothing to refresh
    if (loadedLaunchers.Count = 0)
        LoadLaunchers()
    n := PopulateLauncherList(lv, search.Value)
    countCtrl.Value := n . " launcher" . (n = 1 ? "" : "s")
                     . (search.Value != "" ? " (filtered)" : "")
}

RefreshExpansionTab(lv, search, countCtrl) {
    global loadedExpansions
    if (!CtrlAlive(lv))
        return               ; the window was closed - nothing to refresh
    if (loadedExpansions.Count = 0)
        LoadTextExpansions()
    n := PopulateExpansionList(lv, search.Value)
    countCtrl.Value := n . " expansion" . (n = 1 ? "" : "s")
                     . (search.Value != "" ? " (filtered)" : "")
}

PopulateLauncherList(lv, filter) {
    global loadedLaunchers
    lv.Delete()
    filter := Trim(filter ?? "")
    count  := 0
    for shortcut, target in loadedLaunchers {
        if (filter != "" && !InStr(shortcut, filter) && !InStr(target, filter))
            continue
        lv.Add("", shortcut, target, LauncherType(target))
        count++
    }
    return count
}

; Label for the Type column. String checks only, so an offline drive
; can't slow the list down. Looks at the program path itself, so quoted
; paths and launchers with arguments are labelled correctly.
LauncherType(target) {
    t := StrLower(Trim(target))
    if (InStr(t, "://") || InStr(t, "mailto:"))
        return "Web/Email"
    if (RegExMatch(t, '^"([^"]+)"', &m))
        t := m[1]
    if (RegExMatch(t, "\.(exe|lnk)(\s|$)"))
        return "App"
    if (RegExMatch(t, "^[a-z][a-z0-9+.\-]+:"))
        return "App"          ; protocol handler such as ms-screenclip:
    return "Document"
}

PopulateExpansionList(lv, filter) {
    global loadedExpansions, hidePreviews
    lv.Delete()
    filter := Trim(filter ?? "")
    count  := 0
    for shortcut, expansion in loadedExpansions {
        ; With hidden text, search matches names only (a match on hidden
        ; text would give its content away)
        if (filter != "" && !InStr(shortcut, filter) && (hidePreviews || !InStr(expansion, filter)))
            continue
        lv.Add("", shortcut, hidePreviews ? "(hidden - double-click to see or edit)"
                             : StrReplace(StrReplace(expansion, "`r`n", " <- "), "`n", " <- "))
        count++
    }
    return count
}

SortLV(lv, col, dataType, searchCtrl, countCtrl) {
    global lvSortCol, lvSortAsc
    ; Toggle sort direction on repeated column click
    if (lvSortCol[dataType] = col)
        lvSortAsc[dataType] := !lvSortAsc[dataType]
    else {
        lvSortCol[dataType] := col
        lvSortAsc[dataType] := true
    }
    ; Use native Windows ListView sort - no rebuild, no flicker
    if (lvSortAsc[dataType])
        lv.ModifyCol(col, "Sort")
    else
        lv.ModifyCol(col, "SortDesc")
}

EditSelectedRow(lv, dataType, parentGui, searchCtrl, countCtrl) {
    global loadedLaunchers, loadedExpansions, launcherPath, textExpansionPath
    row := PickOneRow(lv, "edit")
    if (!row)
        return
    oldShortcut := lv.GetText(row, 1)
    ; The list shows multi-line expansions with " <- " in place of line
    ; breaks - edit the stored value, not the display copy.
    if (dataType = "launchers")
        oldTarget := loadedLaunchers.Has(oldShortcut) ? loadedLaunchers[oldShortcut] : lv.GetText(row, 2)
    else
        oldTarget := loadedExpansions.Has(oldShortcut) ? loadedExpansions[oldShortcut] : lv.GetText(row, 2)

    gInline := Gui("+Owner" . parentGui.Hwnd . " +ToolWindow", "Edit: " . oldShortcut)
    gInline.SetFont("s10", "Segoe UI")
    gInline.Add("Text", "x10 y12 w110", "Shortcut:")
    editSC := gInline.Add("Edit", "x120 y10 w320 h24", oldShortcut)
    gInline.Add("Text", "x10 y44 w110", dataType = "launchers" ? "Target:" : "Expands To:")
    editVal := gInline.Add("Edit", "x120 y42 w320 h70 +Multi +WantReturn", oldTarget)
    instSet := InstantSetFor(dataType = "launchers" ? launcherPath : textExpansionPath)
    instCb  := InstantCheckbox(gInline, "x120 y120", instSet.Has(oldShortcut))
    ; v2.2.0: pictures (text expansions only). created = pictures made in
    ; this window; any not used when it closes are deleted again.
    created := []
    by := 168
    if (dataType != "launchers") {
        gInline.Add("Button", "x120 y168 w156 h28", "Add P&icture or GIF...")
            .OnEvent("Click", (*) => InsertPicture(gInline, editVal, Trim(editSC.Value), created))
        gInline.Add("Button", "x284 y168 w156 h28", "&Replace Picture...")
            .OnEvent("Click", (*) => ReplacePictureIn(gInline, editVal, Trim(editSC.Value), created))
        by := 204
    } else if (RegExMatch(oldTarget, "i)^\{chrome:[^{}]*\}https?://")
               || (RegExMatch(oldTarget, "i)^https?://") && ChromeHasChoice())) {
        ; v2.3.0: web launchers can open in a chosen Chrome profile. Shown
        ; only when there is something to choose (Chrome with 2+ profiles,
        ; one signed in), or one is already set (so it can be changed or
        ; taken off) - people with one profile never see it.
        gInline.Add("Button", "x120 y168 w156 h28", "Chrome &Profile...")
            .OnEvent("Click", (*) => ChromeProfileIn(gInline, editVal, Trim(editSC.Value)))
        by := 204
    }
    gInline.Add("Button", "x120 y" . by . " w100 h28", "&Save")
        .OnEvent("Click", (*) => SaveInlineEdit(false))
    ; Save as New: the edited copy is added under a new name and the
    ; original shortcut is left exactly as it was
    gInline.Add("Button", "x226 y" . by . " w110 h28", "Save as &New")
        .OnEvent("Click", (*) => SaveInlineEdit(true))
    gInline.Add("Button", "x342 y" . by . " w98 h28", "Cancel")
        .OnEvent("Click", CloseInline)
    gInline.OnEvent("Escape", CloseInline)
    gInline.OnEvent("Close",  CloseInline)
    gInline.Show("w490 h" . (by + 40))
    editSC.Focus()

    CloseInline(*) {
        gInline.Destroy()
        DeleteUnusedPictures(created)
    }

    SaveInlineEdit(asNew) {
        gInline.Opt("+OwnDialogs")
        newShortcut := Trim(editSC.Value)
        instant     := StripInstantSuffix(&newShortcut) || instCb.Value
        ; Keep intentional leading/trailing spaces in expansions
        newTarget   := (dataType = "launchers") ? Trim(editVal.Value) : editVal.Value
        if (newShortcut = "" || Trim(newTarget) = "") {
            MsgBox("Both fields are required.", "Validation", "Icon!")
            return
        }
        if (!IsValidShortcut(newShortcut)) {
            MsgBox("Invalid shortcut name.", "Validation", "Icon!")
            return
        }
        ; A rename may not take a name that another shortcut already has
        ; (in either file) - that would silently replace it
        renamed := !(newShortcut == oldShortcut)
        if (asNew && !renamed) {
            MsgBox("Save as New keeps '" . oldShortcut . "' as it is and adds a copy " .
                   "under a new name.`n`nType a different name in the Shortcut box first. " .
                   "Nothing was changed.", "Pick a New Name", "Iconi")
            editSC.Focus()
            return
        }
        if (renamed && (loadedLaunchers.Has(newShortcut) || loadedExpansions.Has(newShortcut))) {
            MsgBox("'" . newShortcut . "' is already used by another " .
                   (loadedLaunchers.Has(newShortcut) ? "launcher" : "text expansion") .
                   ".`n`nPick a different name, or delete that shortcut first. " .
                   "Nothing was changed.", "Name Already Used", "Icon!")
            return
        }
        if (dataType = "launchers") {
            ; An unchanged target (rename only) keeps an older http:// / ftp://
            ; link. Save as New makes a new launcher, so it gets the full
            ; checks for new launchers (ftp:// refused, http:// asked).
            keep := (!asNew && newTarget == Trim(oldTarget)) ? "existing" : ""
            if (!IsAllowedTarget(newTarget, "add", 0, keep))
                return
            if (renamed && !asNew)
                loadedLaunchers.Delete(oldShortcut)
            loadedLaunchers[newShortcut] := newTarget
            SetInstantMark(instSet, asNew ? "" : oldShortcut, newShortcut, instant)
            ok := RewriteFile(launcherPath, loadedLaunchers, "; Launcher file - Format: shortcut target")
            LoadLaunchers()
            RefreshLauncherTab(lv, searchCtrl, countCtrl)
        } else {
            if (renamed && !asNew)
                loadedExpansions.Delete(oldShortcut)
            loadedExpansions[newShortcut] := newTarget
            SetInstantMark(instSet, asNew ? "" : oldShortcut, newShortcut, instant)
            ok := RewriteFile(textExpansionPath, loadedExpansions, "; Text Expansion file - Format: shortcut expansion")
            LoadTextExpansions()
            RefreshExpansionTab(lv, searchCtrl, countCtrl)
        }
        if (!ok)
            return               ; the file wasn't saved - keep the window open
        gInline.Destroy()
        DeleteUnusedPictures(created)
        if (!WarnIfNotLive(newShortcut, dataType = "launchers"))
            return
        if (asNew)
            SavedNotice("Saved as New", newShortcut . " added (" . oldShortcut . " kept)")
        else
            SavedNotice("Saved", newShortcut . " updated")
    }
}

; The $$ mark follows the shortcut through a rename, as the box says.
; oldName "" = a new shortcut (Save as New): the original's mark stays.
SetInstantMark(instSet, oldName, newName, instant) {
    if (oldName != "" && instSet.Has(oldName))
        instSet.Delete(oldName)
    if (instant)
        instSet[newName] := true
}

DeleteSelectedRow(lv, dataType, parentGui, countCtrl, searchCtrl := "") {
    global loadedLaunchers, loadedExpansions, launcherPath, textExpansionPath
    ; The question belongs to the Edit Shortcuts window, so that window
    ; can't be closed (or Delete clicked again) while it is waiting
    parentGui.Opt("+OwnDialogs")
    ; After the delete, the list keeps the current search
    search := IsObject(searchCtrl) ? searchCtrl : {Value: ""}
    names := []
    for , row in SelectedRows(lv)
        names.Push(lv.GetText(row, 1))
    if (names.Length = 0) {
        MsgBox("Please select a row to delete.", "Nothing Selected", "Iconi")
        return
    }
    if (names.Length = 1) {
        question := "Delete '" . names[1] . "'?"
    } else {
        ; Every name is listed (up to 15), so nothing is deleted unseen
        question := "Delete these " . names.Length . " shortcuts?`n"
        for i, n in names {
            if (i > 15) {
                question .= "`n   ...and " . (names.Length - 15) . " more"
                break
            }
            question .= "`n   " . n
        }
    }
    ; One shortcut: asked as before. Several: No is the default button
    if (MsgBox(question . "`n`nThis cannot be undone.", "Confirm Delete",
               names.Length > 1 ? "YesNo Icon! Default2" : "YesNo Icon!") != "Yes")
        return
    ; All of them in one safe file replace
    dataMap := (dataType = "launchers") ? loadedLaunchers : loadedExpansions
    for , n in names
        if (dataMap.Has(n))
            dataMap.Delete(n)
    if (dataType = "launchers") {
        ok := RewriteFile(launcherPath, loadedLaunchers, "; Launcher file - Format: shortcut target")
        LoadLaunchers()
        RefreshLauncherTab(lv, search, countCtrl)
    } else {
        ok := RewriteFile(textExpansionPath, loadedExpansions, "; Text Expansion file - Format: shortcut expansion")
        LoadTextExpansions()
        RefreshExpansionTab(lv, search, countCtrl)
    }
    if (!ok)
        return
    SavedNotice("Deleted", names.Length = 1 ? "'" . names[1] . "' removed"
                                            : names.Length . " shortcuts removed")
}

; Row numbers of every selected row, top to bottom
SelectedRows(lv) {
    rows := []
    row  := 0
    while (row := lv.GetNext(row))
        rows.Push(row)
    return rows
}

; The one selected row for Edit / Test, or 0 (after saying why)
PickOneRow(lv, what) {
    rows := SelectedRows(lv)
    if (rows.Length = 0) {
        MsgBox("Please select a row to " . what . ".", "Nothing Selected", "Iconi")
        return 0
    }
    if (rows.Length > 1) {
        MsgBox(rows.Length . " shortcuts are selected. Select just one to " . what . " it.",
               "Select One", "Iconi")
        return 0
    }
    return rows[1]
}

; The selected shortcuts in the same CSV format as Export to CSV (header,
; EscapeCSV quoting, [NEWLINE] for line breaks, $$ for Fire instantly), so
; the text can be saved as a .csv file and brought back with Import from
; CSV - where the usual import review applies. Values come from the stored
; shortcuts, not the list display, and nothing is expanded or run.
; Sets count to the number of shortcuts included.
SelectedShortcutsCSV(lv, dataType, &count) {
    global loadedLaunchers, loadedExpansions, launcherPath, textExpansionPath
    isL     := (dataType = "launchers")
    dataMap := isL ? loadedLaunchers : loadedExpansions
    instSet := InstantSetFor(isL ? launcherPath : textExpansionPath)
    kind    := isL ? "Launcher" : "Expansion"
    count   := 0
    content := "Type,Shortcut,Target/Expansion`n"
    for , row in SelectedRows(lv) {
        sc := lv.GetText(row, 1)
        if (!dataMap.Has(sc))
            continue
        content .= kind . "," . EscapeCSV(sc . (instSet.Has(sc) ? "$$" : "")) . ","
                 . EscapeCSV(dataMap[sc]) . "`n"
        count++
    }
    return content
}

; The selected shortcuts as plain lines, easy to read and share:
;   shortcut expansion
; one per line - the same layout as the shortcut files themselves: line
; breaks inside a text are written as [NEWLINE] and Fire instantly as $$.
; The full stored text, exactly as written; nothing is expanded or run.
SelectedShortcutsText(lv, dataType, &count) {
    global loadedLaunchers, loadedExpansions, launcherPath, textExpansionPath
    isL     := (dataType = "launchers")
    dataMap := isL ? loadedLaunchers : loadedExpansions
    instSet := InstantSetFor(isL ? launcherPath : textExpansionPath)
    count   := 0
    content := ""
    for , row in SelectedRows(lv) {
        sc := lv.GetText(row, 1)
        if (!dataMap.Has(sc))
            continue
        content .= sc . (instSet.Has(sc) ? "$$" : "") . " " . EncodeNewlines(dataMap[sc]) . "`n"
        count++
    }
    return content
}

; Copy Selected: puts the selected shortcuts on the clipboard as plain
; "shortcut expansion" lines (Export Selected... makes an importable CSV).
; Local clipboard only, marked to stay out of clipboard history (Win+V)
; and cloud sync like every other paste in this script; if that can't be
; done, nothing is copied. The notice names only how many were copied.
CopySelectedRows(lv, dataType, parentGui) {
    parentGui.Opt("+OwnDialogs")
    content := SelectedShortcutsText(lv, dataType, &n)
    if (n = 0) {
        MsgBox("Select one or more shortcuts first.", "Nothing Selected", "Iconi")
        return
    }
    if (SetClipboardPrivate(StrReplace(content, "`n", "`r`n")) != 1) {
        MsgBox("The clipboard is busy, so nothing was copied. Try again in a moment.",
               "Not Copied", "Icon!")
        return
    }
    TrayTip("Copied " . n . " Shortcut" . (n = 1 ? "" : "s"),
            "One line each: the shortcut, a space, then its full text.`n" .
            "To share them for importing, use Export Selected... instead.", "Iconi")
}

; Export Selected...: the same text, saved to a file the user picks - the
; same safe save as Export to CSV (temp file + atomic swap)
ExportSelectedRows(lv, dataType, parentGui) {
    parentGui.Opt("+OwnDialogs")
    content := SelectedShortcutsCSV(lv, dataType, &n)
    if (n = 0) {
        MsgBox("Select one or more shortcuts first.", "Nothing Selected", "Iconi")
        return
    }
    savePath := FileSelect("S16", A_ScriptDir . "\shortcuts_selected.csv",
                           "Export Selected Shortcuts to CSV", "CSV Files (*.csv)")
    if (savePath = "")
        return
    err := ReplaceFileSafely(savePath, content, 0)
    if (err != "") {
        MsgBox("Export failed: " . err, "Error", "Icon!")
        return
    }
    MsgBox("Exported " . n . " shortcut" . (n = 1 ? "" : "s") . " to:`n" . savePath,
           "Export Complete", "Iconi")
}

TestSelectedRow(lv, dataType) {
    global loadedExpansions
    row := PickOneRow(lv, "test")
    if (!row)
        return
    shortcut := lv.GetText(row, 1)
    target   := lv.GetText(row, 2)
    if (dataType = "launchers") {
        if (MsgBox("Launch:`n" . target . "`n`nProceed?", "Test: " . shortcut, "YesNo Iconi") = "Yes")
            LaunchTarget(target, shortcut)
    } else {
        ; the list may show "(hidden...)" - preview the real stored text
        if (loadedExpansions.Has(shortcut))
            target := loadedExpansions[shortcut]
        MsgBox("This expansion would type:`n`n" . target, "Preview: " . shortcut, "Iconi")
    }
}

;------------------------------------------------
; HELP WINDOW
;------------------------------------------------
ShowHelp() {
    global appMode
    if (appMode = "starter") {
        ShowStarterHelp()
        return
    }
    ShowFullHelp()
}

; Help screens describe the user's actual shortcuts, not the factory
; defaults - people change these (and existing entries are never
; overwritten by the built-in seeds).

; Rows for the ` family: every launcher that is the trigger plus one character
AppLaunchHelpRows() {
    global loadedLaunchers, config
    al   := config["Triggers"]["AppLaunch"]
    rows := []
    for sc, target in loadedLaunchers {      ; Map order: digits, A-Z, a-z
        if (StrLen(sc) = StrLen(al) + 1 && SubStr(sc, 1, StrLen(al)) = al)
            rows.Push([sc, LauncherLabel(target)])
    }
    if (rows.Length = 0)
        rows.Push([al . "?", "No quick launchers set up"])
    return rows
}

; Short, readable name for a launcher target
LauncherLabel(target) {
    static known := Map("calc.exe", "Calculator", "ms-screenclip:", "Snip Tool")
    t := Trim(target)
    if (SplitChromeTarget(t, &cEmail, &cUrl))       ; v2.3.0
        return LauncherLabel(cUrl) . " (as " . cEmail . ")"
    if (known.Has(StrLower(t)))
        return known[StrLower(t)]
    if (RegExMatch(t, "i)^https?://(?:www\.)?([^/?#]+)", &m))
        return m[1]                               ; e.g. claude.ai
    if (RegExMatch(t, "i)^mailto:(.+)$", &m))
        return "Email " . m[1]
    SplitTarget(t, &path, &args)
    SplitPath(path, &name, , , &nameNoExt)
    return (nameNoExt != "") ? nameNoExt : t
}

; What an expansion produces today. Only date/time placeholders are filled
; in - anything else ({clip}, {prompt}, {key}...) is shown as written, so
; opening Help never reads the clipboard or pops up a question.
ExpansionPreview(sc) {
    global loadedExpansions
    if (!loadedExpansions.Has(sc))
        return "(not set)"
    val := loadedExpansions[sc]
    if (RegExMatch(val, "\{(?!(?:date|time|day|month|year)\b)[^}]*\}"))
        return val
    return UnshieldBraces(ResolvePlaceholders(val))
}

ShowStarterHelp() {
    global config, holdKeysOn, capsKeyOn, mouseKeyOn, mouseKeyMode
    wc := config["Triggers"]["WinCmd"]
    al := config["Triggers"]["AppLaunch"]

    gHelp := Gui("+ToolWindow", "MultiShortcuts (Starter) - Built-in Shortcuts")
    gHelp.SetFont("s10", "Segoe UI")
    gHelp.BackColor := "FFFFFF"
    title := gHelp.Add("Text", "x0 y0 w560 h40 +0x200 Background1A1A2E cWhite Center",
                        "  MultiShortcuts v" . appVersion . " - Starter Mode  ")
    title.SetFont("s12 Bold", "Segoe UI")

    sections := [
        [holdKeysOn ? "HOLD KEYS  (on)" : "HOLD KEYS  (off - turn on in the tray menu)",
         HoldKeysHelpRows()],
        ["; WINDOWS COMMANDS", [
            [wc . "c",  "Copy"],
            [wc . "x",  "Cut"],
            [wc . "v",  "Paste"],
            [wc . "z",  "Undo  /  " . wc . "y  Redo"],
            [wc . "a",  "Select All  /  " . wc . "A  Select All and Copy"],
            [wc . "f",  "Find  /  " . wc . "h  Find & Replace"],
            [wc . "s",  "Save  /  " . wc . "S  Save As"],
            [wc . "o",  "Open  /  " . wc . "n  New"],
            [wc . "p",  "Print  /  " . wc . "w  Close tab"],
            [wc . "r",  "Refresh (F5)"],
            [wc . "8",  "Emoji picker (Win+.)"],
            [wc . "k",  "Task Manager  /  " . wc . "L  Lock PC  /  " . wc . "m  Minimize"],
            [wc . "g",  "Go to line"]
        ]],
        ["; DOCUMENT NAVIGATION", [
            [wc . "t",  "Top of page"],
            [wc . "b",  "Bottom of page"],
            [wc . "u",  "Page Up  /  " . wc . "d  Page Down"],
            [wc . "l",  "Line start  /  " . wc . "e  Line end"],
            [wc . "<",  "Snap window left  /  " . wc . ">  Snap window right"]
        ]],
        ["`` APP LAUNCH (case-sensitive)", AppLaunchHelpRows()],
        ["= DATES & UTILITY", [
            ["-=",   "Today:  " . ExpansionPreview("-=")],
            ["=-",   "Today (short):  " . ExpansionPreview("=-")],
            ["1-=",  "1 week  /  2-=  2 weeks  /  1m=  1 month  /  1y=  1 year"],
            ["r=",   "F5 Refresh  /  f=  F11 Fullscreen  /  d=  F12 Dev tools"],
            ["s=",   "Ctrl+S Save  /  t=  Ctrl+T New tab"]
        ]]
    ]

    y := 50
    for si, section in sections {
        heading := gHelp.Add("Text", "x10 y" . y . " w540 h22 c1A1A2E", section[1])
        heading.SetFont("s10 Bold", "Segoe UI")
        y += 24
        gHelp.Add("Text", "x10 y" . y . " w540 h1 Background808080")
        y += 6
        for , row in section[2] {
            keyCtrl := gHelp.Add("Text",
                "x14 y" . y . " w80 h20 BackgroundE8EAF6 c1A1A2E Center", row[1])
            keyCtrl.SetFont("s9 Bold", "Consolas")
            gHelp.Add("Text", "x102 y" . (y+1) . " w440 h20 c444444", row[2])
            y += 24
        }
        y += 10
    }

    y += 4
    unlockBg := gHelp.Add("Text", "x10 y" . y . " w540 h60 BackgroundFFFDE7")
    unlockText := gHelp.Add("Text", "x18 y" . (y+8) . " w524 h50 BackgroundFFFDE7 c555500",
        "Ready for more? * Unlock Full Features from the tray menu - `n" .
        "add your own shortcuts, customize anything, full editor GUI.")
    y += 68
    gHelp.Add("Text", "x10 y" . y . " w540 h18 cAAAAAA Center",
        "(c) GnuKey LLC  -  Built-in shortcuts always work in Starter and Full modes")
    y += 22
    gHelp.Add("Button", "x230 y" . y . " w100 h30", "Close")
        .OnEvent("Click", (*) => gHelp.Destroy())
    gHelp.OnEvent("Close",  (*) => gHelp.Destroy())
    gHelp.OnEvent("Escape", (*) => gHelp.Destroy())
    gHelp.Show("w560 h" . (y + 44))
}

ShowFullHelp() {
    global config, holdKeysOn, capsKeyOn, mouseKeyOn, mouseKeyMode
    hk := config["Hotkeys"]
    gHelp := Gui("+ToolWindow", "Help - MultiShortcuts v" . appVersion)
    gHelp.SetFont("s10", "Segoe UI")
    gHelp.BackColor := "FFFFFF"
    title := gHelp.Add("Text", "x0 y0 w500 h40 +0x200 Background1A1A2E cWhite Center",
                        "  MultiShortcuts v" . appVersion . "  ")
    title.SetFont("s12 Bold", "Segoe UI")
    sections := [
        [holdKeysOn ? "HOLD KEYS  (on)" : "HOLD KEYS  (off - turn on in the tray menu)",
         HoldKeysHelpRows()],
        ["ADD NEW SHORTCUTS", [
            [hk["AddAnything"],         "Add Anything (looks at what is selected)"],
            [hk["AddExpansion"],        "Add Text Expansion"],
            [hk["AddLauncher"],         "Add App Launcher"],
            [hk["AddDocumentLauncher"], "Add Document Launcher"],
            [hk["AddWebLauncher"],      "Add Web/Email Launcher"],
            [hk["CaptureExpansion"],    "Capture Selected Text as Expansion"]
        ]],
        ["MANAGE AND VIEW", [
            ["Click tray",              "Large, easy menu"],
            [hk["ShowSettings"],        "Settings and Tools (large screen)"],
            [hk["ShowEditGUI"],         "Edit Shortcuts (full GUI)"],
            [hk["ManageLaunchers"],     "Manage Launchers"],
            [hk["ManageExpansions"],    "Manage Text Expansions"],
            [hk["ReloadScript"],        "Reload Script"]
        ]],
        ["FEATURES", [
            [hk["QuickTextExpansion"],  "Quick Expansion Picker"],
            [hk["UndoExpansion"],       "Undo Last Expansion"],
            [hk["ImmediateBackup"],     "Backup Both Files Now"],
            [hk["PauseResume"],         "Pause / Resume All Macros"],
            [hk["SnipTool"],            "Snip Tool (Win+Shift+S)"],
            [hk["ShowHelp"],            "This Help Screen"]
        ]],
        ["= SHORTCUT FAMILY", [
            ["-=",   "Today:  " . ExpansionPreview("-=")],
            ["=-",   "Today (short):  " . ExpansionPreview("=-")],
            ["1-=",  "One week from today"],
            ["2-=",  "Two weeks from today"],
            ["1m=",  "One month from today"],
            ["1y=",  "One year from today"],
            ["r=",   "F5 - Refresh"],
            ["f=",   "F11 - Fullscreen"],
            ["s=",   "Ctrl+S - Save"],
            ["t=",   "Ctrl+T - New tab"]
        ]],
        ["; WINDOWS COMMANDS", [
            [config["Triggers"]["WinCmd"] . "c",  "Copy  /  " . config["Triggers"]["WinCmd"] . "x  Cut  /  " . config["Triggers"]["WinCmd"] . "v  Paste"],
            [config["Triggers"]["WinCmd"] . "z",  "Undo  /  " . config["Triggers"]["WinCmd"] . "y  Redo"],
            [config["Triggers"]["WinCmd"] . "a",  "Select All  /  " . config["Triggers"]["WinCmd"] . "A  Select All + Copy"],
            [config["Triggers"]["WinCmd"] . "f",  "Find  /  " . config["Triggers"]["WinCmd"] . "h  Find & Replace"],
            [config["Triggers"]["WinCmd"] . "s",  "Save  /  " . config["Triggers"]["WinCmd"] . "S  Save As  /  " . config["Triggers"]["WinCmd"] . "o  Open  /  " . config["Triggers"]["WinCmd"] . "n  New"],
            [config["Triggers"]["WinCmd"] . "p",  "Print  /  " . config["Triggers"]["WinCmd"] . "w  Close tab"],
            [config["Triggers"]["WinCmd"] . "r",  "Refresh (F5)"],
            [config["Triggers"]["WinCmd"] . "8",  "Emoji picker  /  " . config["Triggers"]["WinCmd"] . "g  Go to line"],
            [config["Triggers"]["WinCmd"] . "k",  "Task Manager  /  " . config["Triggers"]["WinCmd"] . "L  Lock PC  /  " . config["Triggers"]["WinCmd"] . "m  Minimize"]
        ]],
        ["; DOCUMENT NAVIGATION", [
            [config["Triggers"]["WinCmd"] . "t",  "Top of page"],
            [config["Triggers"]["WinCmd"] . "b",  "Bottom of page"],
            [config["Triggers"]["WinCmd"] . "u",  "Page Up  /  " . config["Triggers"]["WinCmd"] . "d  Page Down"],
            [config["Triggers"]["WinCmd"] . "l",  "Line start  /  " . config["Triggers"]["WinCmd"] . "e  Line end"],
            [config["Triggers"]["WinCmd"] . "<",  "Snap left  /  " . config["Triggers"]["WinCmd"] . ">  Snap right"]
        ]],
        ["`` QUICK APP LAUNCH (case-sensitive)", AppLaunchHelpRows()]
    ]
    y := 50
    for si, section in sections {
        heading := gHelp.Add("Text", "x10 y" . y . " w480 h22 c1A1A2E", section[1])
        heading.SetFont("s10 Bold", "Segoe UI")
        y += 24
        gHelp.Add("Text", "x10 y" . y . " w480 h1 Background808080")
        y += 6
        ; Wider, plain labels for hold keys (section 1) and the =, ;, and ` family
        ; sections (section 5 onward); Alt-key hotkeys in between are formatted
        labelW := (si = 1 || si >= 5) ? 170 : 110
        descX  := (si = 1 || si >= 5) ? 192 : 132
        descW  := (si = 1 || si >= 5) ? 290 : 350
        for , row in section[2] {
            label   := (si = 1 || si >= 5) ? row[1] : HotkeyLabel(row[1])
            keyCtrl := gHelp.Add("Text",
                "x14 y" . y . " w" . labelW . " h20 BackgroundE8EAF6 c1A1A2E Center", label)
            keyCtrl.SetFont("s9 Bold", "Consolas")
            gHelp.Add("Text", "x" . descX . " y" . (y+1) . " w" . descW . " h20 c444444", row[2])
            y += 26
        }
        y += 10
    }
    gHelp.Add("Text", "x10 y" . y . " w480 h1 Background808080")
    y += 8
    extras := ["Pictures: tray > Add a Shortcut > Picture, or Add Picture in the text window",
               "Usage Statistics", "Export/Import CSV",
               "Run on Windows Startup", "Backups auto-saved to .\backups\",
               "Shortcuts are saved as readable text - not for passwords or 2FA codes"]
    for item in extras {
        gHelp.Add("Text", "x20 y" . y . " w460 h18 c555555", "  " . item)
        y += 20
    }
    y += 8
    tipBg := gHelp.Add("Text", "x10 y" . y . " w480 h88 BackgroundFFFDE7")
    gHelp.Add("Text", "x18 y" . (y+5) . " w468 h100 BackgroundFFFDE7 c555500",
              "TIP: Type your shortcut anywhere - it triggers automatically.`n" .
              "     No space needed: Fire instantly ($$), a digit at the end, or addrr.`n" .
              "     Use {date:dd/MM/yyyy} or {time:h:mm tt} for custom formats.`n" .
              "     = family: r= refresh  f= fullscreen  s= save  t= new tab`n" .
              "               1-= 1 week from today  2-= 2 weeks  1m= 1 month`n" .
              "     Sequences: {key:{Tab}} = Tab, {key:^s} = Ctrl+S`n" .
              "               {wait:500} = pause, {focus:Notepad} = switch window`n" .
              "     Pictures: {image:logo.png} pastes a saved picture")
    y += 110
    gHelp.Add("Text", "x10 y" . y . " w480 h1 Background808080")
    y += 6
    gHelp.Add("Text", "x10 y" . y . " w480 h18 cAAAAAA Center",
              "(c) GnuKey LLC  -  Implementation: Claude (Anthropic)  -  Review: Gemini (Google)")
    y += 22
    gHelp.Add("Button", "x190 y" . y . " w120 h30", "Close")
        .OnEvent("Click", (*) => gHelp.Destroy())
    gHelp.OnEvent("Close",  (*) => gHelp.Destroy())
    gHelp.OnEvent("Escape", (*) => gHelp.Destroy())
    gHelp.Show("w500 h" . (y + 44))
}

;------------------------------------------------
; LAUNCHER LOADING - CORRECTED WITH CALLBACK FACTORY
;------------------------------------------------
MakeLaunchCallback(t, s) {
    ; Factory: Returns a fresh closure that captures THESE specific values
    return (*) => LaunchTarget(t, s)
}

LoadLaunchers() {
    global launcherPath, loadedLaunchers, registeredLaunchers, instantLaunchers, lastSeenText
    ; v2.3.0: old Double Tap / capital variants go off FIRST. Switched off
    ; after the new shortcuts were on, an old variant with the same name as
    ; a shortcut now (playy, Addr) turned that shortcut off until a reload.
    UnregisterTriggerVariants()
    ; This prevents leaks when a shortcut is renamed in the file
    for sc, opts in registeredLaunchers {
        try Hotstring(opts . sc, , "Off")
    }
    registeredLaunchers := Map()
    instantLaunchers    := Map()
    loadedLaunchers.Clear()

    if (!FileExist(launcherPath)) {
        TrayTip("Launchers", "No launcher file found - starting with no launchers.", "Iconi")
        return
    }

    try {
        content := FileRead(launcherPath, "UTF-8")
        lastSeenText[launcherPath] := content
        count := 0

        for line in StrSplit(content, "`n", "`r") {
            line := Trim(line)
            if (line = "" || SubStr(line, 1, 2) = ";;" || SubStr(line, 1, 2) = "; ")
                continue

            if (InStr(line, " ")) {
                parts := StrSplit(line, " ", , 2)
                if (parts.Length >= 2) {
                    shortcut := Trim(parts[1])
                    target   := DecodeNewlines(Trim(parts[2]))
                    instantForced := StripInstantSuffix(&shortcut)   ; $$ = fire instantly

                    ; A name listed twice: the first one counts (the same
                    ; rule as text expansions), so the editor and the
                    ; hotstring always agree
                    if (shortcut != "" && target != "" && IsValidShortcut(shortcut, false)
                        && !loadedLaunchers.Has(shortcut)) {
                        ; Store in map
                        loadedLaunchers[shortcut] := target
                        count++

                        ; Use FACTORY to create a closure that captures THESE values only
                        callback := MakeLaunchCallback(target, shortcut)

                        try {
                            opts := TriggerOptions(shortcut, instantForced)
                            Hotstring(opts . shortcut, callback, "On")
                            registeredLaunchers[shortcut] := opts   ; for a clean unload
                            if (instantForced)
                                instantLaunchers[shortcut] := true
                        } catch Error as e {
                            MsgBox("Failed to register " . shortcut . "`nError: " . e.Message, "Hotstring Error", "Icon!")
                        }
                    }
                }
            }
        }

    } catch Error as err {
        MsgBox("Error loading launchers: " . err.Message . "`nFile preview: " . SubStr(content, 1, 200), "Load Error", "Icon!")
    }
    RegisterTriggerVariants()
    UpdateTrayTooltip()
}

;------------------------------------------------
; CHROME PROFILES (v2.3.0)
;------------------------------------------------
; A web launcher can open in one Chrome profile (a work and a personal
; Google account, say). In launchers.ahk it is written:
;   net9 {chrome:grunsten@gmail.com}https://app.netlify.com
; The profile's EMAIL is stored, not Chrome's folder name ("Profile 1"):
; folder numbers differ between PCs and can change. Each time the
; launcher fires, the folder is looked up in Chrome's own "Local State"
; file. If no profile is signed in with that email any more, nothing
; opens (never the wrong account).
; Safety: the address after the prefix gets the normal link checks
; (https:// / http:// only here); the folder must be one Chrome lists, made
; only of letters, digits, spaces, _ and -; and Chrome gets exactly two
; things - --profile-directory and the address - never other flags.

; True if the target starts with {chrome:...}. email and url are the
; two parts (url = the whole target when there's no prefix).
SplitChromeTarget(target, &email, &url) {
    email := ""
    url   := Trim(target)
    if (!RegExMatch(url, "is)^\{chrome:([^{}]*)\}(.*)$", &m))
        return false
    email := Trim(m[1])
    url   := Trim(m[2])
    return true
}

; The email part must be a plain address (it is only compared, never run)
IsSafeChromeEmail(e) {
    return StrLen(e) <= 254
        && RegExMatch(e, "^[A-Za-z0-9._%+\-]+@[A-Za-z0-9\-]+(\.[A-Za-z0-9\-]+)+$")
}

; An address Chrome can take as one argument: http(s) only, no spaces,
; quote marks or control characters (so it can't split into a flag)
IsSafeChromeUrl(u) {
    return StrLen(u) <= 2048
        && RegExMatch(u, "i)^https?://[^\x00-\x20`"\x7F]+$")
}

; Chrome's profile folders are "Default", "Profile 1" ... Anything with
; quotes, slashes, dots or other symbols is refused; so are Chrome's own
; Guest and System profiles.
IsSafeChromeFolder(f) {
    if (f = "Guest Profile" || f = "System Profile")
        return false
    return RegExMatch(f, "^[A-Za-z0-9][A-Za-z0-9 _\-]{0,63}$") && SubStr(f, -1) != " "
}

ChromeUserDataDir() {
    return EnvGet("LOCALAPPDATA") . "\Google\Chrome\User Data"
}

; Full path of chrome.exe, or "" if Chrome isn't installed. Windows'
; App Paths entry first (where Chrome's installer registers itself), then
; the usual install folders. Only a real file named chrome.exe counts.
ChromeExe() {
    cands := []
    for , root in ["HKLM", "HKCU"] {
        try cands.Push(RegRead(root . "\SOFTWARE\Microsoft\Windows\CurrentVersion\App Paths\chrome.exe"))
    }
    for , base in [EnvGet("ProgramW6432"), EnvGet("ProgramFiles"), EnvGet("ProgramFiles(x86)"),
                   EnvGet("LOCALAPPDATA")] {
        if (base != "")
            cands.Push(base . "\Google\Chrome\Application\chrome.exe")
    }
    for , p in cands {
        p := Trim(Trim(p), '"')
        if (!RegExMatch(p, "i)^[a-z]:\\[^%`"<>|*?]*\\chrome\.exe$"))
            continue
        attr := FileExist(p)
        if (attr != "" && !InStr(attr, "D"))
            return p
    }
    return ""
}

; Chrome's profiles from Local State: an Array of {folder, name, email}
; (email "" = not signed in). err is "" or a short reason.
; The list is kept until the file changes (time or size), so a launcher
; doesn't read the whole file every time it fires.
ChromeProfiles(&err) {
    static cacheKey := "", cacheList := []
    err  := ""
    out  := []
    file := ChromeUserDataDir() . "\Local State"
    if (!FileExist(file)) {
        err := "Chrome's profile list (Local State) wasn't found."
        return out
    }
    try {
        size := FileGetSize(file)
        key  := FileGetTime(file, "M") . "|" . size
        if (key = cacheKey)
            return cacheList.Clone()
        if (size > 20 * 1024 * 1024) {
            err := "Chrome's profile list is too large to read."
            return out
        }
        data := JsonParse(FileRead(file, "UTF-8"))
    } catch Error as e {
        err := "Chrome's profile list couldn't be read (" . e.Message . ")."
        return out
    }
    if (!(data is Map) || !data.Has("profile") || !(data["profile"] is Map)
        || !data["profile"].Has("info_cache") || !(data["profile"]["info_cache"] is Map)) {
        err := "Chrome's profile list has no profiles in it."
        return out
    }
    for folder, entry in data["profile"]["info_cache"] {
        if (!IsSafeChromeFolder(folder) || !(entry is Map))
            continue
        name  := (entry.Has("name") && !IsObject(entry["name"])) ? Trim(String(entry["name"])) : ""
        email := (entry.Has("user_name") && !IsObject(entry["user_name"])) ? Trim(String(entry["user_name"])) : ""
        if (!IsSafeChromeEmail(email))
            email := ""
        out.Push({folder: folder, name: (name != "" ? name : folder), email: email})
    }
    cacheKey  := key
    cacheList := out
    return out.Clone()
}

; Opens url in the Chrome profile signed in as email
LaunchInChrome(email, url) {
    global config
    fixHint := "`n`nTo change it, open Edit Shortcuts (" . HotkeyLabel(config["Hotkeys"]["ShowEditGUI"]) .
               "), pick this launcher and click Chrome Profile..."
    exe := ChromeExe()
    if (exe = "") {
        PlayFeedback("ErrorSound")
        MsgBox("This launcher opens in Google Chrome as " . email . ", but Chrome isn't installed " .
               "on this PC.`n`n" . url . fixHint, "Chrome Not Found", "Icon!")
        return false
    }
    folder := ""
    found  := ""                ; what this PC does have, for the message
    shown  := 0
    for , p in ChromeProfiles(&err) {
        if (p.email != "" && p.email = email) {        ; = ignores upper/lower case
            folder := p.folder
            break
        }
        if (++shown <= 12)
            found .= "`n   " . p.name . "  " . Chr(0xB7) . "  " .
                     (p.email != "" ? p.email : "not signed in to Chrome")
    }
    if (folder = "" || !DirExist(ChromeUserDataDir() . "\" . folder)) {
        PlayFeedback("ErrorSound")
        ; v2.3.0: list the profiles this PC has, so a mix-up (another PC,
        ; signed out, a different account) is plain at a glance
        ; (Built step by step: in AutoHotkey a line that starts with "(" begins
        ; a continuation section, which stopped v2.3.0 from loading.)
        msg := "No Chrome profile on this PC is signed in as " . email . ", so nothing was "
        msg .= "opened (rather than the wrong account).`n`n" . url
        if (found != "") {
            msg .= "`n`nChrome profiles on this PC:" . found
            if (shown > 12)
                msg .= "`n   ...and " . (shown - 12) . " more"
        }
        if (err != "")
            msg .= "`n`n" . err
        msg .= "`n`nUsing more than one PC? Sign in to Chrome as " . email . " on this one too "
        msg .= "(chrome://settings/people), and this shortcut works here as well." . fixHint
        MsgBox(msg, "Chrome Profile Not Found", "Icon!")
        return false
    }
    Run('"' . exe . '" --profile-directory="' . folder . '" "' . url . '"')
    return true
}

; "Open in which Chrome profile?" window. current = the email saved now
; ("" = whichever is open). Returns {ok: false} for Cancel, else
; {ok: true, email: ""} (whichever is open) or {ok: true, email: "..."}.
; With quiet, returns {ok: true, email: current} without a window when
; there's nothing to choose (Chrome missing, or fewer than 2 profiles).
PickChromeProfile(shortcut, current := "", owner := "", quiet := false) {
    profiles := ChromeProfiles(&err)
    signed   := []
    unsigned := 0
    for , p in profiles {
        if (p.email != "")
            signed.Push(p)
        else
            unsigned++
    }
    if (ChromeExe() = "" || profiles.Length < 2 || signed.Length = 0) {
        if (quiet)
            return {ok: true, email: current}
        why := (ChromeExe() = "") ? "Google Chrome isn't installed on this PC."
             : (profiles.Length = 0) ? "No Chrome profiles were found." . (err != "" ? "`n" . err : "")
             : (signed.Length = 0) ? "None of Chrome's profiles is signed in to a Google account."
             : "Chrome has only one profile on this PC, so there's nothing to choose."
        if (IsObject(owner))
            owner.Opt("+OwnDialogs")
        if (current != "") {
            ; Let a saved profile be taken off even when there's no choice
            if (MsgBox(why . "`n`nThis launcher is set to open as " . current . ". Take that off, " .
                       "so it opens in whichever Chrome profile is open?", "Chrome Profile",
                       "YesNo Iconi") = "Yes")
                return {ok: true, email: ""}
            return {ok: false}
        }
        MsgBox(why, "Chrome Profile", "Iconi")
        return {ok: false}
    }
    items  := ["Whichever Chrome profile is open (as before)"]
    emails := [""]
    sel    := 1
    for , p in signed {
        items.Push(p.name . "   " . Chr(0xB7) . "   " . p.email)
        emails.Push(p.email)
        if (current != "" && p.email = current)
            sel := items.Length
    }
    if (current != "" && sel = 1) {
        ; Saved, but not signed in on this PC: offer to keep it as it is
        items.Push(current . "   (not signed in on this PC - keep it)")
        emails.Push(current)
        sel := items.Length
    }

    res := {ok: false, email: current}
    g := Gui("+AlwaysOnTop" . (IsObject(owner) ? " +Owner" . owner.Hwnd : ""), "Chrome Profile - " . shortcut)
    g.SetFont("s10", "Segoe UI")
    hdr := g.Add("Text", "x12 y12 w476", "Open '" . shortcut . "' in which Chrome profile?")
    hdr.SetFont("s10 Bold")
    lb := g.Add("ListBox", "x12 y40 w476 r" . Min(items.Length, 10) . " Choose" . sel, items)
    lb.OnEvent("DoubleClick", Done)
    note := "The site opens already signed in to that account - no signing out and back in."
    if (unsigned > 0)
        note .= "`nProfiles not signed in to Google aren't listed (" . unsigned . ")."
    ; Where the list comes from, said plainly (Robert, 2026-11-27)
    note .= "`n`nThis list comes from Chrome's own profile list on this PC. MultiShortcuts only " .
            "reads it: nothing is sent anywhere, Chrome isn't changed, and your passwords, " .
            "history and cookies are never opened."
    y := 48 + Min(items.Length, 10) * 20
    g.Add("Text", "x12 y" . y . " w476 h100 cGray", note)
    g.Add("Button", "x12 y" . (y + 108) . " w110 h30 Default", "OK").OnEvent("Click", Done)
    g.Add("Button", "x130 y" . (y + 108) . " w110 h30", "Cancel").OnEvent("Click", (*) => g.Destroy())
    g.OnEvent("Escape", (*) => g.Destroy())
    g.OnEvent("Close",  (*) => g.Destroy())
    hwnd := g.Hwnd
    g.Show("w500 h" . (y + 150))
    lb.Focus()
    WinWaitClose("ahk_id " . hwnd)
    return res

    Done(*) {
        i := lb.Value
        if (i >= 1 && i <= emails.Length) {
            res.ok    := true
            res.email := emails[i]
        }
        g.Destroy()
    }
}

; True when Chrome is installed with 2+ profiles and at least one is
; signed in, i.e. when asking "which profile?" makes sense
ChromeHasChoice() {
    if (ChromeExe() = "")
        return false
    profiles := ChromeProfiles(&err)
    if (profiles.Length < 2)
        return false
    for , p in profiles {
        if (p.email != "")
            return true
    }
    return false
}

; Puts the chosen profile on (or takes it off) a web address
WithChromeProfile(url, email) {
    return (email != "") ? "{chrome:" . email . "}" . url : url
}

; Edit window button: change the Chrome profile of the target in editCtrl
ChromeProfileIn(gWin, editCtrl, shortcut) {
    gWin.Opt("+OwnDialogs")
    SplitChromeTarget(Trim(editCtrl.Value), &email, &url)
    if (!RegExMatch(url, "i)^https?://")) {
        MsgBox("A Chrome profile can be chosen for a web address (https://...) only.",
               "Chrome Profile", "Iconi")
        return
    }
    pick := PickChromeProfile(shortcut, email, gWin)
    if (pick.ok)
        editCtrl.Value := WithChromeProfile(url, pick.email)
}

;------------------------------------------------
; JSON (read only) - for Chrome's Local State file
;------------------------------------------------
; Objects become Maps, arrays Arrays, true/false 1/0, null "". Throws on
; anything that isn't valid JSON. Nesting is limited to 64 levels.
JsonParse(txt) {
    s := {t: txt, p: 1}
    if (SubStr(txt, 1, 1) = Chr(0xFEFF))
        s.p := 2
    v := JsonValue(s, 0)
    JsonWs(s)
    if (s.p <= StrLen(s.t))
        throw Error("extra text at " . s.p)
    return v
}

JsonWs(s) {
    if (RegExMatch(s.t, "\G[ \t\r\n]+", &m, s.p))
        s.p += m.Len
}

JsonValue(s, depth) {
    if (depth > 64)
        throw Error("nested too deeply")
    JsonWs(s)
    c := SubStr(s.t, s.p, 1)
    if (c = "{") {
        obj := Map()
        s.p++
        JsonWs(s)
        if (SubStr(s.t, s.p, 1) = "}") {
            s.p++
            return obj
        }
        loop {
            JsonWs(s)
            if (SubStr(s.t, s.p, 1) != '"')
                throw Error("expected a name at " . s.p)
            k := JsonString(s)
            JsonWs(s)
            if (SubStr(s.t, s.p, 1) != ":")
                throw Error("expected : at " . s.p)
            s.p++
            obj[k] := JsonValue(s, depth + 1)
            JsonWs(s)
            c := SubStr(s.t, s.p, 1)
            s.p++
            if (c = "}")
                return obj
            if (c != ",")
                throw Error("expected , or } at " . (s.p - 1))
        }
    }
    if (c = "[") {
        arr := []
        s.p++
        JsonWs(s)
        if (SubStr(s.t, s.p, 1) = "]") {
            s.p++
            return arr
        }
        loop {
            arr.Push(JsonValue(s, depth + 1))
            JsonWs(s)
            c := SubStr(s.t, s.p, 1)
            s.p++
            if (c = "]")
                return arr
            if (c != ",")
                throw Error("expected , or ] at " . (s.p - 1))
        }
    }
    if (c = '"')
        return JsonString(s)
    if (RegExMatch(s.t, "\G-?(0|[1-9][0-9]*)(\.[0-9]+)?([eE][+\-]?[0-9]+)?", &m, s.p) && m.Len > 0) {
        s.p += m.Len
        return Number(m[0])
    }
    for word, val in Map("true", 1, "false", 0, "null", "") {
        if (SubStr(s.t, s.p, StrLen(word)) == word) {
            s.p += StrLen(word)
            return val
        }
    }
    throw Error("unexpected text at " . s.p)
}

JsonString(s) {
    ; possessive (++ *+): long values don't use up the regex engine's stack
    if (!RegExMatch(s.t, '\G"((?:[^"\\\x00-\x1F]++|\\.)*+)"', &m, s.p))
        throw Error("bad text value at " . s.p)
    s.p += m.Len
    raw := m[1]
    if (!InStr(raw, "\"))
        return raw
    out := ""
    i := 1
    n := StrLen(raw)
    while (i <= n) {
        c := SubStr(raw, i, 1)
        if (c != "\") {
            out .= c
            i++
            continue
        }
        e := SubStr(raw, i + 1, 1)
        i += 2
        switch e, true {
            case '"', "\", "/": out .= e
            case "b": out .= "`b"
            case "f": out .= Chr(12)
            case "n": out .= "`n"
            case "r": out .= "`r"
            case "t": out .= "`t"
            case "u":
                hex := SubStr(raw, i, 4)
                if (!RegExMatch(hex, "^[0-9A-Fa-f]{4}$"))
                    throw Error("bad \u escape")
                code := Integer("0x" . hex)
                i += 4
                ; A surrogate pair (emoji and the like) makes one character
                if (code >= 0xD800 && code <= 0xDBFF
                    && RegExMatch(SubStr(raw, i, 6), "^\\u([Dd][C-Fc-f][0-9A-Fa-f]{2})$", &lo)) {
                    code := 0x10000 + ((code - 0xD800) << 10) + (Integer("0x" . lo[1]) - 0xDC00)
                    i += 6
                } else if (code >= 0xD800 && code <= 0xDFFF) {
                    code := 0xFFFD          ; a lone half: replacement character
                }
                out .= (code = 0) ? "" : Chr(code)
            default:
                throw Error("bad escape \" . e)
        }
    }
    return out
}

;------------------------------------------------
; LAUNCH TARGET
;------------------------------------------------
LaunchTarget(target, shortcut := "") {
    target := Trim(target)
    ; Re-check every time a launcher fires (see IsAllowedTarget)
    if (!IsAllowedTarget(target, "launch"))
        return
    if (shortcut != "")
        TrackUsage(shortcut, "launcher")

    try {
        if (SplitChromeTarget(target, &cEmail, &cUrl)) {
            ; v2.3.0: open in the Chrome profile signed in as cEmail
            if (!LaunchInChrome(cEmail, cUrl))
                return
        } else if (RegExMatch(target, "i)^[a-z][a-z0-9+.\-]+:")) {
            ; Web link, email or protocol handler
            Run(target)
        } else {
            SplitTarget(target, &path, &args)
            ; Fail fast on a missing file or offline drive instead of a
            ; long freeze or a vague Windows error
            if (InStr(path, "\") && !FileExist(path)) {
                PlayFeedback("ErrorSound")
                MsgBox("Target not found - it may be offline or the path has moved.`n`n" .
                       path, "Launch Error", "Icon!")
                return
            }
            Run('"' . path . '"' . (args != "" ? " " . args : ""))
        }
        PlayFeedback("LaunchSound")
    } catch Error as err {
        PlayFeedback("ErrorSound")
        MsgBox("Could not launch: " . target . "`n`nError: " . err.Message,
               "Launch Error", "Icon!")
    }
}

;------------------------------------------------
; TEXT EXPANSION LOADING
;------------------------------------------------
MakeExpansionCallback(text, sc, typed := "", cap := false) {
    ; A_EndChar = the key that ended the shortcut (Space, Enter, Tab, a
    ; comma ...), or "" when it fired instantly. Read here, in the
    ; hotstring's own thread, so it belongs to this shortcut.
    return (*) => DoExpand(text, sc, typed, cap, A_EndChar)
}

; typed = what was really typed (Addr, addrr ...) - Undo puts that back.
; cap = typed with a capital first letter (Auto Capitalization).
DoExpand(text, sc, typed := "", cap := false, endChar := "") {
    global config
    if (typed = "")
        typed := sc
    ; v2.1.9: the text ends with the key that ended the shortcut, so
    ; addr + Enter still makes a new line and "addr," keeps its comma
    ; (the hotstring's O option removes that key). Instant shortcuts and
    ; the Quick Picker have no ending key: they get a space, as before.
    tail := (endChar = "") ? " " : endChar

    ; ── Step 1: protect sequence tokens before running ResolvePlaceholders ───
    ; Scan character-by-character to correctly handle nested braces like
    ; {key:{Tab}} without confusing the placeholder resolver. A token counts
    ; only if its braces balance (depth returns to 0). An unclosed one is
    ; NOT a token: its opening brace is kept as plain, shielded text, so it
    ; is typed literally and never run, and the rest of the payload is
    ; scanned normally instead of being swallowed into the token.
    seqTokens := []
    protected := ""
    i := 1
    textLen := StrLen(text)
    while (i <= textLen) {
        ch := SubStr(text, i, 1)
        if (ch = "{" && RegExMatch(SubStr(text, i), "^\{(key|wait|focus|image):")) {
            depth  := 0
            closed := false
            j := i
            while (j <= textLen) {
                c := SubStr(text, j, 1)
                if (c = "{")
                    depth++
                else if (c = "}")
                    depth--
                j++
                if (depth = 0) {
                    closed := true
                    break
                }
            }
            if (closed) {
                seqTokens.Push(SubStr(text, i, j - i))
                protected .= Chr(0xE001) . seqTokens.Length . Chr(0xE001)
                i := j
                continue
            }
            ; Unclosed / unbalanced: plain text. Shielded so no later stage
            ; can read it as {key:...}; UnshieldBraces types it back as "{".
            protected .= Chr(0xE000)
            i++
            continue
        }
        protected .= ch
        i++
    }

    ; ── Step 2: resolve non-sequence placeholders ────────────────────────────
    resolved := ResolvePlaceholders(protected)
    ; Auto Capitalization: only a plain lowercase letter at the very start
    ; (a text that starts with a {key:} step or a symbol is left alone)
    if (cap && RegExMatch(resolved, "^\p{Ll}"))
        resolved := StrUpper(SubStr(resolved, 1, 1)) . SubStr(resolved, 2)

    ; ── Step 3: restore sequence tokens ──────────────────────────────────────
    for idx, tok in seqTokens
        resolved := StrReplace(resolved, Chr(0xE001) . idx . Chr(0xE001), tok)

    TrackUsage(sc, "expansion")
    PlayFeedback("ExpandSound")

    ; ── Step 4: type it ──────────────────────────────────────────────────────
    ;   Sequence tokens recognised:
    ;     {key:X}         – send keystroke X (any AHK Send key notation)
    ;     {wait:N}        – sleep N milliseconds
    ;     {focus:Title}   – activate window whose title contains Title
    ;     {image:name.png} – paste a picture from the images folder (v2.2.0)
    ;
    ;   A short pause (SequenceDelay) is inserted before every {key:} and
    ;   {focus:} so the target application has time to open dialogs or move focus.
    ;
    ;   A space is typed after the text (the trigger's own ending space is
    ;   suppressed). In a sequence, the space only follows the final text.
    ; ─────────────────────────────────────────────────────────────────────────

    hasSequence := (InStr(resolved, "{key:") || InStr(resolved, "{wait:") || InStr(resolved, "{focus:")
                    || InStr(resolved, "{image:"))
    ; v2.2.0: a shortcut with a picture never re-sends an Enter that ended
    ; it - in a chat or text message, Enter would send the message before
    ; you've checked what was attached. You press Send yourself.
    if (tail = "`n" && InStr(resolved, "{image:"))
        tail := ""

    if (!hasSequence) {
        ; ── Simple (no-sequence) path ───────────────────────────────────────
        cursorPos := TakeCursorMarker(&resolved)
        resolved  := UnshieldBraces(resolved)
        if (resolved = "")
            return
        ; Text that already ends in a space or tab ("Dear ") gets no second
        ; space. Enter, Tab or punctuation that ended the shortcut is still typed.
        if (tail = " " && RegExMatch(resolved, "[ \t]$"))
            tail := ""
        autoSp := (tail = " " && cursorPos = 0 && !RegExMatch(resolved, "\s$"))
        SendExpandText(resolved, config, tail, autoSp)
        if (cursorPos > 0)
            Send("{Left " . (cursorPos + StrLen(tail)) . "}")   ; past the ending character
        ; Undo deletes exactly what was typed. Once the caret has moved
        ; back into the text, backspacing would delete the wrong characters.
        RecordExpansionHistory(sc, typed, cursorPos > 0 ? -1 : StrLen(resolved) + StrLen(tail))
        if (autoSp)
            AutoSpacingLinkHistory()
        return
    }

    ; ── Sequence path ────────────────────────────────────────────────────────
    ; Walk character-by-character through resolved, collecting text segments
    ; and sequence tokens, then execute them in order.

    si        := 1
    sLen      := StrLen(resolved)
    textAccum := ""

    loop {
        if (si > sLen)
            break
        sch := SubStr(resolved, si, 1)

        ; Check for a sequence token starting here
        if (sch = "{") {
            srest := SubStr(resolved, si)
            if (RegExMatch(srest, "^\{(key|wait|focus|image):")) {
                ; Consume full token using brace depth. An unbalanced token
                ; is typed as text, never run (backstop for Step 1).
                sdepth  := 0
                sclosed := false
                sj := si
                while (sj <= sLen) {
                    sc2 := SubStr(resolved, sj, 1)
                    if (sc2 = "{")
                        sdepth++
                    else if (sc2 = "}")
                        sdepth--
                    sj++
                    if (sdepth = 0) {
                        sclosed := true
                        break
                    }
                }
                if (!sclosed) {
                    textAccum .= sch
                    si++
                    continue
                }
                seqTok := SubStr(resolved, si, sj - si)

                ; Flush text typed before this token - no trailing space here.
                ; ({cursor} only works in the final text of a sequence.)
                if (textAccum != "") {
                    TakeCursorMarker(&textAccum)
                    if (textAccum != "")
                        SendExpandText(UnshieldBraces(textAccum), config, false)
                    textAccum := ""
                }

                ; Parse and execute the token
                ; seqTok is like {key:VALUE} or {wait:500} or {focus:Title}
                if (!RegExMatch(seqTok, "^\{(key|wait|focus|image):(.+)\}$", &stok)) {
                    si := sj
                    continue  ; skip malformed token silently
                }
                stokType  := stok[1]
                stokValue := Trim(stok[2])
                if (stokValue = "") {
                    si := sj
                    continue  ; skip empty value token
                }

                if (stokType = "key") {
                    Sleep(config["Performance"]["SequenceDelay"])
                    Send(stokValue)
                } else if (stokType = "wait") {
                    ; Capped, so a mistyped or imported {wait:} can't freeze
                    ; the expansion (and the keyboard hooks) for minutes
                    ms := IsInteger(stokValue) ? Integer(stokValue) : 0
                    if (ms > config["Performance"]["MaxWaitMs"])
                        ms := config["Performance"]["MaxWaitMs"]
                    if (ms > 0)
                        Sleep(ms)
                } else if (stokType = "image") {
                    ; v2.2.0: paste a saved picture (images folder only)
                    Sleep(config["Performance"]["SequenceDelay"])
                    PasteImage(stokValue, sc)
                } else if (stokType = "focus") {
                    Sleep(config["Performance"]["SequenceDelay"])
                    ; Match by program (notepad.exe) or by window title. If that
                    ; window can't be brought to the front, stop: typing the rest
                    ; into whatever is active could put private text in the
                    ; wrong place.
                    crit := WinExist("ahk_exe " . stokValue) ? "ahk_exe " . stokValue : stokValue
                    focused := false
                    if (WinExist(crit)) {
                        try WinActivate(crit)
                        focused := (WinWaitActive(crit, , 2) != 0)
                    }
                    if (!focused) {
                        PlayFeedback("ErrorSound")
                        TrayTip("Shortcut Stopped", "'" . sc . "' couldn't switch to '" .
                                stokValue . "', so the rest wasn't typed.", "Icon!")
                        RecordExpansionHistory(sc, typed, -1)
                        return
                    }
                }

                si := sj
                continue
            }
        }

        textAccum .= sch
        si++
    }

    ; Final text gets the trailing space and may position the caret
    cursorPos := 0
    if (textAccum != "") {
        cursorPos := TakeCursorMarker(&textAccum)
        if (tail = " " && RegExMatch(textAccum, "[ \t]$"))
            tail := ""                     ; no second space (see the simple path)
        if (textAccum != "")
            SendExpandText(UnshieldBraces(textAccum), config, tail)
    }
    if (cursorPos > 0)
        Send("{Left " . (cursorPos + StrLen(tail)) . "}")

    ; Sequences send keystrokes that can't be reversed by backspacing
    RecordExpansionHistory(sc, typed, -1)
}

; Removes a {cursor} or {cursor:N} marker from text and returns how many
; characters left of the end of the text the caret should go (0 = none).
TakeCursorMarker(&text) {
    if (!RegExMatch(text, "\{cursor(?::(\d+))?\}", &m))
        return 0
    if (m[1] != "")
        pos := Integer(m[1])
    else
        pos := StrLen(text) - m.Pos + 1 - m.Len
    text := SubStr(text, 1, m.Pos - 1) . SubStr(text, m.Pos + m.Len)
    ; Any further markers are ignored
    text := RegExReplace(text, "\{cursor(?::\d+)?\}")
    return pos
}

; Puts text on the clipboard while asking Windows to keep it out of
; clipboard history (Win+V) and cloud clipboard sync - expansions may
; contain private information. All three privacy markers must be set; if
; any step fails, the clipboard is emptied before it is closed (so the
; text is never left there unprotected).
; CloseClipboard is in a finally block, so no error - expected or not -
; can leave the Windows clipboard locked for every other program. Memory
; not yet handed to Windows is freed if a step fails. The function runs
; Critical while it owns the clipboard, so nothing interrupts it there.
; Returns 1 = done, 0 = clipboard busy and not touched, -1 = failed after
; the clipboard was emptied (the caller types instead and restores it).
SetClipboardPrivate(txt) {
    opened := false
    loop 5 {
        if (DllCall("OpenClipboard", "Ptr", A_ScriptHwnd)) {
            opened := true
            break
        }
        Sleep(20)
    }
    if (!opened)
        return 0                 ; clipboard not touched at all

    wasCritical := A_IsCritical
    Critical("On")               ; nothing interrupts us while we own the clipboard
    ok    := false
    hText := 0                   ; non-zero = we still own this memory
    hVal  := 0
    try {
        if (!DllCall("EmptyClipboard"))
            throw Error("EmptyClipboard failed")
        ; The text itself (CF_UNICODETEXT = 13)
        hText := DllCall("GlobalAlloc", "UInt", 0x42, "UPtr", (StrLen(txt) + 1) * 2, "Ptr")
        if (!hText)
            throw Error("GlobalAlloc failed")
        pText := DllCall("GlobalLock", "Ptr", hText, "Ptr")
        if (!pText)
            throw Error("GlobalLock failed")
        StrPut(txt, pText, "UTF-16")
        DllCall("GlobalUnlock", "Ptr", hText)
        if (!DllCall("SetClipboardData", "UInt", 13, "Ptr", hText, "Ptr"))
            throw Error("SetClipboardData failed")
        hText := 0               ; Windows owns it now
        ; Privacy markers recognised by Windows 10/11 clipboard history
        for , fmtName in ["ExcludeClipboardContentFromMonitorProcessing",
                          "CanIncludeInClipboardHistory",
                          "CanUploadToCloudClipboard"] {
            fmt := DllCall("RegisterClipboardFormat", "Str", fmtName, "UInt")
            if (!fmt)
                throw Error("RegisterClipboardFormat failed: " . fmtName)
            hVal := DllCall("GlobalAlloc", "UInt", 0x42, "UPtr", 4, "Ptr")   ; zeroed DWORD = "no"
            if (!hVal)
                throw Error("GlobalAlloc failed: " . fmtName)
            if (!DllCall("SetClipboardData", "UInt", fmt, "Ptr", hVal, "Ptr"))
                throw Error("SetClipboardData failed: " . fmtName)
            hVal := 0            ; Windows owns it now
        }
        ok := true
    } catch Any {
        ; handled in finally
    } finally {
        if (hText)
            DllCall("GlobalFree", "Ptr", hText)
        if (hVal)
            DllCall("GlobalFree", "Ptr", hVal)
        ; Never leave unmarked text behind: empty it if anything failed
        if (!ok)
            try DllCall("EmptyClipboard")
        DllCall("CloseClipboard")     ; always runs - the clipboard is never left locked
        Critical(wasCritical)
    }
    return ok ? 1 : -1               ; -1 = emptied; caller types instead and restores
}

; Types a chunk of text by pasting it, then restores the user's clipboard
; autoSpace = start Auto Spacing the moment the trailing space is typed
; (not after the clipboard is put back - a quick "." would be missed)
; addSpace = true (a space after the text), false (nothing), or the exact
; character to type after it (the key that ended the shortcut)
SendExpandText(txt, cfg, addSpace := true, autoSpace := false) {
    global privateTyping
    tail := (Type(addSpace) = "String") ? addSpace : (addSpace ? " " : "")
    ; Private typing mode (tray menu): the clipboard is never touched, so no
    ; clipboard history or clipboard manager - Microsoft's or anyone else's -
    ; can ever see the text. Slower for long text.
    if (privateTyping) {
        TypeExpandText(txt . tail, cfg)
        if (autoSpace)
            StartAutoSpacing()
        return
    }
    savedClip := ClipboardAll()
    ; The old clipboard is put back only if nothing else has changed the
    ; clipboard since this script last did - Windows counts every change
    ; (GetClipboardSequenceNumber), so a newer copy is never overwritten.
    r := SetClipboardPrivate(txt)
    mySeq := DllCall("GetClipboardSequenceNumber", "UInt")
    if (r = 1 && ClipWait(1)) {
        Send("^v")
        Sleep(150)          ; let the target app process the paste
        SendTail(tail)      ; as a separate keystroke - not trimmed by the app
        if (autoSpace)
            StartAutoSpacing()
        Sleep(cfg["Performance"]["ClipRestoreDelay"])   ; slow apps (RDP, Electron) may still be pasting
        if (DllCall("GetClipboardSequenceNumber", "UInt") = mySeq)
            A_Clipboard := savedClip
        return
    }
    ; If the private copy fails, type the text instead of putting it on the
    ; clipboard without the privacy markers (Win+V history, cloud sync)
    TypeExpandText(txt . tail, cfg)
    if (autoSpace)
        StartAutoSpacing()
    if (r != 0 && DllCall("GetClipboardSequenceNumber", "UInt") = mySeq)
        A_Clipboard := savedClip       ; only if we changed it and nobody else has since
}

; The key after a pasted expansion. Space, Enter and Tab are sent as real
; key presses, as before v2.1.9: some apps (browsers, Electron apps such
; as Slack or Claude) drop a "typed" space that arrives right after a paste.
; Punctuation (, . ! ?) is typed as text, so the keyboard layout can't
; change it.
SendTail(tail) {
    switch tail {
        case "":    return
        case " ":   Send("{Space}")
        case "`n":  Send("{Enter}")
        case "`t":  Send("{Tab}")
        default:    SendText(tail)
    }
}

; Types text key by key ({Text} mode, so ! ^ + { } are typed literally)
TypeExpandText(txt, cfg) {
    if (StrLen(txt) > cfg["Performance"]["LargeTextThreshold"])
        SendEvent("{Text}" . txt)
    else
        SendText(txt)
}

;------------------------------------------------
; PICTURE SHORTCUTS (v2.2.0)
;------------------------------------------------
; A text expansion can paste a picture: {image:name.png}. The picture is a
; snip (Win+Shift+S) or a picture file, saved as a PNG in the images folder
; next to this script. Typing the shortcut puts the picture on the
; clipboard (kept out of clipboard history and cloud sync, like text),
; presses Ctrl+V, then puts the old clipboard back.
;
; Safety rules:
;   - {image:} reads ONLY from the images folder: a plain file name made of
;     letters, digits, - and _ ending in .png. No folders, no "..", no drive
;     letters or \\network paths - an imported shortcut can't make this
;     script read any other file on the PC.
;   - only real PNG files (checked by their first bytes, not the name);
;     size limits, so a huge picture can't freeze the paste
;   - every picture is re-saved as a fresh PNG when it is added. That also
;     drops hidden photo details (camera, date, GPS location).
;   - a picture is shown before it is saved, so you see exactly what will
;     be pasted again and again
;   - an Enter that ended the shortcut is not re-sent (see DoExpand), so a
;     chat message is never sent before you've checked it
global imagesDir := A_ScriptDir . "\images"
global gdipToken := 0
; Limits. The first three can be changed in prefs.ini [Images].
global imageCfg := Map(
    "WarnWidth",    1200,       ; wider than this = "large" warning (text messages)
    "WarnKB",       1000,       ; bigger file than this = "large" warning (MMS limits are often ~1 MB)
    "ShrinkWidth",  1000,       ; Shrink makes it this wide (and at most 1.5x as tall)
    "KeepPixels",   16000000,   ; a saved picture can't be bigger than this (4000 x 4000)
    "LoadPixels",   50000000,   ; a picture to add can't be bigger than this
    "MaxFileMB",    10,         ; a saved picture's file can't be bigger than this
    "AddFileMB",    50,         ; a picture file to add can't be bigger than this
    "RestoreDelay", 1000,       ; ms after pasting a picture before the old clipboard returns
    "SnipWaitSec",  60,         ; how long to wait for a snip
    "GifTargetKB",  600         ; v2.2.2: GIFs over this get "too big for texts" and Shrink aims under it
)

LoadImagePrefs() {
    global prefsPath, imageCfg
    if (!FileExist(prefsPath))
        return
    for key, lim in Map("WarnWidth", [200, 8000], "WarnKB", [50, 10000],
                        "ShrinkWidth", [200, 4000], "GifTargetKB", [100, 5000]) {
        try {
            v := IniRead(prefsPath, "Images", key, "")
            if (IsInteger(v) && Integer(v) >= lim[1] && Integer(v) <= lim[2])
                imageCfg[key] := Integer(v)
        }
    }
}

; A name {image:} may use: letters, digits, - and _ , then .png
; v2.2.2: .gif too (animated GIFs are kept as they are)
IsSafeImageName(name) => RegExMatch(name, "i)^[a-z0-9][a-z0-9_-]{0,59}\.(png|gif)$")
IsGifName(name) => RegExMatch(name, "i)\.gif$")

; The full path of a picture in the images folder, or "" with the reason
ImagePathFor(name, &why) {
    global imagesDir, imageCfg
    why := ""
    name := Trim(name)
    if (!IsSafeImageName(name)) {
        why := "'" . name . "' isn't a picture name this script uses (letters, digits, - and _, ending in .png or .gif)"
        return ""
    }
    path := imagesDir . "\" . name
    attr := DllCall("GetFileAttributesW", "Str", path, "UInt")
    if (attr = 0xFFFFFFFF || (attr & 0x10)) {           ; missing, or a folder
        why := "the picture '" . name . "' isn't in the images folder"
        return ""
    }
    if (attr & 0x400) {                                 ; a link to somewhere else
        why := "'" . name . "' is a link to another place, not a picture file"
        return ""
    }
    if (FileGetSize(path) > imageCfg["MaxFileMB"] * 1024 * 1024) {
        why := "the picture '" . name . "' is larger than " . imageCfg["MaxFileMB"] . " MB"
        return ""
    }
    if (IsGifName(name) ? !IsGifFile(path) : !IsPngFile(path)) {
        why := "'" . name . "' isn't a " . (IsGifName(name) ? "GIF" : "PNG") . " picture"
        return ""
    }
    return path
}

; True if the file starts like every GIF does (GIF87a or GIF89a)
IsGifFile(path) {
    try {
        f := FileOpen(path, "r")
        buf := Buffer(6, 0)
        n := f.RawRead(buf, 6)
        f.Close()
        return n = 6 && StrGet(buf, 6, "CP0") ~= "^GIF8[79]a$"
    }
    return false
}

; Number of frames in a GIF (1 = a still GIF). 0 = not a readable GIF.
GifFrameCount(path) {
    if (!IsGifFile(path) || !GdipStart())
        return 0
    pImg := 0
    if (DllCall("gdiplus\GdipCreateBitmapFromFile", "Str", path, "Ptr*", &pImg) != 0 || !pImg)
        return 0
    guid := Buffer(16, 0)                           ; FrameDimensionTime
    DllCall("ole32\CLSIDFromString", "Str", "{6AEDBD6D-3FB5-418A-83A6-7F45229DC872}", "Ptr", guid)
    count := 0
    DllCall("gdiplus\GdipImageGetFrameCount", "Ptr", pImg, "Ptr", guid, "UInt*", &count)
    GdipFree(pImg)
    return count
}

; True if the file starts with the 8 bytes every PNG starts with
IsPngFile(path) {
    try {
        f := FileOpen(path, "r")
        buf := Buffer(8, 0)
        n := f.RawRead(buf, 8)
        f.Close()
        if (n != 8)
            return false
        sig := [0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A]
        for i, b in sig {
            if (NumGet(buf, i - 1, "UChar") != b)
                return false
        }
        return true
    }
    return false
}

; True if any text expansion uses this picture
ImageInUse(name) {
    global loadedExpansions
    for , val in loadedExpansions {
        if (InStr(val, "{image:" . name . "}"))      ; InStr ignores case, like Windows names
            return true
    }
    return false
}

; The picture names in a text, in order
ImageNamesIn(text) {
    names := []
    pos := 1
    while (found := RegExMatch(text, "\{image:([^{}]*)\}", &m, pos)) {
        names.Push(Trim(m[1]))
        pos := found + m.Len
    }
    return names
}

; A free file name for a new picture, made from the shortcut name.
; ext = ".png" or ".gif"; a name taken by either kind counts as taken.
NewImageName(suggest, ext := ".png") {
    global imagesDir
    base := RegExReplace(StrLower(suggest), "[^a-z0-9_-]")
    base := RegExReplace(base, "^[_-]+")
    if (base = "")
        base := "picture"
    base := SubStr(base, 1, 40)
    stem := base
    n := 2
    while (FileExist(imagesDir . "\" . stem . ".png") || FileExist(imagesDir . "\" . stem . ".gif"))
        stem := base . "-" . n++
    return stem . ext
}

; ── GDI+ (Windows' own picture library) ─────────────────────────────────
GdipStart() {
    global gdipToken
    if (gdipToken)
        return true
    if (!DllCall("GetModuleHandle", "Str", "gdiplus", "Ptr"))
        DllCall("LoadLibrary", "Str", "gdiplus", "Ptr")
    si := Buffer(A_PtrSize = 8 ? 24 : 16, 0)
    NumPut("UInt", 1, si, 0)                     ; GdiplusVersion = 1
    tok := 0
    if (DllCall("gdiplus\GdiplusStartup", "UPtr*", &tok, "Ptr", si, "Ptr", 0) != 0 || !tok)
        return false
    gdipToken := tok
    return true
}

GdipFree(pBmp) {
    if (pBmp)
        DllCall("gdiplus\GdipDisposeImage", "Ptr", pBmp)
}

BitmapSize(pBmp, &w, &h) {
    w := 0, h := 0
    DllCall("gdiplus\GdipGetImageWidth",  "Ptr", pBmp, "UInt*", &w)
    DllCall("gdiplus\GdipGetImageHeight", "Ptr", pBmp, "UInt*", &h)
}

; A new in-memory picture of w x h with src drawn into it (scaled
; smoothly). bg = a colour to put behind see-through parts (0xFFFFFFFF =
; white), "" = keep them see-through. Returns 0 on failure.
DrawBitmap(src, w, h, bg := "") {
    p := 0
    if (DllCall("gdiplus\GdipCreateBitmapFromScan0", "Int", w, "Int", h, "Int", 0,
                "Int", 0x26200A, "Ptr", 0, "Ptr*", &p) != 0 || !p)   ; 32 bpp ARGB
        return 0
    g := 0
    if (DllCall("gdiplus\GdipGetImageGraphicsContext", "Ptr", p, "Ptr*", &g) != 0 || !g) {
        GdipFree(p)
        return 0
    }
    if (bg != "")
        DllCall("gdiplus\GdipGraphicsClear", "Ptr", g, "UInt", bg)
    DllCall("gdiplus\GdipSetInterpolationMode", "Ptr", g, "Int", 7)  ; high-quality bicubic
    DllCall("gdiplus\GdipSetPixelOffsetMode",   "Ptr", g, "Int", 4)  ; high quality
    BitmapSize(src, &sw, &sh)
    ; Tile-flip at the edges, so scaling doesn't fade the picture's border
    attr := 0
    DllCall("gdiplus\GdipCreateImageAttributes", "Ptr*", &attr)
    if (attr)
        DllCall("gdiplus\GdipSetImageAttributesWrapMode", "Ptr", attr, "Int", 3, "UInt", 0, "Int", 0)
    r := DllCall("gdiplus\GdipDrawImageRectRectI", "Ptr", g, "Ptr", src,
                 "Int", 0, "Int", 0, "Int", w, "Int", h,
                 "Int", 0, "Int", 0, "Int", sw, "Int", sh,
                 "Int", 2, "Ptr", attr, "Ptr", 0, "Ptr", 0)        ; 2 = pixels
    if (attr)
        DllCall("gdiplus\GdipDisposeImageAttributes", "Ptr", attr)
    DllCall("gdiplus\GdipDeleteGraphics", "Ptr", g)
    if (r != 0) {
        GdipFree(p)
        return 0
    }
    return p
}

; Turns a phone photo the right way up (the camera's rotation note).
; Needed because re-saving drops that note.
ApplyPhotoRotation(pBmp) {
    size := 0
    if (DllCall("gdiplus\GdipGetPropertyItemSize", "Ptr", pBmp, "UInt", 0x0112, "UInt*", &size) != 0 || size < 16)
        return
    item := Buffer(size, 0)
    if (DllCall("gdiplus\GdipGetPropertyItem", "Ptr", pBmp, "UInt", 0x0112, "UInt", size, "Ptr", item) != 0)
        return
    pVal := NumGet(item, A_PtrSize = 8 ? 16 : 12, "Ptr")
    if (!pVal)
        return
    orient := NumGet(pVal, 0, "UShort")
    ; EXIF orientation -> GDI+ RotateFlipType
    flip := Map(2, 4, 3, 2, 4, 6, 5, 5, 6, 1, 7, 7, 8, 3)
    if (flip.Has(orient))
        DllCall("gdiplus\GdipImageRotateFlip", "Ptr", pBmp, "Int", flip[orient])
}

; Loads a picture file into memory (the file isn't kept open). 0 = failed
; or more than maxPixels.
LoadBitmap(path, maxPixels) {
    if (!GdipStart())
        return 0
    pFile := 0
    if (DllCall("gdiplus\GdipCreateBitmapFromFile", "Str", path, "Ptr*", &pFile) != 0 || !pFile)
        return 0
    p := 0
    try {
        ApplyPhotoRotation(pFile)
        BitmapSize(pFile, &w, &h)
        if (w > 0 && h > 0 && w * h <= maxPixels)
            p := DrawBitmap(pFile, w, h)
    }
    GdipFree(pFile)
    return p
}

; Saves an in-memory picture as a PNG file. True if it worked.
SaveBitmapPng(pBmp, path) {
    static clsid := 0
    if (!clsid) {
        clsid := Buffer(16, 0)
        DllCall("ole32\CLSIDFromString", "Str", "{557CF406-1A04-11D3-9A73-0000F81EF32E}", "Ptr", clsid)
    }
    try FileDelete(path)
    return DllCall("gdiplus\GdipSaveImageToFile", "Ptr", pBmp, "Str", path, "Ptr", clsid, "Ptr", 0) = 0
           && FileExist(path) != ""
}

; The picture on the clipboard (a snip) as an in-memory picture; 0 = none
ClipboardBitmap() {
    global imageCfg
    if (!GdipStart())
        return 0
    if (!DllCall("IsClipboardFormatAvailable", "UInt", 2) && !DllCall("IsClipboardFormatAvailable", "UInt", 8))
        return 0
    opened := false
    loop 10 {
        if (DllCall("OpenClipboard", "Ptr", A_ScriptHwnd)) {
            opened := true
            break
        }
        Sleep(30)
    }
    if (!opened)
        return 0
    p := 0
    try {
        ; CF_BITMAP - Windows also makes it from a snip's DIB
        hBmp := DllCall("GetClipboardData", "UInt", 2, "Ptr")
        if (hBmp) {
            pTmp := 0
            if (DllCall("gdiplus\GdipCreateBitmapFromHBITMAP", "Ptr", hBmp, "Ptr", 0, "Ptr*", &pTmp) = 0 && pTmp) {
                BitmapSize(pTmp, &w, &h)
                if (w > 0 && h > 0 && w * h <= imageCfg["LoadPixels"])
                    p := DrawBitmap(pTmp, w, h)   ; our own copy, made while the clipboard is open
                GdipFree(pTmp)
            }
        }
    } finally {
        DllCall("CloseClipboard")
    }
    return p
}

; Puts one block of bytes on the (open) clipboard in format fmt. Throws on
; failure; memory not yet owned by Windows is freed.
ClipPutBytes(fmt, src, size) {
    h := DllCall("GlobalAlloc", "UInt", 0x42, "UPtr", size, "Ptr")
    if (!h)
        throw Error("GlobalAlloc failed")
    try {
        p := DllCall("GlobalLock", "Ptr", h, "Ptr")
        if (!p)
            throw Error("GlobalLock failed")
        if (src)
            DllCall("RtlMoveMemory", "Ptr", p, "Ptr", src, "UPtr", size)
        DllCall("GlobalUnlock", "Ptr", h)
        if (!DllCall("SetClipboardData", "UInt", fmt, "Ptr", h, "Ptr"))
            throw Error("SetClipboardData failed")
        h := 0                                   ; Windows owns it now
    } finally {
        if (h)
            DllCall("GlobalFree", "Ptr", h)
    }
}

; Puts a picture on the clipboard with the same three privacy markers as
; SetClipboardPrivate (no clipboard history, no cloud sync). Two forms:
; a DIB that every program reads, on a white background, and the PNG file
; itself for programs that keep see-through parts (browsers, Office).
; Returns 1 = done, 0 = clipboard busy and not touched, -1 = failed after
; the clipboard was emptied.
SetClipboardImagePrivate(pBmp, pngPath) {
    BitmapSize(pBmp, &w, &h)
    if (w < 1 || h < 1)
        return 0
    ; Build the DIB first, before the clipboard is opened
    pFlat := DrawBitmap(pBmp, w, h, 0xFFFFFFFF)
    if (!pFlat)
        return 0
    stride := w * 4
    dib := Buffer(40 + stride * h, 0)
    NumPut("UInt", 40, "Int", w, "Int", h, "UShort", 1, "UShort", 32,
           "UInt", 0, "UInt", stride * h, dib, 0)         ; BITMAPINFOHEADER, bottom-up
    rect := Buffer(16, 0)
    NumPut("Int", 0, "Int", 0, "Int", w, "Int", h, rect)
    bd := Buffer(A_PtrSize = 8 ? 32 : 24, 0)
    ; Read the rows straight into the DIB, bottom row first (negative stride)
    NumPut("UInt", w, "UInt", h, "Int", -stride, "Int", 0x26200A, bd, 0)
    NumPut("Ptr", dib.Ptr + 40 + stride * (h - 1), bd, 16)
    locked := DllCall("gdiplus\GdipBitmapLockBits", "Ptr", pFlat, "Ptr", rect,
                      "UInt", 5, "Int", 0x26200A, "Ptr", bd) = 0  ; read | our own buffer
    if (locked)
        DllCall("gdiplus\GdipBitmapUnlockBits", "Ptr", pFlat, "Ptr", bd)
    GdipFree(pFlat)
    if (!locked)
        return 0
    png := ""
    try png := FileRead(pngPath, "RAW")

    opened := false
    loop 5 {
        if (DllCall("OpenClipboard", "Ptr", A_ScriptHwnd)) {
            opened := true
            break
        }
        Sleep(20)
    }
    if (!opened)
        return 0
    wasCritical := A_IsCritical
    Critical("On")
    ok := false
    try {
        if (!DllCall("EmptyClipboard"))
            throw Error("EmptyClipboard failed")
        ClipPutBytes(8, dib.Ptr, dib.Size)                     ; CF_DIB
        if (IsObject(png) && png.Size > 0) {
            fmtPng := DllCall("RegisterClipboardFormat", "Str", "PNG", "UInt")
            if (fmtPng)
                ClipPutBytes(fmtPng, png.Ptr, png.Size)
        }
        zero := Buffer(4, 0)                                   ; DWORD 0 = "no"
        for , fmtName in ["ExcludeClipboardContentFromMonitorProcessing",
                          "CanIncludeInClipboardHistory",
                          "CanUploadToCloudClipboard"] {
            fmt := DllCall("RegisterClipboardFormat", "Str", fmtName, "UInt")
            if (!fmt)
                throw Error("RegisterClipboardFormat failed: " . fmtName)
            ClipPutBytes(fmt, zero.Ptr, 4)
        }
        ok := true
    } catch Any {
        ; handled in finally
    } finally {
        if (!ok)
            try DllCall("EmptyClipboard")       ; never leave an unmarked picture behind
        DllCall("CloseClipboard")
        Critical(wasCritical)
    }
    return ok ? 1 : -1
}

; Pastes the picture {image:name} - called by DoExpand. True if pasted.
PasteImage(name, sc) {
    global imageCfg
    path := ImagePathFor(name, &why)
    if (path != "" && IsGifName(path))
        return PasteGifFile(path, sc)
    pBmp := path != "" ? LoadBitmap(path, imageCfg["KeepPixels"]) : 0
    if (!pBmp) {
        if (why = "")
            why := "the picture '" . Trim(name) . "' couldn't be opened"
        PlayFeedback("ErrorSound")
        TrayTip("Picture Not Pasted", "'" . sc . "': " . why . ".", "Icon!")
        return false
    }
    savedClip := ClipboardAll()
    r := SetClipboardImagePrivate(pBmp, path)
    GdipFree(pBmp)
    mySeq := DllCall("GetClipboardSequenceNumber", "UInt")
    if (r = 1) {
        Send("^v")
        ; Web apps read a pasted picture a moment later - wait longer than for text
        Sleep(imageCfg["RestoreDelay"])
        if (DllCall("GetClipboardSequenceNumber", "UInt") = mySeq)
            A_Clipboard := savedClip
        return true
    }
    if (r != 0 && DllCall("GetClipboardSequenceNumber", "UInt") = mySeq)
        A_Clipboard := savedClip
    PlayFeedback("ErrorSound")
    TrayTip("Picture Not Pasted", "'" . sc . "': the clipboard was busy. Try again.", "Icon!")
    return false
}

;  v2.2.2: an animated GIF is pasted as a file - the same as copying it in
; File Explorer and pressing Ctrl+V - because Windows has no clipboard
; format for animation. Gmail, Google Voice, Slack, Discord and Teams
; keep it moving; Outlook attaches it. Same privacy markers as pictures.
PasteGifFile(path, sc) {
    global imageCfg
    savedClip := ClipboardAll()
    r := SetClipboardFilePrivate(path)
    mySeq := DllCall("GetClipboardSequenceNumber", "UInt")
    if (r = 1) {
        Send("^v")
        Sleep(imageCfg["RestoreDelay"] + 500)     ; the app reads the file a moment later
        if (DllCall("GetClipboardSequenceNumber", "UInt") = mySeq)
            A_Clipboard := savedClip
        return true
    }
    if (r != 0 && DllCall("GetClipboardSequenceNumber", "UInt") = mySeq)
        A_Clipboard := savedClip
    PlayFeedback("ErrorSound")
    TrayTip("Picture Not Pasted", "'" . sc . "': the clipboard was busy. Try again.", "Icon!")
    return false
}

; Puts one file on the clipboard (CF_HDROP, "copy"), with the privacy
; markers. Returns 1 = done, 0 = clipboard busy and not touched, -1 =
; failed after the clipboard was emptied.
SetClipboardFilePrivate(path) {
    size := 20 + (StrLen(path) + 2) * 2
    drop := Buffer(size, 0)                    ; DROPFILES, then the path and two NULs
    NumPut("UInt", 20, drop, 0)                ; where the file list starts
    NumPut("Int", 1, drop, 16)                 ; wide (UTF-16) names
    StrPut(path, drop.Ptr + 20, "UTF-16")
    effect := Buffer(4, 0)
    NumPut("UInt", 1, effect)                  ; DROPEFFECT_COPY: never "move" the file
    opened := false
    loop 5 {
        if (DllCall("OpenClipboard", "Ptr", A_ScriptHwnd)) {
            opened := true
            break
        }
        Sleep(20)
    }
    if (!opened)
        return 0
    wasCritical := A_IsCritical
    Critical("On")
    ok := false
    try {
        if (!DllCall("EmptyClipboard"))
            throw Error("EmptyClipboard failed")
        ClipPutBytes(15, drop.Ptr, drop.Size)                  ; CF_HDROP
        fmt := DllCall("RegisterClipboardFormat", "Str", "Preferred DropEffect", "UInt")
        if (fmt)
            ClipPutBytes(fmt, effect.Ptr, 4)
        zero := Buffer(4, 0)
        for , fmtName in ["ExcludeClipboardContentFromMonitorProcessing",
                          "CanIncludeInClipboardHistory",
                          "CanUploadToCloudClipboard"] {
            fmt := DllCall("RegisterClipboardFormat", "Str", fmtName, "UInt")
            if (!fmt)
                throw Error("RegisterClipboardFormat failed: " . fmtName)
            ClipPutBytes(fmt, zero.Ptr, 4)
        }
        ok := true
    } catch Any {
        ; handled in finally
    } finally {
        if (!ok)
            try DllCall("EmptyClipboard")
        DllCall("CloseClipboard")
        Critical(wasCritical)
    }
    return ok ? 1 : -1
}

; ── Shrinking an animated GIF (v2.2.2) ───────────────────────────────────
; Text messages often refuse GIFs over ~600 KB. ShrinkGif makes a smaller
; copy that still moves: fewer pixels first, then fewer frames, trying
; until the file fits. GDI+ reads the frames (it puts partial frames
; together correctly); Windows Imaging Component (WIC, built into Windows)
; writes the new animated GIF. Nothing is installed.

WicGuid(s) {
    g := Buffer(16, 0)
    DllCall("ole32\CLSIDFromString", "Str", s, "Ptr", g)
    return g
}

; A PROPVARIANT: vt = 17 (byte), 18 (UShort) or 0x1011 (byte list, from a Buffer)
WicProp(vt, value) {
    pv := Buffer(A_PtrSize = 8 ? 24 : 16, 0)
    NumPut("UShort", vt, pv, 0)
    if (vt = 17)
        NumPut("UChar", value, pv, 8)
    else if (vt = 18)
        NumPut("UShort", value, pv, 8)
    else {                                      ; VT_VECTOR | VT_UI1
        NumPut("UInt", value.Size, pv, 8)
        NumPut("Ptr", value.Ptr, pv, 8 + A_PtrSize)
    }
    return pv
}

WicSetMeta(writer, name, pv) {
    try ComCall(7, writer, "Str", name, "Ptr", pv)      ; SetMetadataByName
}

; Writes the frames of srcGif (a GDI+ image), scaled to w x h and keeping
; every step-th frame, as an animated GIF at dst. True if it worked.
WriteGifFrames(pImg, frames, delays, w, h, step, dst) {
    static factory := 0
    if (!factory)
        factory := ComObject("{CACAF262-9370-4615-A13B-9F5539DA4C0A}",
                             "{EC5EC8A9-C395-4314-9C77-54D7A935FF70}")   ; IWICImagingFactory
    gifFormat := WicGuid("{1F8A5601-7D4D-4CBD-9C82-1BC8D4EEB9A5}")
    fmtBGR    := WicGuid("{6FDDC324-4E03-4BFE-B185-3D77768DC90E}")       ; 32bppBGR
    fmt8      := WicGuid("{6FDDC324-4E03-4BFE-B185-3D77768DC904}")       ; 8bppIndexed
    timeDim   := WicGuid("{6AEDBD6D-3FB5-418A-83A6-7F45229DC872}")
    try FileDelete(dst)
    ComCall(14, factory, "Ptr*", &pStream := 0)                          ; CreateStream
    stream := ComValue(13, pStream)
    ComCall(15, stream, "Str", dst, "UInt", 0x40000000)                  ; InitializeFromFilename, GENERIC_WRITE
    ComCall(8, factory, "Ptr", gifFormat, "Ptr", 0, "Ptr*", &pEnc := 0)  ; CreateEncoder
    enc := ComValue(13, pEnc)
    ComCall(3, enc, "Ptr", stream, "Int", 2)                             ; Initialize, no cache
    ; Loop forever (the NETSCAPE2.0 block every animated GIF has)
    try {
        ComCall(12, enc, "Ptr*", &pGw := 0)                              ; GetMetadataQueryWriter
        gw := ComValue(13, pGw)
        app := Buffer(11)
        StrPut("NETSCAPE2.0", app, 11, "CP0")
        loopData := Buffer(5, 0)
        NumPut("UChar", 3, "UChar", 1, "UChar", 0, "UChar", 0, "UChar", 0, loopData)
        WicSetMeta(gw, "/appext/Application", WicProp(0x1011, app))
        WicSetMeta(gw, "/appext/Data", WicProp(0x1011, loopData))
        WicSetMeta(gw, "/logscrdesc/Width", WicProp(18, w))
        WicSetMeta(gw, "/logscrdesc/Height", WicProp(18, h))
    }
    stride := w * 4
    pix := Buffer(stride * h, 0)
    rect := Buffer(16, 0)
    NumPut("Int", 0, "Int", 0, "Int", w, "Int", h, rect)
    bd := Buffer(A_PtrSize = 8 ? 32 : 24, 0)
    i := 0
    while (i < frames) {
        ; this frame's delay = all the frames it stands in for
        delay := 0
        loop step {
            k := i + A_Index - 1
            if (k < frames)
                delay += delays[k + 1]
        }
        DllCall("gdiplus\GdipImageSelectActiveFrame", "Ptr", pImg, "Ptr", timeDim, "UInt", i)
        pFrame := DrawBitmap(pImg, w, h, 0xFFFFFFFF)                    ; scaled, on white
        if (!pFrame)
            throw Error("A frame couldn't be drawn")
        NumPut("UInt", w, "UInt", h, "Int", stride, "Int", 0x26200A, bd, 0)
        NumPut("Ptr", pix.Ptr, bd, 16)
        DllCall("gdiplus\GdipBitmapLockBits", "Ptr", pFrame, "Ptr", rect, "UInt", 5, "Int", 0x26200A, "Ptr", bd)
        DllCall("gdiplus\GdipBitmapUnlockBits", "Ptr", pFrame, "Ptr", bd)
        GdipFree(pFrame)
        ComCall(20, factory, "UInt", w, "UInt", h, "Ptr", fmtBGR, "UInt", stride,
                "UInt", pix.Size, "Ptr", pix, "Ptr*", &pBmp := 0)        ; CreateBitmapFromMemory
        bmp := ComValue(13, pBmp)
        ComCall(9, factory, "Ptr*", &pPal := 0)                          ; CreatePalette
        pal := ComValue(13, pPal)
        ComCall(5, pal, "Ptr", bmp, "UInt", 256, "Int", 0)               ; InitializeFromBitmap
        ComCall(10, factory, "Ptr*", &pConv := 0)                        ; CreateFormatConverter
        conv := ComValue(13, pConv)
        ComCall(8, conv, "Ptr", bmp, "Ptr", fmt8, "Int", 0, "Ptr", pal,
                "Double", 0.0, "Int", 0)                                 ; Initialize: no dither (smaller), custom palette
        ComCall(10, enc, "Ptr*", &pFe := 0, "Ptr", 0)                    ; CreateNewFrame
        fe := ComValue(13, pFe)
        ComCall(3, fe, "Ptr", 0)                                         ; Initialize
        ComCall(4, fe, "UInt", w, "UInt", h)                             ; SetSize
        pf := Buffer(16)
        DllCall("RtlMoveMemory", "Ptr", pf, "Ptr", fmt8, "UPtr", 16)
        ComCall(6, fe, "Ptr", pf)                                        ; SetPixelFormat
        ComCall(8, fe, "Ptr", pal)                                       ; SetPalette
        try {
            ComCall(13, fe, "Ptr*", &pFw := 0)                           ; GetMetadataQueryWriter
            fw := ComValue(13, pFw)
            WicSetMeta(fw, "/grctlext/Delay", WicProp(18, Max(2, delay)))
            WicSetMeta(fw, "/grctlext/Disposal", WicProp(17, 1))         ; leave it: every frame is whole
        }
        ComCall(11, fe, "Ptr", conv, "Ptr", 0)                           ; WriteSource
        ComCall(12, fe)                                                  ; Commit
        fe := conv := pal := bmp := ""
        i += step
    }
    ComCall(11, enc)                                                     ; Commit
    enc := stream := ""                                                  ; closes the file
    return IsGifFile(dst)
}

; Makes a smaller animated copy of srcPath at dstPath, at most targetKB.
; Tries smaller sizes, then fewer frames. Returns "" if it worked, else
; the reason.
ShrinkGif(srcPath, dstPath, targetKB) {
    if (!GdipStart())
        return "Windows' picture library couldn't be started"
    pImg := 0
    if (DllCall("gdiplus\GdipCreateBitmapFromFile", "Str", srcPath, "Ptr*", &pImg) != 0 || !pImg)
        return "the GIF couldn't be opened"
    try {
        timeDim := WicGuid("{6AEDBD6D-3FB5-418A-83A6-7F45229DC872}")
        frames := 0
        DllCall("gdiplus\GdipImageGetFrameCount", "Ptr", pImg, "Ptr", timeDim, "UInt*", &frames)
        if (frames < 2)
            return "it isn't an animated GIF"
        if (frames > 1000)
            return "it has too many frames (" . frames . ")"
        BitmapSize(pImg, &w, &h)
        ; Delays in 1/100 s (PropertyTagFrameDelay); 10 if missing
        delays := []
        size := 0
        DllCall("gdiplus\GdipGetPropertyItemSize", "Ptr", pImg, "UInt", 0x5100, "UInt*", &size)
        item := size >= 16 ? Buffer(size, 0) : 0
        got := item && DllCall("gdiplus\GdipGetPropertyItem", "Ptr", pImg, "UInt", 0x5100, "UInt", size, "Ptr", item) = 0
        pVal := got ? NumGet(item, A_PtrSize = 8 ? 16 : 12, "Ptr") : 0
        n := got ? NumGet(item, 4, "UInt") // 4 : 0
        loop frames
            delays.Push(A_Index <= n && pVal ? Max(0, NumGet(pVal, (A_Index - 1) * 4, "Int")) : 10)
        ; Start no wider than 480 (a phone screen), then step down
        base := Min(1, 480 / w, 480 / h)
        tries := [[1, 1], [0.8, 1], [0.8, 2], [0.65, 2], [0.5, 2], [0.5, 3], [0.4, 3], [0.3, 4]]
        tmp := dstPath . ".try"
        for , t in tries {
            nw := Max(16, Round(w * base * t[1]))
            nh := Max(16, Round(h * base * t[1]))
            ToolTip("Shrinking the GIF... " . nw . " x " . nh . (t[2] > 1 ? ", fewer frames" : ""))
            if (!WriteGifFrames(pImg, frames, delays, nw, nh, t[2], tmp))
                return "Windows couldn't write the smaller GIF"
            if (FileGetSize(tmp) <= targetKB * 1024) {
                if (!DllCall("MoveFileEx", "Str", tmp, "Str", dstPath, "UInt", 0x9))
                    return "the smaller GIF couldn't be saved"
                return ""
            }
        }
        try FileDelete(tmp)
        return "even at its smallest it was still over " . targetKB . " KB"
    } catch Error as err {
        return "Windows couldn't make the smaller GIF (" . err.Message . ")"
    } finally {
        ToolTip()
        GdipFree(pImg)
        try FileDelete(dstPath . ".try")
    }
}

; ── Adding a picture ────────────────────────────────────────────────────
; Asks where the picture comes from (snip, the clipboard, a file), shows
; it, offers Shrink when it's large, and saves it in the images folder.
; suggest = the shortcut name (for the file name). replaceName = put the
; new picture in place of this file (same name). hideGui = a window to
; hide while snipping, so it isn't in the way. Returns the file name, or
; "" if nothing was saved.
PickPicture(suggest, replaceName := "", hideGui := "") {
    global imagesDir, imageCfg
    if (!GdipStart()) {
        MsgBox("Windows' picture library (GDI+) couldn't be started, so pictures can't be added.",
               "Pictures", "Icon!")
        return ""
    }
    src := AskPictureSource(replaceName != "")
    if (src = "")
        return ""
    try {
        if (!DirExist(imagesDir))
            DirCreate(imagesDir)
    } catch Error as err {
        MsgBox("The images folder couldn't be made:`n" . imagesDir . "`n`n" . err.Message,
               "Pictures", "Icon!")
        return ""
    }
    tempPath := imagesDir . "\~preview.png"
    pBmp := 0
    result := ""
    gifPath := ""            ; v2.2.2: an animated GIF file to keep as it is
    gifOriginal := ""        ; the chosen GIF, before any Shrink
    try {
        loop {
            if (!pBmp) {
                gifPath := ""
                gifOriginal := ""
                if (src = "snip")
                    pBmp := SnipToBitmap(hideGui)
                else if (src = "clip")
                    pBmp := ClipboardBitmap()
                else {
                    pBmp := FileToBitmap(&filePath)
                    if (pBmp && GifFrameCount(filePath) > 1)
                        gifPath := filePath
                }
                if (!pBmp) {
                    if (src = "clip")
                        MsgBox("There's no picture on the clipboard any more.", "Pictures", "Iconi")
                    return ""
                }
            }
            if (!SaveBitmapPng(pBmp, tempPath)) {
                MsgBox("The picture couldn't be saved in:`n" . imagesDir, "Pictures", "Icon!")
                return ""
            }
            choice := PreviewPicture(pBmp, tempPath, suggest, src, gifPath)
            if (choice = "cancel")
                return ""
            if (choice = "still") {
                gifPath := ""                     ; use the first frame as a still picture
                continue
            }
            if (choice = "gifshrink") {
                ; a smaller copy that still moves; shrinking again starts from the original
                if (gifOriginal = "")
                    gifOriginal := gifPath
                shrunk := imagesDir . "\~shrunk.gif"
                why := ShrinkGif(gifOriginal, shrunk, imageCfg["GifTargetKB"])
                if (why != "") {
                    MsgBox("The GIF couldn't be made small enough for a text message: " . why . ".`n`n" .
                           "You can still save it for email and chat, use a still picture, " .
                           "or choose a smaller GIF.", "Shrink GIF", "Iconi")
                    continue
                }
                pSmall := LoadBitmap(shrunk, imageCfg["LoadPixels"])
                if (pSmall) {
                    GdipFree(pBmp)
                    pBmp := pSmall
                }
                gifPath := shrunk
                continue                          ; show it again, smaller
            }
            if (choice = "retake") {
                GdipFree(pBmp)
                pBmp := 0
                if (src = "clip")
                    src := "snip"                 ; the clipboard has nothing new - snip instead
                continue
            }
            if (choice = "shrink") {
                pSmall := ShrinkBitmap(pBmp)
                if (pSmall) {
                    GdipFree(pBmp)
                    pBmp := pSmall
                }
                continue                          ; show it again, smaller
            }
            ; Save: move the file into place in one step. A replacement keeps
            ; the old name, with .gif or .png to match the new picture.
            ext := (gifPath != "") ? ".gif" : ".png"
            name := (replaceName != "") ? RegExReplace(replaceName, "i)\.(png|gif)$", ext)
                                        : NewImageName(suggest, ext)
            if (gifPath != "") {
                ; the GIF exactly as it is (copied, then checked, then moved)
                tempGif := imagesDir . "\~preview.gif"
                try FileCopy(gifPath, tempGif, true)
                if (!IsGifFile(tempGif)) {
                    try FileDelete(tempGif)
                    MsgBox("The GIF couldn't be copied into:`n" . imagesDir, "Pictures", "Icon!")
                    return ""
                }
                if (!DllCall("MoveFileEx", "Str", tempGif, "Str", imagesDir . "\" . name, "UInt", 0x9)) {
                    try FileDelete(tempGif)
                    MsgBox("The GIF couldn't be saved as:`n" . imagesDir . "\" . name .
                           "`n`n(Windows error " . A_LastError . ")", "Pictures", "Icon!")
                    return ""
                }
                result := name
                return result
            }
            if (!DllCall("MoveFileEx", "Str", tempPath, "Str", imagesDir . "\" . name, "UInt", 0x9)) {
                MsgBox("The picture couldn't be saved as:`n" . imagesDir . "\" . name .
                       "`n`n(Windows error " . A_LastError . ")", "Pictures", "Icon!")
                return ""
            }
            result := name
            return result
        }
    } finally {
        GdipFree(pBmp)
        try FileDelete(tempPath)
        try FileDelete(imagesDir . "\~shrunk.gif")
    }
}

; Snip, clipboard or file? Returns "snip", "clip", "file" or "".
AskPictureSource(replacing) {
    res := {v: ""}
    hasClip := DllCall("IsClipboardFormatAvailable", "UInt", 2) || DllCall("IsClipboardFormatAvailable", "UInt", 8)
    g := Gui("+AlwaysOnTop +ToolWindow", replacing ? "Replace Picture" : "Add a Picture")
    g.SetFont("s10", "Segoe UI")
    g.Add("Text", "x10 y10 w330", replacing ? "Where is the new picture?" : "Where is the picture?")
    g.Add("Button", "x10 y+10 w330 h30 Default", "&Snip part of the screen")
        .OnEvent("Click", (*) => (res.v := "snip", g.Destroy()))
    if (hasClip)
        g.Add("Button", "x10 y+6 w330 h30", "Use the picture on the &clipboard")
            .OnEvent("Click", (*) => (res.v := "clip", g.Destroy()))
    g.Add("Button", "x10 y+6 w330 h30", "Choose a picture or GIF &file...")
        .OnEvent("Click", (*) => (res.v := "file", g.Destroy()))
    g.Add("Button", "x10 y+12 w330 h28", "Cancel")
        .OnEvent("Click", (*) => g.Destroy())
    g.OnEvent("Close",  (*) => g.Destroy())
    g.OnEvent("Escape", (*) => g.Destroy())
    hwnd := g.Hwnd
    g.Show("w350")
    WinWaitClose("ahk_id " . hwnd)
    return res.v
}

; Opens the snipping tool and waits for the snip to reach the clipboard.
; Esc (which also closes the snipping tool) gives up. 0 = no snip.
SnipToBitmap(hideGui := "") {
    global imageCfg
    if (IsObject(hideGui))
        try hideGui.Hide()
    seq := DllCall("GetClipboardSequenceNumber", "UInt")
    Send("#+s")
    p := 0
    gaveUp := false
    start := A_TickCount
    ; Watches for Esc without taking it away from the snipping tool
    escHook := InputHook("V L0", "{Esc}")
    escHook.Start()
    try {
        loop {
            Sleep(100)
            if (escHook.EndReason = "EndKey") {
                gaveUp := true
                break
            }
            now := DllCall("GetClipboardSequenceNumber", "UInt")
            if (now != seq) {
                seq := now
                Sleep(150)                        ; let the snipping tool finish writing
                p := ClipboardBitmap()
                if (p)
                    break
            }
            if (A_TickCount - start > imageCfg["SnipWaitSec"] * 1000)
                break
        }
    } finally {
        try escHook.Stop()
        if (IsObject(hideGui))
            try hideGui.Show()
    }
    if (!p && !gaveUp)
        MsgBox("No snip arrived, so nothing was added.`n`nTry again, and drag around the part " .
               "of the screen you want.", "Pictures", "Iconi")
    return p
}

; Asks for a picture file. 0 = cancelled or not a picture. path = the
; chosen file (v2.2.2: PickPicture checks it for an animated GIF).
FileToBitmap(&path := "") {
    global imageCfg
    path := FileSelect(1, EnvGet("USERPROFILE") . "\Pictures", "Choose a Picture",
                       "Pictures (*.png; *.jpg; *.jpeg; *.bmp; *.gif)")
    if (path = "")
        return 0
    if (FileGetSize(path) > imageCfg["AddFileMB"] * 1024 * 1024) {
        MsgBox("That file is larger than " . imageCfg["AddFileMB"] . " MB. Choose a smaller picture.",
               "Pictures", "Icon!")
        return 0
    }
    p := LoadBitmap(path, imageCfg["LoadPixels"])
    if (!p)
        MsgBox("That file couldn't be opened as a picture (or it is very large).",
               "Pictures", "Icon!")
    return p
}

; True if the picture counts as large for text messages
ImageIsLarge(w, h, bytes) {
    global imageCfg
    return w > imageCfg["WarnWidth"] || h > imageCfg["WarnWidth"] * 1.5
        || bytes > imageCfg["WarnKB"] * 1024
}

; A smaller copy: at most ShrinkWidth wide and 1.5x that tall. A picture
; that is already narrow enough but has a large file gets 3/4 size.
ShrinkBitmap(pBmp) {
    global imageCfg
    BitmapSize(pBmp, &w, &h)
    sw := imageCfg["ShrinkWidth"]
    f := Min(sw / w, sw * 1.5 / h, 1)
    if (f >= 1)
        f := 0.75
    nw := Max(1, Round(w * f))
    nh := Max(1, Round(h * f))
    return DrawBitmap(pBmp, nw, nh)
}

; Shows the picture before it is saved. Returns "save", "shrink",
; "retake", "still" (an animated GIF used as a still picture) or "cancel".
PreviewPicture(pBmp, path, sc, src, gifPath := "") {
    global imageCfg
    if (gifPath != "")
        return PreviewGif(pBmp, path, sc, gifPath)
    BitmapSize(pBmp, &w, &h)
    bytes := FileGetSize(path)
    large := ImageIsLarge(w, h, bytes)
    tooBig := (w * h > imageCfg["KeepPixels"]) || (bytes > imageCfg["MaxFileMB"] * 1024 * 1024)
    ; Fit the picture into 560 x 380 on screen, never larger than it is
    f  := Min(560 / w, 380 / h, 1)
    pw := Max(1, Round(w * f))
    ph := Max(1, Round(h * f))
    res := {v: "cancel"}
    g := Gui("+AlwaysOnTop", "Picture for '" . sc . "'")
    g.SetFont("s10", "Segoe UI")
    g.BackColor := "FFFFFF"
    g.Add("Picture", "x" . (10 + (560 - pw) // 2) . " y10 w" . pw . " h" . ph . " Border", path)
    kb := Round(bytes / 1024)
    y := ph + 20
    g.Add("Text", "x10 y" . y . " w560", w . " x " . h . " pixels, " .
          (kb >= 1024 ? Round(kb / 1024, 1) . " MB" : kb . " KB"))
    y += 24
    if (tooBig) {
        t := g.Add("Text", "x10 y" . y . " w560 h40 cB00020",
                   "This picture is too large to keep. Shrink it, or retake a smaller part of the screen.")
        y += 44
    } else if (large) {
        t := g.Add("Text", "x10 y" . y . " w560 h40 cB00020",
                   "This picture is large. In a text message it may arrive blurry or fail to send. " .
                   "Gmail, Outlook and Word handle it fine.")
        y += 44
        g.Add("Text", "x10 y" . y . " w560 h40 cGray",
              "Shrink makes it " . imageCfg["ShrinkWidth"] . " pixels wide. Or zoom out in the app first " .
              "(Ctrl and minus) and retake it: small text often stays sharper that way.")
        y += 44
    }
    g.Add("Text", "x10 y" . y . " w560 h40 cGray",
          "Check what's in it: this picture is pasted every time you use the shortcut. " .
          "Leave out names, numbers and messages that aren't meant for everyone.")
    y += 48
    bx := 10
    if (!tooBig) {
        g.Add("Button", "x" . bx . " y" . y . " w120 h30" . (large ? "" : " Default"), "&Save")
            .OnEvent("Click", (*) => (res.v := "save", g.Destroy()))
        bx += 128
    }
    if (large || tooBig) {
        g.Add("Button", "x" . bx . " y" . y . " w120 h30 Default", "S&hrink")
            .OnEvent("Click", (*) => (res.v := "shrink", g.Destroy()))
        bx += 128
    }
    g.Add("Button", "x" . bx . " y" . y . " w120 h30", src = "file" ? "&Other file..." : "&Retake")
        .OnEvent("Click", (*) => (res.v := "retake", g.Destroy()))
    bx += 128
    g.Add("Button", "x" . bx . " y" . y . " w120 h30", "Cancel")
        .OnEvent("Click", (*) => g.Destroy())
    g.OnEvent("Close",  (*) => g.Destroy())
    g.OnEvent("Escape", (*) => g.Destroy())
    hwnd := g.Hwnd
    g.Show("w580 h" . (y + 44))
    WinWaitClose("ahk_id " . hwnd)
    return res.v
}

; v2.2.2: the preview for an animated GIF. Shows its first frame (the
; window can't play it) and asks: keep it animated, or use a still picture.
PreviewGif(pBmp, framePath, sc, gifPath) {
    global imageCfg
    BitmapSize(pBmp, &w, &h)
    bytes := FileGetSize(gifPath)
    frames := GifFrameCount(gifPath)
    tooBig := bytes > imageCfg["MaxFileMB"] * 1024 * 1024
    large  := bytes > imageCfg["GifTargetKB"] * 1024
    f  := Min(560 / w, 380 / h, 1)
    pw := Max(1, Round(w * f))
    ph := Max(1, Round(h * f))
    res := {v: "cancel"}
    g := Gui("+AlwaysOnTop", "Animated GIF for '" . sc . "'")
    g.SetFont("s10", "Segoe UI")
    g.BackColor := "FFFFFF"
    g.Add("Picture", "x" . (10 + (560 - pw) // 2) . " y10 w" . pw . " h" . ph . " Border", framePath)
    kb := Round(bytes / 1024)
    y := ph + 20
    g.Add("Text", "x10 y" . y . " w560", "Animated GIF: " . frames . " frames, " . w . " x " . h .
          " pixels, " . (kb >= 1024 ? Round(kb / 1024, 1) . " MB" : kb . " KB") .
          ". This window shows the first frame; the shortcut sends it moving.")
    y += 44
    if (tooBig) {
        g.Add("Text", "x10 y" . y . " w560 h40 cB00020",
              "This GIF is larger than " . imageCfg["MaxFileMB"] . " MB, too large to keep as it is. " .
              "Shrink it, use a still picture, or choose a smaller GIF.")
        y += 44
    } else if (large) {
        g.Add("Text", "x10 y" . y . " w560 h40 cB00020",
              "Too big for most text messages (Google Voice and texts often refuse GIFs over about " .
              imageCfg["GifTargetKB"] . " KB). Email and chat apps are fine. Shrink makes it smaller and keeps it moving.")
        y += 44
    }
    g.Add("Text", "x10 y" . y . " w560 h60 cGray",
          "Pasted as a file, like copying it in File Explorer: it moves in Gmail, Google Voice, " .
          "Slack, Teams and Discord, and Outlook attaches it. Word and plain text boxes " .
          "can't show it moving; use a still picture there.")
    y += 64
    bx := 10
    if (large || tooBig) {
        g.Add("Button", "x" . bx . " y" . y . " w118 h30 Default", "S&hrink")
            .OnEvent("Click", (*) => (res.v := "gifshrink", g.Destroy()))
        bx += 124
    }
    if (!tooBig) {
        g.Add("Button", "x" . bx . " y" . y . " w118 h30" . (large ? "" : " Default"), large ? "&Save as it is" : "&Save (moving)")
            .OnEvent("Click", (*) => (res.v := "save", g.Destroy()))
        bx += 124
    }
    g.Add("Button", "x" . bx . " y" . y . " w118 h30", "S&till picture")
        .OnEvent("Click", (*) => (res.v := "still", g.Destroy()))
    bx += 124
    g.Add("Button", "x" . bx . " y" . y . " w100 h30", "&Other file...")
        .OnEvent("Click", (*) => (res.v := "retake", g.Destroy()))
    bx += 106
    g.Add("Button", "x" . bx . " y" . y . " w80 h30", "Cancel")
        .OnEvent("Click", (*) => g.Destroy())
    g.OnEvent("Close",  (*) => g.Destroy())
    g.OnEvent("Escape", (*) => g.Destroy())
    hwnd := g.Hwnd
    g.Show("w580 h" . (y + 44))
    WinWaitClose("ahk_id " . hwnd)
    return res.v
}

; Tray > Add a Shortcut > Picture: name, picture, then the normal text
; window with the picture already in it (add words before or after it)
AddPictureShortcut() {
    shortcut := PromptShortcut(
        "Enter a shortcut name for the picture:`n`nExample: 'logo' or 'flyer'",
        "Add Picture Shortcut", &instant)
    if (shortcut = "")
        return
    if (!CheckGlobalConflict(shortcut))
        return
    name := PickPicture(shortcut)
    if (name = "")
        return
    AddNewExpansion(shortcut, instant, "{image:" . name . "}", [name])
}

; Deletes pictures made in a window that was closed without using them
DeleteUnusedPictures(names) {
    global imagesDir
    for , n in names {
        if (IsSafeImageName(n) && !ImageInUse(n))
            try FileDelete(imagesDir . "\" . n)
    }
}

; "Add Picture..." in the text windows: picks a picture and puts its
; {image:} at the caret. created = the list of pictures made in this window.
InsertPicture(gWin, editCtrl, sc, created) {
    gWin.Opt("+OwnDialogs")
    name := PickPicture(sc != "" ? sc : "picture", "", gWin)
    if (name = "")
        return
    created.Push(name)
    InsertIntoEdit(editCtrl, "{image:" . name . "}")
}

; "Replace Picture" in the Edit window: a new picture in place of the
; first one in the text, under the same file name (every shortcut that
; uses it gets the new picture). Saved at once.
ReplacePictureIn(gWin, editCtrl, sc, created := "") {
    gWin.Opt("+OwnDialogs")
    names := ImageNamesIn(editCtrl.Value)
    if (names.Length = 0) {
        MsgBox("This shortcut has no picture. Use Add Picture instead.", "Replace Picture", "Iconi")
        return
    }
    old := names[1]
    if (!IsSafeImageName(old)) {
        MsgBox("'" . old . "' isn't a picture name this script uses, so it can't be replaced.",
               "Replace Picture", "Icon!")
        return
    }
    new := PickPicture(sc, old, gWin)
    if (new = "")
        return
    if (new = old) {
        TrayTip("Picture Replaced", "'" . old . "' now has the new picture.", "Iconi")
        return
    }
    ; v2.2.2: a still picture became a GIF (or the other way round): the
    ; name's ending changed, so point this shortcut's text at the new file
    editCtrl.Value := StrReplace(editCtrl.Value, "{image:" . old . "}", "{image:" . new . "}")
    if (IsObject(created))
        created.Push(new)
    MsgBox("The new picture is saved as '" . new . "'. Click Save to keep the change.",
           "Replace Picture", "Iconi")
}

; Text from the clipboard or a {prompt:} answer is plain text: hide its
; braces so it can never be read as {key:...} or another instruction
ShieldBraces(t) => StrReplace(t, "{", Chr(0xE000))
UnshieldBraces(t) => StrReplace(t, Chr(0xE000), "{")

; Placeholder registry
global placeholderRegistry := Map(
    "clip",   (fmt) => ShieldBraces(SanitizedClip(fmt)),
    "date",   (fmt) => fmt = "locale" ? FormatTime(, "ShortDate")
                     : RegExMatch(fmt, "^\+(\d+):(.+)$", &m) ? FormatTime(DateAdd(A_Now, Integer(m[1]), "Days"), m[2])
                     : RegExMatch(fmt, "^\+(\d+)$", &m)       ? FormatTime(DateAdd(A_Now, Integer(m[1]), "Days"), "MMMM d, yyyy")
                     : fmt != ""      ? SafeFormatTime(fmt)
                     :                  FormatTime(, "yyyy-MM-dd"),
    "time",   (fmt) => fmt != "" ? SafeFormatTime(fmt) : FormatTime(, "HH:mm"),
    "day",    (fmt) => FormatTime(, "dddd"),
    "month",  (fmt) => FormatTime(, "MMMM"),
    "year",   (fmt) => FormatTime(, "yyyy"),
    "user",   (fmt) => A_UserName,
    "comp",   (fmt) => A_ComputerName,
    "cursor", (fmt) => "",
    "prompt", (fmt) => ShieldBraces(PromptDuringExpansion(fmt))
)

; ── Clipboard sanitization ────────────────────────────────────────────────
; The {clip} placeholder reads from whatever happens to be on the clipboard.
; Hostile content (e.g. an attacker who got a user to copy a string from a
; malicious page) could embed shell commands or scripting URIs that, if
; pasted into the wrong target, would execute.
;
; This wrapper applies the formatter (trim/lower/upper/length) as before,
; then checks the result for known-dangerous patterns. If something looks
; risky, the user is prompted before the expansion fires. The check is
; deliberately a *warning*, not a hard block - many legitimate clipboard
; contents look unusual (URLs, file paths, code snippets), and we don't
; want false positives to silently mangle the user's text.
SanitizedClip(fmt) {
    raw := A_Clipboard
    ; Apply formatter first
    if (fmt = "trim")
        out := Trim(raw)
    else if (fmt = "lower")
        out := StrLower(raw)
    else if (fmt = "upper")
        out := StrUpper(raw)
    else if (fmt != "" && RegExMatch(fmt, "^\d+$"))
        out := SubStr(raw, 1, Integer(fmt))
    else
        out := raw

    ; Scan for command-injection patterns. Case-insensitive substring match.
    ; These are the prefixes a script would use to execute something - the
    ; user almost never wants these pasted from {clip}.
    dangerous := ["cmd.exe", "powershell", "rundll32", "mshta",
                  "javascript:", "vbscript:", "data:text/html",
                  "ms-msdt:", "file://", "about:", "wscript", "cscript"]
    hit := ""
    low := StrLower(out)
    for , pat in dangerous {
        if (InStr(low, pat)) {
            hit := pat
            break
        }
    }
    if (hit = "")
        return out

    ; Suspicious content found - ask the user before proceeding
    ; Show the text around the match, not just the start: in a long
    ; clipboard the risky part may be far from the first line
    idx     := InStr(low, hit)
    from    := Max(1, idx - 30)
    preview := (from > 1 ? "..." : "") . SubStr(out, from, 80)
    if (from + 80 <= StrLen(out))
        preview .= "..."
    msg := "Your clipboard contains a pattern that looks like a command:`n`n"
    msg .= "  Detected: " . hit . "`n"
    msg .= "  Preview:  " . preview . "`n`n"
    msg .= "Paste this clipboard content anyway?"
    result := MsgBox(msg, "Clipboard Safety Check", "YesNo Icon!")
    if (result = "Yes")
        return out
    return ""
}

SafeFormatTime(fmt) {
    try {
        return FormatTime(, fmt)
    } catch {
        return "{" . fmt . "}"
    }
}

PromptDuringExpansion(fmt) {
    if (fmt = "")
        return ""
    parts    := StrSplit(fmt, "|", , 2)
    question := Trim(parts[1])
    default  := parts.Length > 1 ? Trim(parts[2]) : ""
    IB := InputBox(question, "Input Required", "w360 h130", default)
    if (IB.Result = "Cancel")
        return ""
    return IB.Value
}

ResolvePlaceholders(text, depth := 0) {
    global placeholderRegistry
    ; Recursion guard: a {clip} containing {date} containing {clip}… would
    ; otherwise loop. Ten is well past anything legitimate; nested resolves
    ; in normal use bottom out within 1–2.
    if (depth > 10) {
        TrayTip("Expansion Limit",
                "Placeholder expansion exceeded 10 levels - stopping.", "Iconi")
        return "[RECURSION LIMIT]"
    }
    result := text
    for name, handler in placeholderRegistry {
        pattern := "\{" . name . ":([^}]+)\}"
        startPos := 1
        loop {
            foundPos := RegExMatch(result, pattern, &m, startPos)
            if (!foundPos)
                break
            ; v2.2.2: every placeholder's output is plain text. Its braces are
            ; shielded, so a date format like {date:{} can't build a
            ; {key:...} step that the import review never saw.
            replacement := ShieldBraces(handler.Call(m[1]))
            result := SubStr(result, 1, foundPos - 1) . replacement . SubStr(result, foundPos + StrLen(m[0]))
            startPos := foundPos + StrLen(replacement)
        }
        ; Bare {name} form (no formatter)
        if (InStr(result, "{" . name . "}")) {
            replacement := ShieldBraces(handler.Call(""))
            result := StrReplace(result, "{" . name . "}", replacement)
        }
    }
    return result
}

LoadTextExpansions() {
    global textExpansionPath, loadedExpansions, registeredExpansions, instantExpansions, lastSeenText
    UnregisterTriggerVariants()       ; v2.3.0: first - see LoadLaunchers
    ; Disable previously registered hotstrings using stored options
    for sc, opts in registeredExpansions {
        try Hotstring(opts . sc, , "Off")
    }
    registeredExpansions := Map()
    instantExpansions    := Map()
    loadedExpansions.Clear()
    if (!FileExist(textExpansionPath))
        return
    try {
        content := FileRead(textExpansionPath, "UTF-8")
        lastSeenText[textExpansionPath] := content
        for line in StrSplit(content, "`n", "`r") {
            ; Only leading space is trimmed: trailing spaces belong to the
            ; expansion (the editor keeps them on purpose)
            line := LTrim(line, " `t")
            if (Trim(line) = "" || SubStr(line, 1, 2) = ";;" || SubStr(line, 1, 2) = "; ")
                continue
            if (InStr(line, " ")) {
                parts := StrSplit(line, " ", , 2)
                if (parts.Length >= 2) {
                    shortcut  := Trim(parts[1])
                    expansion := DecodeNewlines(parts[2])
                    ; SpeedKee compatibility: $$ suffix = instant fire
                    instantForced := StripInstantSuffix(&shortcut)
                    ; A name listed twice (e.g. "abc" and "abc$$"): the first
                    ; one counts and later ones are ignored, so a second copy
                    ; can't quietly take over
                    if (shortcut != "" && Trim(expansion) != "" && IsValidShortcut(shortcut, false)
                        && !loadedExpansions.Has(shortcut)) {
                        try {
                            opts := TriggerOptions(shortcut, instantForced)
                            Hotstring(opts . shortcut, MakeExpansionCallback(expansion, shortcut), "On")
                            loadedExpansions[shortcut] := expansion
                            registeredExpansions[shortcut] := opts  ; store opts for clean unload
                            if (instantForced)
                                instantExpansions[shortcut] := true
                        } catch Error as e {
                            ; Skip invalid hotstring
                        }
                    }
                }
            }
        }
    } catch Error as err {
        MsgBox("Error loading expansions: " . err.Message, "Load Error", "Icon!")
    }
    RegisterTriggerVariants()
    UpdateTrayTooltip()
}

;------------------------------------------------
; FILE INITIALIZATION
;------------------------------------------------
;------------------------------------------------
; AUTO-MIGRATION
; Fixes old file formats on startup. Both go through ReplaceFileSafely
; (lock, dated backup, temp file + atomic swap), so an interrupted or
; failed migration leaves the original file untouched. A quick unlocked
; look first means nothing is locked or backed up when there's nothing
; to fix - the usual case.
;------------------------------------------------
; Legacy {date+N:format} -> {date:+N:format}
MigrateDateSyntax() {
    global textExpansionPath
    if (!FileExist(textExpansionPath))
        return
    try {
        if (!InStr(FileRead(textExpansionPath, "UTF-8"), "{date+"))
            return
    } catch {
        return       ; can't read it right now - LoadTextExpansions reports that
    }
    err := ReplaceFileSafely(textExpansionPath, FixDateSyntax, 2)
    if (err != "")
        MigrationFailed(textExpansionPath)
}

FixDateSyntax(content) {
    return RegExReplace(content, "\{date\+(\d+):([^}]+)\}", "{date:+$1:$2}")
}

; Old pipe-separated format (shortcut|expansion) -> space-separated
MigratePipeSeparators() {
    global textExpansionPath, launcherPath
    for , filePath in [textExpansionPath, launcherPath] {
        if (!FileExist(filePath))
            continue
        try {
            content := FileRead(filePath, "UTF-8")
        } catch {
            continue
        }
        if (FixPipeSeparators(content) == content)
            continue
        err := ReplaceFileSafely(filePath, FixPipeSeparators, 2)
        if (err != "")
            MigrationFailed(filePath)
    }
}

; Returns content unchanged unless some line really is in the old format
FixPipeSeparators(content) {
    if (!InStr(content, "|"))
        return content
    lines   := StrSplit(content, "`n", "`r")
    changed := false
    for i, line in lines {
        trimmed := Trim(line)
        if (trimmed = "" || SubStr(trimmed, 1, 1) = ";")
            continue
        ; Old format: the first | comes before any space (shortcut|text).
        ; A shortcut name can never contain | or a space, so this can't be
        ; a new-format line - whose | would be inside the text, after the
        ; first space. (v2.1.9: before, any line with a space was skipped,
        ; so "addr|123 Main St" was never moved and then failed to load.)
        ; Only leading space is trimmed: trailing spaces belong to the text.
        pipePos  := InStr(trimmed, "|")
        spacePos := InStr(trimmed, " ")
        if (pipePos > 1 && (!spacePos || pipePos < spacePos)) {
            lines[i] := StrReplace(LTrim(line, " `t"), "|", " ", , , 1)
            changed  := true
        }
    }
    if (!changed)
        return content
    out := ""
    for i, line in lines
        out .= line . (i < lines.Length ? "`n" : "")
    return out
}

MigrationFailed(filePath) {
    SplitPath(filePath, &name)
    TrayTip("File Update Skipped",
            "Couldn't update the format of " . name . " (it may be in use)." .
            "`nThe file was not changed. This is tried again at the next start.", "Icon!")
}

InitializeFiles() {
    global launcherPath, textExpansionPath
    try {
        if (!FileExist(launcherPath))
            FileAppend("; Launcher file - Format: shortcut target`n; Created: " .
                       FormatTime(, "yyyy-MM-dd HH:mm:ss") . "`n", launcherPath)
        if (!FileExist(textExpansionPath))
            FileAppend("; Text Expansion file - Format: shortcut expansion`n; Created: " .
                       FormatTime(, "yyyy-MM-dd HH:mm:ss") . "`n", textExpansionPath)
        SeedDefaultExpansions()
    } catch Error as err {
        MsgBox("Could not initialize files: " . err.Message, "Init Error", "Icon!")
    }
}

;------------------------------------------------
; SEED BUILT-IN SHORTCUTS
; Writes defaults on first run if not already present.
; The = family: function keys, relative dates, utilities
;------------------------------------------------
SeedDefaultExpansions() {
    global textExpansionPath, launcherPath, config
    wc := config["Triggers"]["WinCmd"]       ; default ";"

    defaults := [
        ; ── Date shortcuts ──────────────────────────────
        ["-=",   "{date:MMMM d, yyyy}"],           ; full date
        ["=-",   "{date:MM/dd/yy}"],                ; short date

        ; ── Relative date shortcuts (= family) ──────────
        ["1-=",  "{date:+7:MMMM d, yyyy}"],          ; 1 week from today
        ["2-=",  "{date:+14:MMMM d, yyyy}"],         ; 2 weeks from today
        ["3-=",  "{date:+21:MMMM d, yyyy}"],         ; 3 weeks from today
        ["4-=",  "{date:+28:MMMM d, yyyy}"],         ; 4 weeks from today
        ["1m=",  "{date:+30:MMMM d, yyyy}"],         ; ~1 month from today
        ["2m=",  "{date:+60:MMMM d, yyyy}"],         ; ~2 months from today
        ["3m=",  "{date:+90:MMMM d, yyyy}"],         ; ~3 months from today
        ["6m=",  "{date:+180:MMMM d, yyyy}"],        ; ~6 months from today
        ["1y=",  "{date:+365:MMMM d, yyyy}"],        ; 1 year from today

        ; ── Function key / utility shortcuts (= family) ─
        ["r=",   "{key:F5}"],                       ; Refresh
        ["f=",   "{key:F11}"],                      ; Fullscreen toggle
        ["d=",   "{key:F12}"],                      ; Dev tools
        ["n=",   "{key:F2}"],                       ; Rename (Explorer)
        ["t=",   "{key:^t}"],                       ; New tab
        ["w=",   "{key:^w}"],                       ; Close tab
        ["z=",   "{key:^z}"],                       ; Undo
        ["p=",   "{key:^p}"],                       ; Print
        ["a=",   "{key:^a}"],                       ; Select all
        ["s=",   "{key:^s}"],                       ; Save

        ; ── ; family - Windows commands ─────────────────
        ; Note: Ctrl+Alt+Del is not included - Windows blocks scripts from
        ; sending the Secure Attention Sequence.
        ;
        ; Design rule:
        ;   lowercase = what you use most (copy, paste, save, line start/end...)
        ;   CAPITAL    = the less frequent or riskier twin (Save As, Lock PC)
        ;   8 = emoji picker (Shift+8 is *, matching SpeedKee's long-press *)
        ;
        ; This mirrors the original WinKeys design - your hands learn it once
        ; and the same shortcuts work everywhere MultiShortcuts runs.
        ;
        ; Clipboard & editing
        [wc . "c",  "{key:^c}"],                    ; Copy
        [wc . "x",  "{key:^x}"],                    ; Cut
        [wc . "v",  "{key:^v}"],                    ; Paste
        [wc . "p",  "{key:^p}"],                    ; Print
        [wc . "z",  "{key:^z}"],                    ; Undo
        [wc . "y",  "{key:^y}"],                    ; Redo
        [wc . "a",  "{key:^a}"],                    ; Select All
        [wc . "A",  "{key:^a}{key:^c}"],            ; Select All and Copy - one step, so the
                                                    ; selection is copied before anything is typed
        [wc . "f",  "{key:^f}"],                    ; Find
        [wc . "h",  "{key:^h}"],                    ; Find & Replace

        ; File ops
        [wc . "s",  "{key:^s}"],                    ; Save
        [wc . "S",  "{key:^+s}"],                   ; Save As
        [wc . "n",  "{key:^n}"],                    ; New
        [wc . "o",  "{key:^o}"],                    ; Open
        [wc . "w",  "{key:^w}"],                    ; Close tab / window

        ; Document navigation
        [wc . "t",  "{key:^{Home}}"],               ; Top of page (Ctrl+Home)
        [wc . "b",  "{key:^{End}}"],                ; Bottom of page (Ctrl+End)
        [wc . "u",  "{key:{PgUp}}"],                ; Page Up
        [wc . "d",  "{key:{PgDn}}"],                ; Page Down
        [wc . "l",  "{key:{Home}}"],                ; Line start
        [wc . "e",  "{key:{End}}"],                 ; Line end

        ; Window snap (arrows point the way)
        [wc . "<",  "{key:#{Left}}"],               ; Snap window left (Win+Left)
        [wc . ">",  "{key:#{Right}}"],              ; Snap window right (Win+Right)

        ; Utility
        [wc . "r",  "{key:F5}"],                    ; Refresh
        [wc . "8",  "{key:#.}"],                    ; Emoji picker (Win+.)
        [wc . "k",  "{key:^+{Escape}}"],            ; Task Manager (k for "kill")
        [wc . "m",  "{key:#{Down}}"],               ; Minimize window
        [wc . "g",  "{key:^g}"],                    ; Go to line

        ; ── ; family CAPITALS - second meanings for select letters ──
        [wc . "L",  "{key:#l}"],                    ; Lock PC (capital = harder to hit by accident)
        [wc . "E",  "{key:{End}}"],                 ; Line end (same as ;e)
    ]
    ; Check BOTH files: a trigger already used by a launcher (for example
    ; an older version's ;c Calculator) must not get a second, clashing
    ; built-in - two hotstrings with one trigger fight over it.
    existing := (FileExist(textExpansionPath) ? FileRead(textExpansionPath, "UTF-8") : "")
              . "`n" . (FileExist(launcherPath) ? FileRead(launcherPath, "UTF-8") : "")
    ; Collected first and saved in one go (one safe file replace)
    missing := ""
    for entry in defaults {
        sc  := entry[1]
        exp := entry[2]
        if (!RegExMatch(existing, "(?m)^\Q" . sc . "\E "))
            missing .= sc . " " . exp . "`n"
    }
    if (missing != "")
        LockedFileAppend(textExpansionPath, missing)

    ; Seed the ` family - these are app launchers, not text expansions,
    ; so they live in launchers.ahk
    SeedDefaultLaunchers()
}

SeedDefaultLaunchers() {
    global launcherPath, textExpansionPath, config
    al := config["Triggers"]["AppLaunch"]    ; default "`"

    defaults := [
        ; ── ` family - lowercase = web/AI, uppercase = system tools ──────────
        [al . "c",  "https://claude.ai"],           ; Claude AI
        [al . "o",  "https://chatgpt.com"],         ; ChatGPT
        [al . "p",  "https://perplexity.ai"],       ; Perplexity AI
        [al . "g",  "https://gemini.google.com"],   ; Google Gemini
        [al . "w",  "https://en.wikipedia.org/wiki/Special:Search"], ; Wikipedia
        [al . "1",  "https://voice.google.com"],    ; Google Voice
        [al . "2",  "https://mail.google.com"],     ; Gmail
        [al . "3",  "https://calendar.google.com"], ; Google Calendar
        [al . "C",  "calc.exe"],                    ; Calculator  (capital = system)
        [al . "S",  "ms-screenclip:"],              ; Snipping Tool (capital = system)
    ]
    ; Check both files, as in SeedDefaultExpansions
    existing := (FileExist(launcherPath) ? FileRead(launcherPath, "UTF-8") : "")
              . "`n" . (FileExist(textExpansionPath) ? FileRead(textExpansionPath, "UTF-8") : "")
    ; Collected first and saved in one go (one safe file replace)
    missing := ""
    for entry in defaults {
        sc  := entry[1]
        exp := entry[2]
        if (!RegExMatch(existing, "(?m)^\Q" . sc . "\E "))
            missing .= sc . " " . exp . "`n"
    }
    if (missing != "")
        LockedFileAppend(launcherPath, missing)
}

;------------------------------------------------
; INSERT TEXT AT CURSOR IN EDIT CONTROL
;------------------------------------------------
InsertIntoEdit(ctrl, text) {
    sel      := SendMessage(0xB0, 0, 0, ctrl)
    selStart := sel & 0xFFFF
    selEnd   := (sel >> 16) & 0xFFFF
    current  := ctrl.Value
    ctrl.Value := SubStr(current, 1, selStart) . text . SubStr(current, selEnd + 1)
    newPos := selStart + StrLen(text)
    SendMessage(0xB1, newPos, newPos, ctrl)
    ctrl.Focus()
}

;------------------------------------------------
; VALIDATION AND SECURITY
;------------------------------------------------
;------------------------------------------------
; HOTSTRING OPTIONS HELPER
;------------------------------------------------
; Options for a shortcut WITHOUT the $$ marker.
; Instant fire (:*OC:) happens by itself only for the built-in families:
;   - the ; and ` families (starts with the current trigger character)
;   - the = family (starts or ends with =)
; Everything else waits for a space or Enter. To make your own shortcut
; instant, give it $$ (the "Fire instantly" box) - the same rule as
; SpeedKee on the phone. ($$ shortcuts use InstantOptions.)
; Every option is spelled out (* or *0, ? or ?0): when a shortcut is
; registered again after an edit, AutoHotkey keeps any option the new
; string leaves out - so unticking "Fire instantly" would not take effect.
; O = AHK's end character is suppressed (DoExpand adds the space).
; C = case-sensitive.
;------------------------------------------------
GetHotstringOptions(shortcut) {
    global config
    for , trig in [config["Triggers"]["WinCmd"], config["Triggers"]["AppLaunch"]] {
        if (trig != "" && StrLen(shortcut) > StrLen(trig)
            && SubStr(shortcut, 1, StrLen(trig)) == trig)
            return ":*?0OC:"
    }
    if (SubStr(shortcut, 1, 1) = "=" || SubStr(shortcut, -1) = "=")
        return ":*?0OC:"
    return ":*0?0OC:"
}

; True for the built-in families, which are instant without $$
IsAutoInstant(shortcut) => (GetHotstringOptions(shortcut) = ":*?0OC:")

; The automatic rule before 2026-11-01 - kept only so the one-time
; update knows which of your shortcuts used to fire instantly
LegacyAutoInstant(shortcut) {
    if (IsAutoInstant(shortcut))
        return true
    if (RegExMatch(shortcut, "[A-Z]$"))
        return true
    body := RegExReplace(shortcut, "^[^a-zA-Z0-9]+")   ; leading punctuation didn't count
    return (body != "" && RegExMatch(body, "[^a-zA-Z]"))
}

; One-time update for the $$ rule. Before, your own shortcuts with a
; digit, an inner symbol or a capital at the end (1m, a.b, xN) fired
; instantly by themselves. Now only $$ does that - so those shortcuts get
; $$ once, here, and keep working exactly as before. Done when prefs.ini
; says so; a new install has nothing to update.
MigrateToInstantMarker() {
    global prefsPath, loadedExpansions, loadedLaunchers
    global instantExpansions, instantLaunchers, textExpansionPath, launcherPath
    if (!FileExist(prefsPath))
        return                          ; new install: nothing old to keep
    done := "0"
    try done := IniRead(prefsPath, "Mode", "InstantMarker", "0")
    if (done = "1")
        return
    ok      := true
    moved   := 0
    changed := false
    for , job in [[loadedExpansions, instantExpansions, textExpansionPath,
                   "; Text Expansion file - Format: shortcut expansion"],
                  [loadedLaunchers, instantLaunchers, launcherPath,
                   "; Launcher file - Format: shortcut target"]] {
        add := []
        for sc in job[1]
            if (!job[2].Has(sc) && !IsAutoInstant(sc) && LegacyAutoInstant(sc))
                add.Push(sc)
        if (!add.Length)
            continue
        for , sc in add
            job[2][sc] := true
        changed := true
        if (RewriteFile(job[3], job[1], job[4]))
            moved += add.Length
        else
            ok := false                 ; tried again at the next start
    }
    if (changed) {                      ; memory = the files on disk, success or not
        LoadTextExpansions()
        LoadLaunchers()
    }
    if (moved) {
        ; A message box a few seconds after start-up: a tray notice would be
        ; replaced at once by the start-up notice and never seen
        msg := moved . " of your shortcuts fired instantly under the old rule, so they now "
        msg .= "end in $$ and keep working exactly as before.`n`n"
        msg .= "Tray menu > Settings > Shortcut Triggers says which other shortcuts fire without a space.`n`n"
        msg .= "The built-in `; `` and = shortcuts are instant as always."
        SetTimer(() => MsgBox(msg, "Instant Shortcuts Updated", "Iconi"), -4000)
    }
    if (ok)
        try IniWrite("1", prefsPath, "Mode", "InstantMarker")
}

; Options for a shortcut saved with the $$ instant-fire suffix.
; A shortcut made only of symbols (!!, ??, ?!) also gets ? = "fire even
; right after other text", so "great!!" or a symbol typed by
; SpaceSymbols.ahk straight after a word still expands. Shortcuts with a
; letter or digit (sig$$, addr$$) keep the word-start rule, so they never
; fire from the middle of another word ("design", "maddr").
InstantOptions(shortcut) {
    return RegExMatch(shortcut, "[a-zA-Z0-9]") ? ":*?0OC:" : ":*?OC:"
}

;------------------------------------------------
; SHORTCUT TRIGGERS  (v2.1.5 - the same as SpeedKee's Triggers settings)
;------------------------------------------------
; Which rule makes a shortcut fire, in this order:
;   1. ends in $$ / "Fire instantly"     -> instant   (Auto Trigger)
;   2. built-in ; ` = families           -> instant   (always)
;   3. ends in a digit: sig2, 1m         -> instant   (Number Trigger)
;   4. a digit or symbol after the first
;      character, or ends in a capital:
;      a.b, x-ray, xN                    -> instant   (Almost Auto Trigger)
;   5. anything else: addr, sig          -> waits for a space or Enter
; Every rule except 2 can be turned off in the tray menu. Leading
; punctuation alone (!note, .sig) doesn't count for rule 4 - the
; 2026-10-31 audit took it out on purpose, so those still wait.
; Instant shortcuts keep the word-start rule (?0): they never fire from the
; middle of another word ("design" can't fire "sig2").
TriggerOptions(shortcut, instantForced := false) {
    global autoTrig
    if (instantForced && autoTrig["Dollar"])
        return InstantOptions(shortcut)
    opts := GetHotstringOptions(shortcut)
    if (opts = ":*?0OC:")
        return opts                                    ; built-in family
    if (autoTrig["Number"] && RegExMatch(shortcut, "\d$"))
        return ":*?0OC:"
    if (autoTrig["AlmostAuto"] && AlmostAutoMatch(shortcut))
        return ":*?0OC:"
    return opts
}

AlmostAutoMatch(shortcut) {
    if (RegExMatch(shortcut, "[A-Z]$"))
        return true
    body := RegExReplace(shortcut, "^[^a-zA-Z0-9]+")   ; leading punctuation doesn't count
    return (body != "" && RegExMatch(body, "[^a-zA-Z]"))
}

; The extra ways to type a shortcut, registered after both files load:
;   Double Tap    addr -> addrr also fires (instantly) - only for shortcuts
;                 that would otherwise wait for a space
;   Auto Capitalization (text only)
;                 addr -> Addr also fires, and the text starts with a
;                 capital. Only when the name starts with a-z.
; A form that is already somebody's shortcut is never taken over, and the
; first shortcut to claim a form keeps it.
RegisterTriggerVariants() {
    global registeredVariants, loadedExpansions, loadedLaunchers
    global registeredExpansions, registeredLaunchers, autoTrig
    UnregisterTriggerVariants()
    if (!autoTrig["DoubleTap"] && !autoTrig["AutoCap"])
        return
    taken := Map()
    for sc in loadedExpansions
        taken[sc] := true
    for sc in loadedLaunchers
        taken[sc] := true
    for , job in [[loadedExpansions, registeredExpansions, true],
                  [loadedLaunchers, registeredLaunchers, false]] {
        for sc, val in job[1] {
            if (!job[2].Has(sc) || IsAutoInstant(sc))
                continue                            ; didn't register / built-in family
            baseOpts := job[2][sc]
            waits    := (SubStr(baseOpts, 1, 3) = ":*0")
            forms    := [[sc, false]]
            if (job[3] && autoTrig["AutoCap"] && RegExMatch(sc, "^[a-z]")) {
                capSc := StrUpper(SubStr(sc, 1, 1)) . SubStr(sc, 2)
                if (AddTriggerVariant(capSc, baseOpts, job[3], val, sc, true, taken))
                    forms.Push([capSc, true])
            }
            if (!waits || !autoTrig["DoubleTap"])
                continue
            for , f in forms {
                dt := f[1] . SubStr(f[1], -1)
                AddTriggerVariant(dt, ":*?0OC:", job[3], val, sc, f[2], taken)
            }
        }
    }
}

; Switches off every Double Tap / capital variant. Never turns off a
; shortcut of the same name that is registered now (that would leave it
; dead until a reload).
UnregisterTriggerVariants() {
    global registeredVariants, registeredLaunchers, registeredExpansions
    for str, opts in registeredVariants {
        if ((registeredLaunchers.Has(str) && registeredLaunchers[str] = opts)
            || (registeredExpansions.Has(str) && registeredExpansions[str] = opts))
            continue
        try Hotstring(opts . str, , "Off")
    }
    registeredVariants := Map()
}

AddTriggerVariant(str, opts, isText, val, sc, cap, taken) {
    global registeredVariants
    if (taken.Has(str) || !IsValidShortcut(str, false))
        return false
    cb := isText ? MakeExpansionCallback(val, sc, str, cap) : MakeLaunchCallback(val, sc)
    try {
        Hotstring(opts . str, cb, "On")
    } catch {
        return false
    }
    registeredVariants[str] := opts
    taken[str] := true
    return true
}

LoadAutoTriggerPrefs() {
    global prefsPath, autoTrig, autoTrigNews
    if (!FileExist(prefsPath)) {
        ApplyAutoSpacingClicks()
        return                                      ; new install: all on
    }
    for key in autoTrig.Clone()
        try autoTrig[key] := (IniRead(prefsPath, "AutoTriggers", key, "1") = "1")
    ; An upgrade from before 2.1.5: say once what changed
    seen := "0"
    try seen := IniRead(prefsPath, "Mode", "AutoTriggersNews", "0")
    if (seen != "1") {
        autoTrigNews := true
        try IniWrite("1", prefsPath, "Mode", "AutoTriggersNews")
    }
    ApplyAutoSpacingClicks()
}

AutoTriggerMenuItems() {
    return [["DoubleTap",   "Double Tap - type the last letter twice (addrr)"],
            ["Number",      "Number - a name ending in a digit fires at once (sig2)"],
            ["AlmostAuto",  "Almost Auto - a symbol/digit inside, or a capital at the end (xN)"],
            ["Dollar",      "Auto - a name ending in $$ fires at once"],
            ["",            ""],
            ["AutoCap",     "Auto Capitalization - Addr gives a capital first letter"],
            ["AutoSpacing", "Auto Spacing - fix the space before . , ! ? after an expansion"]]
}

BuildAutoTriggerMenu() {
    global autoTrig
    m := Menu()
    for , it in AutoTriggerMenuItems() {
        if (it[1] = "") {
            m.Add()
            continue
        }
        m.Add(it[2], ToggleAutoTrigger.Bind(it[1], it[2]))
        if (autoTrig[it[1]])
            m.Check(it[2])
    }
    m.Add()
    m.Add("About Shortcut Triggers...", (*) => MsgBox(AutoTriggerHelpText(),
                                         "Shortcut Triggers", "Iconi"))
    return m
}

ToggleAutoTrigger(key, label, itemName, itemPos, m) {
    global autoTrig, prefsPath, autoSpaceHook
    autoTrig[key] := !autoTrig[key]
    try IniWrite(autoTrig[key] ? "1" : "0", prefsPath, "AutoTriggers", key)
    try {                               ; no menu when called from Large Settings
        if (autoTrig[key])
            m.Check(label)
        else
            m.Uncheck(label)
    }
    if (key = "AutoSpacing") {
        ApplyAutoSpacingClicks()
        if (!autoTrig[key] && IsObject(autoSpaceHook))
            try autoSpaceHook.Stop()
    } else {
        LoadLaunchers()                 ; registers everything again
        LoadTextExpansions()            ; under the new rules
    }
    TrayTip(label, autoTrig[key] ? "On" : "Off", "Iconi")
}

AutoTriggerHelpText() {
    msg := "Shortcut Triggers - the same as SpeedKee on the phone.`n`n"
    msg .= "FIRE AT ONCE (no space needed):`n"
    msg .= "  Auto - the name ends in $$ (or `"Fire instantly`" is ticked).`n"
    msg .= "  Number - the name ends in a digit: sig2, 1m.`n"
    msg .= "  Almost Auto - a digit or symbol after the first character (a.b, x-ray),`n"
    msg .= "      or a capital at the end (xN).`n"
    msg .= "  Double Tap - type the last letter twice: addr -> addrr.`n"
    msg .= "      Careful with real words: a shortcut `"ad`" also fires on `"add`"`n"
    msg .= "      and at the start of `"address`".`n"
    msg .= "  Everything else waits for a space or Enter, as before.`n"
    msg .= "  The built-in `; `` and = shortcuts are always instant.`n`n"
    msg .= "EXPANSION:`n"
    msg .= "  Auto Capitalization - type Addr (capital first letter) and the text`n"
    msg .= "      starts with a capital.`n"
    msg .= "  Auto Spacing - type . , ! ? `; or : right after an expansion and the`n"
    msg .= "      extra space goes away: `"123 Main St .`" becomes `"123 Main St. `"`n`n"
    msg .= "Swipe 2-letter is a phone-only trigger. Each of these can be turned off`n"
    msg .= "here: tray menu > Settings > Shortcut Triggers."
    return msg
}

; True once: the first start of v2.4.0 or later (a new install counts as
; seen - its Quick Start lists Alt+X)
TakeAltXNewsFlag() {
    global prefsPath
    try {
        if (IniRead(prefsPath, "Mode", "AltXNews", "0") = "1")
            return false
        IniWrite("1", prefsPath, "Mode", "AltXNews")
        return true
    }
    return false
}

ShowAltXNews() {
    msg := "NEW in " . appVersion . ": Alt+X adds any kind of shortcut.`n`n"
    msg .= "Select something first, then press Alt+X (or Caps Lock + X):`n`n"
    msg .= "   A file or folder in File Explorer  ->  a shortcut that opens it`n"
    msg .= "   A highlighted web address  ->  a shortcut that opens the website`n"
    msg .= "   Other highlighted text  ->  a shortcut that types it`n"
    msg .= "   Nothing selected  ->  pick what to add`n`n"
    msg .= "Alt+T, Alt+A, Alt+W, Alt+D and Alt+C still work as before."
    MsgBox(msg, "What's New in MultiShortcuts Pro " . appVersion, "Iconi")
}

ShowAutoTriggerNews() {
    MsgBox("NEW in " . appVersion . " - Shortcut Triggers, the same as SpeedKee on your phone.`n`n" .
           AutoTriggerHelpText(), "What's New in MultiShortcuts Pro " . appVersion, "Iconi")
}

;------------------------------------------------
; AUTO SPACING
;------------------------------------------------
; Every expansion ends in a space. If the very next key is . , ! ? ; or :
; that space goes away and comes back after the mark:
;   "123 Main St ."  ->  "123 Main St. "
; Stands down when anything else happens first: another character, an
; arrow / Enter / Backspace / Tab / Esc, a mouse click, another window,
; or 5 seconds of nothing - so it never deletes text in the wrong place.
StartAutoSpacing() {
    global autoTrig, autoSpaceHook, autoSpaceState
    autoSpaceState := ""
    if (!autoTrig["AutoSpacing"])
        return
    if (IsObject(autoSpaceHook))
        try autoSpaceHook.Stop()
    ; V = the key still goes through. I = this script's own typing (the
    ; rest of the expansion, the clipboard) is ignored, but Space-bar
    ; symbols (sent at level 1) count, so hold Space + J for ! works too.
    ih := InputHook("V L1 T8 I")
    ih.KeyOpt("{Left}{Right}{Up}{Down}{Home}{End}{PgUp}{PgDn}{Enter}{NumpadEnter}{Tab}{Esc}{Backspace}{Delete}", "E")
    ; The Undo entry is written a moment later (AutoSpacingLinkHistory)
    autoSpaceState := {entry: "", mark: ""}
    ih.OnEnd := AutoSpacingEnd.Bind(WinExist("A"), A_TickCount, autoSpaceState)
    autoSpaceHook := ih
    ih.Start()
}

; Called once the expansion's Undo entry exists: hands it to the waiting
; hook, or applies a mark that was already typed in the meantime
AutoSpacingLinkHistory() {
    global autoSpaceState, expansionHistory, appMode
    if (!IsObject(autoSpaceState))
        return
    st := autoSpaceState
    st.entry := (appMode = "full" && expansionHistory.Length) ? expansionHistory[expansionHistory.Length] : ""
    if (st.mark != "")
        AutoSpacingUndoMark(st.entry, st.mark)
    autoSpaceState := ""                ; linked - the next expansion starts fresh
}

AutoSpacingEnd(winId, started, st, ih) {
    global lastClickTick
    if (ih.EndReason != "Max")
        return
    ch := ih.Input
    if (ch = "" || !InStr(".,!?;:", ch))
        return
    if (WinExist("A") != winId || lastClickTick > started)
        return                          ; another window, or the caret was moved by a click
    if (GetKeyState("Ctrl") || GetKeyState("Alt") || GetKeyState("LWin") || GetKeyState("RWin"))
        return
    Sleep(20)                           ; let the app put the mark in first
    Send("{BS 2}")                      ; the mark and the space before it
    SendText(ch . " ")
    ; Undo removes the mark along with the expansion (v2.1.7)
    if (IsObject(st.entry))
        AutoSpacingUndoMark(st.entry, ch)
    else
        st.mark := ch                   ; the entry isn't written yet
}

AutoSpacingUndoMark(entry, ch) {
    global expansionHistory
    if (!IsObject(entry) || !expansionHistory.Length
        || expansionHistory[expansionHistory.Length] != entry || entry["length"] <= 0)
        return
    entry["length"]   += 1
    entry["original"] .= ch
    SaveExpansionHistory()
}

; A mouse click while Auto Spacing waits may have moved the caret, so the
; click is noted (~ = the click still goes through as normal).
ApplyAutoSpacingClicks() {
    global autoTrig
    state := autoTrig["AutoSpacing"] ? "On" : "Off"
    for , b in ["~*LButton", "~*RButton"]
        try Hotkey(b, NoteClick, state)
}

NoteClick(*) {
    global lastClickTick
    lastClickTick := A_TickCount
}

IsValidShortcut(shortcut, showMessages := true) {
    ; Rules: at least 2 characters, no characters that break hotstring registration.
    ; When called from file-loading paths, pass showMessages := false so a corrupt
    ; data file silently skips bad entries instead of popping a dialog at startup.
    if (StrLen(shortcut) < 2)
        return false

    ; Block characters that break file format or hotstring registration
    blockedChars := ["|", " ", "`t", "`n", "`r"]
    for , ch in blockedChars {
        if (InStr(shortcut, ch)) {
            if (showMessages) {
                if (ch = "|")
                    MsgBox("The character '|' is not allowed in shortcuts`n(it is used as a separator in the data files).",
                           "Invalid Character", "Icon!")
                else
                    MsgBox("Shortcuts cannot contain spaces or whitespace characters.",
                           "Invalid Character", "Icon!")
            }
            return false
        }
    }

    return true
}

;------------------------------------------------
; SOUND FEEDBACK
;------------------------------------------------
PlayFeedback(soundKey) {
    global config
    if (config["Feedback"]["PlaySounds"])
        try SoundPlay(config["Feedback"][soundKey])
}

;------------------------------------------------
; RELOAD AND PAUSE
;------------------------------------------------
ReloadScript() {
    Reload()
}

ToggleMacrosPause() {
    global config
    if (!A_IsSuspended) {
        Suspend(true)
        TraySetIcon("shell32.dll", 131)
        TrayCheck("Pause/Resume (Alt+P)", true)
        TrayTip("PAUSED", "All macros paused - press " .
                HotkeyLabel(config["Hotkeys"]["PauseResume"]) . " to resume", "Iconi")
        PlayFeedback("ErrorSound")
    } else {
        Suspend(false)
        TraySetIcon("*")                  ; v2.2.2: back to the normal icon
        TrayCheck("Pause/Resume (Alt+P)", false)
        TrayTip("ACTIVE", "All macros are active", "Iconi")
        PlayFeedback("ExpandSound")
    }
    UpdateTrayTooltip()
}

;------------------------------------------------
; HOLD KEYS  (optional, off by default - tray menu)
;   Semicolon key:  tap = types it,  hold + another key = Ctrl + that key
;   Backtick key (or Caps Lock remapped to backtick):
;                   tap = types it,  hold + another key = Alt + that key
; Lets the pinky reach Ctrl and Alt without leaving the home row, and
; copies a partial selection (typing ;c can't - the ; replaces it).
; Works on the physical keys, whatever the trigger characters are set to.
; Caps Lock (on by default): tap = backtick, hold + key = Alt,
;   Shift + Caps Lock = the normal Caps Lock on/off.
; Middle mouse button (option): click = backtick, hold + key = Ctrl - the Ctrl
;   for when the right hand is on the mouse and can't reach the semicolon.
; Saved in prefs.ini [HoldKeys] Enabled=0|1, CapsLock=0|1, MiddleButton=0|1,
;   HoldMs=100..1000
;------------------------------------------------
; (the holdKeys* globals are declared in GLOBAL STATE near the top)

LoadHoldKeysPrefs() {
    global prefsPath, holdKeysOn, holdKeysMs, holdKeysNews, capsKeyOn, mouseKeyOn, mouseKeyMode
    global spaceSymOn, spaceSymMs, spaceMode
    ; Hold keys start ON for everyone.
    ;   New install (no prefs.ini yet): CheckFirstRun saves the setting and
    ;   the welcome message announces it.
    ;   Upgrade (prefs.ini without a [HoldKeys] section): saved here, and a
    ;   one-time What's New message announces it (ShowHoldKeysNews).
    ; Caps Lock and the middle mouse button (like the semicolon) follow the
    ; same rule: on for everyone, announced once.
    if (!FileExist(prefsPath)) {
        holdKeysOn   := true
        capsKeyOn    := true
        mouseKeyOn   := true
        mouseKeyMode := "ctrl"
        return
    }
    try {
        saved := IniRead(prefsPath, "HoldKeys", "Enabled", "unset")
        if (saved = "unset") {
            holdKeysOn   := true
            holdKeysNews := true
            IniWrite("1", prefsPath, "HoldKeys", "Enabled")
        } else {
            holdKeysOn := (saved = "1")
        }
        caps := IniRead(prefsPath, "HoldKeys", "CapsLock", "unset")
        if (caps = "unset") {
            capsKeyOn    := true
            holdKeysNews := true
            IniWrite("1", prefsPath, "HoldKeys", "CapsLock")
        } else {
            capsKeyOn := (caps = "1")
        }
        mb := IniRead(prefsPath, "HoldKeys", "MiddleButton", "unset")
        if (mb = "unset") {
            mb           := "ctrl"
            holdKeysNews := true
            IniWrite(mb, prefsPath, "HoldKeys", "MiddleButton")
        }
        mouseKeyOn   := (mb = "alt" || mb = "ctrl" || mb = "1")
        mouseKeyMode := (mb = "alt") ? "alt" : "ctrl"
        ms := IniRead(prefsPath, "HoldKeys", "HoldMs", "200")
        if (IsInteger(ms) && ms >= 100 && ms <= 1000)
            holdKeysMs := Integer(ms)
        ; Space bar: off unless chosen (not switched on for upgrades).
        ; 1 = symbols (as before), shift = hold for Shift
        sp := IniRead(prefsPath, "HoldKeys", "SpaceSymbols", "0")
        spaceSymOn := (sp = "1" || sp = "shift")
        spaceMode  := (sp = "shift") ? "shift" : "symbols"
        sms := IniRead(prefsPath, "HoldKeys", "SpaceMs", "350")
        if (IsInteger(sms) && sms >= 150 && sms <= 1000)
            spaceSymMs := Integer(sms)
    }
}

; Turns the key and button hotkeys on or off to match the settings.
; Input level 1: the hotkeys ignore the characters this script sends for
; a tap (sent at SendLevel 1), while the script's own hotstrings - input
; level 0 - still see them, so ;c `c and the rest keep working.
ApplyHoldKeys() {
    global holdKeysOn, capsKeyOn, mouseKeyOn, mouseKeyMode, spaceSymOn
    state  := holdKeysOn ? "On" : "Off"
    cstate := capsKeyOn  ? "On" : "Off"
    mstate := mouseKeyOn ? "On" : "Off"
    sstate := spaceSymOn ? "On" : "Off"
    try {
        ; Space Symbols. No B option: Space's auto-repeat must not be saved up
        Hotkey("*$Space", SpaceSymbolKey, sstate . " I1")
        Hotkey("*$vkBA", (*) => HoldKey("vkBA", 0xBA, "LCtrl"), state . " I1 B")
        Hotkey("*$vkC0", (*) => HoldKey("vkC0", 0xC0, "LAlt"),  state . " I1 B")
        ; Caps Lock types a backtick on a tap
        Hotkey("*CapsLock", CapsLockKey, cstate . " I1 B")
        ; The middle button copies Caps Lock (` / Alt) or the semicolon (; / Ctrl)
        Hotkey("*MButton", MiddleButtonKey, mstate . " I1 B")
        if (capsKeyOn && GetKeyState("CapsLock", "T"))
            SetCapsLockState("Off")      ; a tap no longer switches it off
    } catch Error as err {
        MsgBox("Could not set up hold keys: " . err.Message, "Hold Keys", "Icon!")
    }
}

; Caps Lock: Shift + Caps Lock keeps the normal Caps Lock on/off;
; otherwise tap = backtick, hold + key = Alt
CapsLockKey(*) {
    if (GetKeyState("Shift", "P")) {
        SetCapsLockState(GetKeyState("CapsLock", "T") ? "Off" : "On")
        KeyWait("CapsLock")
        return
    }
    HoldKey("CapsLock", 0x14, "LAlt", "vkC0")
}

; Help rows for the hold keys (Starter and Full help share them)
HoldKeysHelpRows() {
    global capsKeyOn, mouseKeyOn, mouseKeyMode, spaceSymOn, spaceSymbolList, spaceMode, appMode
    rows := [
        ["hold `;",  "Ctrl + next key   (hold `; + C = copy)"],
        ["hold ``",  "Alt + next key"],
        ["Caps Lock", capsKeyOn  ? "tap = ``,  hold = Alt" : "normal   (option in tray menu)"],
        ["Middle btn", !mouseKeyOn ? "normal   (change in tray menu)"
                     : mouseKeyMode = "alt" ? "click = ``  hold = Alt  Shift = normal" : "click = `;  hold = Ctrl  Shift = normal"]
    ]
    ; (the key column is narrow, so Ctrl+Alt+Space goes in the text)
    if (!spaceSymOn) {
        rows.Push(["hold Space", "normal   (Ctrl+Alt+Space: symbols or Shift)"])
        return rows
    }
    if (spaceMode = "shift") {
        rows.Push(["hold Space", "Shift + next key  (Ctrl+Alt+Space switches)"])
        return rows
    }
    ; Two rows: "J !   K ?   L "  ..."
    line := ["", ""]
    half := Ceil(spaceSymbolList.Length / 2)
    for i, pair in spaceSymbolList
        line[i <= half ? 1 : 2] .= StrUpper(pair[1]) . " " . pair[2] . "   "
    rows.Push(["hold Space", RTrim(line[1])])
    rows.Push(["  + letter", RTrim(line[2])])
    rows.Push(["  + B  X  Z", "Backspace / delete last word / undo expansion"])
    rows.Push([appMode = "full" ? "  + F  C  V" : "  + V", SpaceCmdLine(true)])
    return rows
}

; The Space + letter commands that work in the current mode:
; "F Add text expansion   R Capture selection   V Screen clip"
; style true = without the letters ("Add text expansion / ...") for a help row
; style "eq"  = "F = add text expansion,  C = capture selection ..."
SpaceCmdLine(style := false) {
    global spaceCmdList, appMode
    line := ""
    for , c in spaceCmdList {
        if (c[5] = "full" && appMode != "full")
            continue
        if (style = "eq")
            line .= StrUpper(c[1]) . " = " . StrLower(c[3]) . ",  "
        else if (style)
            line .= c[3] . " / "
        else
            line .= StrUpper(c[1]) . " " . c[3] . " (" . c[4] . ")   "
    }
    return (style = "eq") ? SubStr(line, 1, -3) : style ? SubStr(line, 1, -3) : RTrim(line)
}

; "B Backspace   X Delete word   Z Undo expansion" for the help screens
SpaceEditLine() {
    global spaceEditList
    line := ""
    for , e in spaceEditList
        line .= StrUpper(e[1]) . " " . e[3] . "   "
    return RTrim(line)
}

; Full list for the tray tick and the Quick Start
SpaceSymbolsText() {
    global spaceSymbolList, spaceSymMs, spaceCmdList, appMode
    msg := "Hold Space, then tap a letter:`n`n"
    for i, pair in spaceSymbolList
        msg .= "   " . StrUpper(pair[1]) . "   " . pair[2] . (Mod(i, 4) = 0 ? "`n" : "      ")
    msg .= "`nAnd three keys:   " . StrReplace(SpaceEditLine(), "   ", "      ") . "`n"
    msg .= "(B removes a letter, X crosses out the last word - hold to repeat.`n"
    msg .= " Z undoes the last expansion, the same as Alt+Z.)`n"
    msg .= "`nCommands (they start when you let go of Space):`n"
    for , c in spaceCmdList
        if (c[5] != "full" || appMode = "full")
            msg .= "   " . StrUpper(c[1]) . "   " . c[3] . "  (same as " . c[4] . ")`n"
    msg .= "`nShift works too (hold Space + Shift + J = !).`n`n"
    msg .= "A quick tap of Space is a normal space, and typing fast is safe:`n"
    msg .= "Space only becomes symbols after it is held alone for " . spaceSymMs . " ms.`n"
    msg .= "Ctrl / Alt / Shift + Space work as usual. Esc lets go at once.`n"
    msg .= "Ctrl+Alt+Space switches: off -> symbols -> Shift.`n`n"
    msg .= "Symbols set off your shortcuts like typed ones: hold Space + J J = !!`n"
    msg .= "(make a `"!!`" shortcut with Fire instantly ticked).`n`n"
    msg .= "If you still run the separate SpaceSymbols.ahk, exit it - this replaces it."
    return msg
}

; Tray sub-menu for the space bar: Off / hold for symbols / hold for Shift
BuildSpaceMenu() {
    global spaceSubMenu, spaceItemOff, spaceItemSym, spaceItemShift
    spaceSubMenu := Menu()
    spaceSubMenu.Add(spaceItemOff,   (*) => SetSpaceMode("off"))
    spaceSubMenu.Add(spaceItemSym,   (*) => SetSpaceMode("symbols"))
    spaceSubMenu.Add(spaceItemShift, (*) => SetSpaceMode("shift"))
    spaceSubMenu.Add()
    spaceSubMenu.Add("How long to hold Space...", SetSpaceHoldTime)
    MarkSpaceMenu()
    return spaceSubMenu
}

MarkSpaceMenu() {
    global spaceSubMenu, spaceSymOn, spaceMode, spaceItemOff, spaceItemSym, spaceItemShift
    if (!IsObject(spaceSubMenu))
        return
    for , item in [spaceItemOff, spaceItemSym, spaceItemShift]
        spaceSubMenu.Uncheck(item)
    spaceSubMenu.Check(!spaceSymOn ? spaceItemOff
                     : spaceMode = "shift" ? spaceItemShift : spaceItemSym)
}

; Saved in prefs.ini [HoldKeys] SpaceSymbols = 0 (off), 1 (symbols) or
; shift - 1 means symbols, as in earlier versions
; quiet = from Ctrl+Alt+Space: a short tray notice instead of a window
SetSpaceMode(mode, quiet := false) {
    global spaceSymOn, spaceMode, prefsPath
    spaceSymOn := (mode != "off")
    if (spaceSymOn)
        spaceMode := mode
    try IniWrite(mode = "off" ? "0" : mode = "shift" ? "shift" : "1",
                 prefsPath, "HoldKeys", "SpaceSymbols")
    ApplyHoldKeys()
    MarkSpaceMenu()
    if (quiet) {
        if (!spaceSymOn)
            ShowNearCursor("Space bar: normal")
        else if (mode = "shift")
            ShowNearCursor("Space bar: hold for Shift   (Space + a = A)")
        else
            ShowNearCursor("Space bar: hold for symbols   (Space + J = !)")
        return
    }
    if (!spaceSymOn)
        TrayTip("Space Bar Normal", "The space bar works as usual again.", "Iconi")
    else if (mode = "shift")
        MsgBox(SpaceShiftText(), "Space Bar: Hold for Shift", "Iconi")
    else
        MsgBox(SpaceSymbolsText(), "Space Symbols On", "Iconi")
}

; A short note next to the text cursor (or the mouse pointer, in apps that
; don't report the text cursor), gone after 1.5 s. Tooltip number 20, so it
; never replaces another tooltip.
ShowNearCursor(text) {
    CoordMode("Caret", "Screen")
    CoordMode("Mouse", "Screen")
    CoordMode("ToolTip", "Screen")
    x := 0, y := 0
    if (CaretGetPos(&x, &y) && (x || y)) {
        y += 24                            ; just below the line being typed
    } else {
        MouseGetPos(&x, &y)
        x += 16, y += 20                   ; beside the pointer
    }
    ToolTip(text, x, y, 20)
    SetTimer(() => ToolTip(, , , 20), -1500)
}

SpaceShiftText() {
    global spaceSymMs
    msg := "Hold Space, wait a moment, then type: the space bar works like Shift.`n`n"
    msg .= "   Space + a = A      Space + 1 = !      Space + / = ?`n"
    msg .= "   Keep holding Space for a whole word in capitals.`n`n"
    msg .= "A quick tap of Space is a normal space, and typing fast is safe:`n"
    msg .= "Space only becomes Shift after it is held alone for " . spaceSymMs . " ms.`n"
    msg .= "Held with no key pressed, it still types a space when you let go.`n"
    msg .= "Ctrl / Alt / Shift + Space work as usual. Esc lets go at once.`n"
    msg .= "Ctrl+Alt+Space switches: off -> symbols -> Shift.`n`n"
    msg .= "Capitals set off your shortcuts like typed ones (hold Space + E after js = jsE)."
    return msg
}

; Space bar: tap = a space, hold + letter = a symbol (spaceSymbolList),
; or, with "Hold for Shift" chosen, hold + any key = Shift + that key.
; Same method as HoldKey: until it's known whether Space is a tap or a
; hold, every key is held back and queued in order, so fast typing comes
; out exactly as typed. It runs inside this script, so its keyboard hook
; and the shortcuts' hook are one and the same - the start-order problem
; of the separate SpaceSymbols.ahk can't happen.
; Safety: the keyboard is never held back for long. Esc, Ctrl, Alt or Win
; end the layer at once; so do 2 s with no key and 8 s in all.
SpaceSymbolKey(*) {
    global spaceSymMs, spaceSymbolList, spaceEditList, spaceCmdList, spaceMode, appMode
    static byVk := "", editVk := "", cmdVk := ""
    static IDLE_MS := 2000, MAX_MS := 8000
    if (!IsObject(byVk)) {
        byVk := Map()
        for , pair in spaceSymbolList
            byVk[GetKeyVK(pair[1])] := pair[2]
        editVk := Map()
        for , e in spaceEditList
            editVk[GetKeyVK(e[1])] := e[2]
        cmdVk := Map()
        for , e in spaceCmdList
            cmdVk[GetKeyVK(e[1])] := e
    }
    ; Ctrl+Alt+Space switches the space bar setting (normally caught by its
    ; own hotkey first; this covers it if the space bar's hotkey gets it)
    if (GetKeyState("Ctrl") && GetKeyState("Alt") && !GetKeyState("Shift")
        && !GetKeyState("LWin") && !GetKeyState("RWin")) {
        RunCommand(CycleSpaceMode)
        KeyWait("Space", "T3")
        return
    }
    ; With a modifier down - physically, or logically from a hold key
    ; (Caps Lock = Alt) - Space is just Space: Ctrl+Space, Alt+Space ...
    ; Sent at level 1, so a Shift+Space still ends a word for shortcuts.
    for , m in ["Ctrl", "Alt", "LWin", "RWin", "Shift"] {
        if (GetKeyState(m, "P") || GetKeyState(m)) {
            SendLevel(1)
            SendEvent("{Blind}{Space}")
            SendLevel(0)
            KeyWait("Space", "T3")
            return
        }
    }

    downMods := Map()
    q  := []                               ; [vk, sc, modifier prefix]
    st := {stopNow: false, abort: false, lastKey: A_TickCount}

    OnDown(hook, vk, sc) {
        Critical
        if (ModChar(vk) != "") {
            downMods[NormalizeModVk(vk, sc)] := true
            if (ModChar(vk) != "+")
                st.stopNow := true         ; Ctrl/Alt/Win: a shortcut is coming
            return
        }
        if (vk = 0x20)
            return                         ; Space's own auto-repeat
        if (vk = 0x1B) {
            st.abort := true               ; Esc: let go now
            return
        }
        st.lastKey := A_TickCount
        q.Push([vk, sc, ModPrefix(downMods)])
    }
    OnUp(hook, vk, sc) {
        Critical
        ; A release can arrive for a key never seen going down (pressed while
        ; the PC was locked, or sent by another program): nothing to forget
        upVk := NormalizeModVk(vk, sc)
        if (downMods.Has(upVk))
            downMods.Delete(upVk)
    }

    ih := InputHook("I2")                  ; this script's own replays pass through
    ih.KeyOpt("{All}", "NS")
    ih.KeyOpt("{LShift}{RShift}{LCtrl}{RCtrl}{LAlt}{RAlt}{LWin}{RWin}", "-S")
    ih.OnKeyDown := OnDown
    ih.OnKeyUp   := OnUp
    ih.Start()

    t0        := A_TickCount
    layer     := false     ; true once Space has been held alone long enough
    usedLayer := false     ; a symbol was typed
    undoneHere := false    ; Space + Z already undid an expansion in this hold
    spaceSent := false
    command   := ""        ; Space + F / R / V: run once Space is let go
    try {
        loop {
            if (!layer) {
                if (q.Length || st.stopNow)
                    break                  ; a key came first: normal typing
                if (!GetKeyState("Space", "P") || st.abort)
                    break                  ; quick tap
                if (A_TickCount - t0 >= spaceSymMs) {
                    layer := true
                    st.lastKey := A_TickCount
                }
            } else {
                while (q.Length) {
                    ev := q.RemoveAt(1)
                    if (spaceMode = "shift" && (ev[3] = "" || ev[3] = "+")) {
                        ; Hold for Shift: the key exactly as typed, with
                        ; Shift held (level 1: shortcuts see it)
                        ReplayHeldKey([ev[1], ev[2], "+"])
                        usedLayer := true
                    } else if (spaceMode != "shift" && cmdVk.Has(ev[1]) && (ev[3] = "" || ev[3] = "+")
                               && (cmdVk[ev[1]][5] != "full" || appMode = "full")) {
                        ; A command (Space + F = Alt+T ...). It runs after Space
                        ; is let go, so its window never opens while keys are
                        ; held back. One per hold: the letter's auto-repeat
                        ; is swallowed here.
                        if (command = "")
                            command := cmdVk[ev[1]][2]
                        usedLayer := true
                    } else if (spaceMode != "shift" && editVk.Has(ev[1]) && (ev[3] = "" || ev[3] = "+")) {
                        if (editVk[ev[1]] = "undo") {
                            ; Z = Alt+Z. Once per hold: Z's auto-repeat would
                            ; otherwise undo older expansions one after another
                            if (!undoneHere)
                                UndoLastExpansion()
                            undoneHere := true
                        } else {
                            ; Backspace / delete word. The letter's auto-repeat
                            ; comes through as more presses, so holding repeats.
                            ; Level 1: the shortcuts' typing buffer sees it.
                            SendLevel(1)
                            SendEvent(editVk[ev[1]])    ; not Blind: a held Shift would change what it does
                            SendLevel(0)
                        }
                        usedLayer := true
                    } else if (spaceMode != "shift" && byVk.Has(ev[1]) && (ev[3] = "" || ev[3] = "+")) {
                        SendLevel(1)       ; level 1: this script's shortcuts see it
                        SendEvent("{Text}" . byVk[ev[1]])
                        SendLevel(0)
                        usedLayer := true
                    } else {
                        ; Not a symbol key (a pause, then "w"): the space
                        ; goes first, so the order stays right
                        if (!usedLayer && !spaceSent) {
                            HoldKeyType("Space", "")
                            spaceSent := true
                        }
                        ReplayHeldKey(ev)
                    }
                }
                if (st.stopNow || st.abort || !GetKeyState("Space", "P"))
                    break
                if (A_TickCount - st.lastKey >= IDLE_MS || A_TickCount - t0 >= MAX_MS)
                    break                  ; safety: never hold the keyboard back for long
            }
            Sleep(5)
        }

        if (!layer) {
            ; Tap or fast typing: the space, then everything held back, in order
            HoldKeyType("Space", "")
            DrainHeldKeys(ih, q, st)
        } else {
            if (ih.InProgress)
                ih.Stop()
            Sleep(10)                      ; keys pressed in the last instant
            if (!usedLayer && !spaceSent)
                HoldKeyType("Space", "")   ; held, but no symbol: still a space
            while (q.Length)
                ReplayHeldKey(q.RemoveAt(1))
        }
    } finally {
        if (ih.InProgress)
            ih.Stop()                      ; never leave the keyboard held back
    }
    KeyWait("Space", "T3")                 ; ignore Space's auto-repeat until let go
    if (command != "" && !st.abort)        ; Esc during the hold cancels it
        RunCommand(SpaceCommandFn(command))
}

; What Space + F / R / V runs - the same as the Alt key for it
SpaceCommandFn(name) {
    switch name {
        case "add":     return AddNewExpansion
        case "capture": return CaptureSelectedText
        case "snip":    return () => Send("#+s")
    }
    return () => 0
}

ToggleCapsKey(*) {
    global capsKeyOn, prefsPath, capsKeyMenu
    capsKeyOn := !capsKeyOn
    try IniWrite(capsKeyOn ? "1" : "0", prefsPath, "HoldKeys", "CapsLock")
    ApplyHoldKeys()
    if (capsKeyOn) {
        TrayCheck(capsKeyMenu, true)
        TrayTip("Caps Lock Changed",
                "Tap Caps Lock = `` (for your `` launchers).`n" .
                "Hold Caps Lock + a key = Alt + that key.`n" .
                "Shift + Caps Lock = normal Caps Lock.", "Iconi")
    } else {
        TrayCheck(capsKeyMenu, false)
        TrayTip("Caps Lock Normal", "Caps Lock works as usual again.", "Iconi")
    }
}

; Middle mouse button: Shift + middle = the normal middle click (pressed and
; released with the button, so scroll-dragging works too); otherwise it acts
; like Caps Lock or the semicolon, depending on the chosen mode
MiddleButtonKey(*) {
    global mouseKeyMode
    if (GetKeyState("Shift", "P")) {
        Send("{MButton down}")       ; plain Send releases Shift for the click
        try WaitHoldRelease("MButton")   ; not KeyWait: a missed "up" left it down
        finally Send("{MButton up}")
        return
    }
    if (mouseKeyMode = "alt")
        HoldKey("MButton", 0, "LAlt", "vkC0")
    else
        HoldKey("MButton", 0, "LCtrl", "vkBA")
}

; Tray sub-menu for the middle mouse button: Off / like Caps Lock / like ;

BuildMouseMenu() {
    global mouseSubMenu, mouseItemOff, mouseItemAlt, mouseItemCtrl
    mouseSubMenu := Menu()
    mouseSubMenu.Add(mouseItemOff,  (*) => SetMouseMode("off"))
    mouseSubMenu.Add(mouseItemAlt,  (*) => SetMouseMode("alt"))
    mouseSubMenu.Add(mouseItemCtrl, (*) => SetMouseMode("ctrl"))
    MarkMouseMenu()
    return mouseSubMenu
}

MarkMouseMenu() {
    global mouseSubMenu, mouseKeyOn, mouseKeyMode, mouseItemOff, mouseItemAlt, mouseItemCtrl
    if (!IsObject(mouseSubMenu))
        return
    for , item in [mouseItemOff, mouseItemAlt, mouseItemCtrl]
        mouseSubMenu.Uncheck(item)
    mouseSubMenu.Check(!mouseKeyOn ? mouseItemOff
                     : mouseKeyMode = "alt" ? mouseItemAlt : mouseItemCtrl)
}

SetMouseMode(mode) {
    global mouseKeyOn, mouseKeyMode, prefsPath
    mouseKeyOn := (mode != "off")
    if (mouseKeyOn)
        mouseKeyMode := mode
    try IniWrite(mouseKeyOn ? mode : "0", prefsPath, "HoldKeys", "MiddleButton")
    ApplyHoldKeys()
    MarkMouseMenu()
    if (!mouseKeyOn) {
        TrayTip("Middle Button Normal", "The middle button works as usual again.", "Iconi")
    } else if (mode = "alt") {
        TrayTip("Middle Button: like Caps Lock",
                "Click it, then a letter = that `` launcher.`n" .
                "Hold it + a key = Alt + that key.`n" .
                "Shift + middle click = the normal middle click.", "Iconi")
    } else {
        TrayTip("Middle Button: like the semicolon",
                "Click it, then a letter = that `; command (click then v = Paste).`n" .
                "Hold it + a key = Ctrl + that key (hold + C = Copy).`n" .
                "Shift + middle click = the normal middle click.", "Iconi")
    }
}

; One-time announcement for people upgrading from a version without hold keys

ShowHoldKeysNews() {
    MsgBox("NEW - the same shortcuts, without the reach.`n`n" . HoldKeysIntro() .
           "Tray menu > Help > Quick Start shows this again.",
           "What's New in MultiShortcuts Pro 2.0", "Iconi")
}

ToggleHoldKeys(*) {
    global holdKeysOn, prefsPath, holdKeysMenu
    holdKeysOn := !holdKeysOn
    try IniWrite(holdKeysOn ? "1" : "0", prefsPath, "HoldKeys", "Enabled")
    ApplyHoldKeys()
    if (holdKeysOn) {
        TrayCheck(holdKeysMenu, true)
        TrayTip("Hold Keys On",
                "Hold `; and press a key for Ctrl (hold `; + C = copy).`n" .
                "Hold `` or Caps Lock and press a key for Alt.`n" .
                "A quick tap still types the character.", "Iconi")
    } else {
        TrayCheck(holdKeysMenu, false)
        TrayTip("Hold Keys Off", "Semicolon and backtick type normally.", "Iconi")
    }
}

SetHoldKeysTime(*) {
    global holdKeysMs, prefsPath
    IB := InputBox("How long a key must be held before it acts as Ctrl or Alt,`n" .
                   "in milliseconds (1000 = one second).`n`n" .
                   "Lower = quicker.  Higher = fewer slips when typing fast.`n" .
                   "Default 200.  Allowed 100 to 1000.",
                   "Hold Keys Timing", "w380 h190", holdKeysMs)
    if (IB.Result = "Cancel")
        return
    v := Trim(IB.Value)
    if (!IsInteger(v) || v < 100 || v > 1000) {
        MsgBox("Please enter a whole number from 100 to 1000.", "Hold Keys Timing", "Icon!")
        return
    }
    holdKeysMs := Integer(v)
    try IniWrite(holdKeysMs, prefsPath, "HoldKeys", "HoldMs")
    TrayTip("Hold Keys Timing", "Hold time set to " . holdKeysMs . " ms.", "Iconi")
}

; v2.4.0: how long Space must be held alone before it gives symbols or
; Shift. Saved in prefs.ini [HoldKeys] SpaceMs (150 to 1000).
SetSpaceHoldTime(*) {
    global spaceSymMs, prefsPath
    IB := InputBox("How long Space must be held (with no other key) before it gives`n" .
                   "symbols or Shift, in milliseconds (1000 = one second).`n`n" .
                   "Getting symbols you didn't mean? Make it longer.`n" .
                   "Default 350.  Allowed 150 to 1000.",
                   "Space Bar Hold Time", "w400 h200", spaceSymMs)
    if (IB.Result = "Cancel")
        return
    v := Trim(IB.Value)
    if (!IsInteger(v) || v < 150 || v > 1000) {
        MsgBox("Please enter a whole number from 150 to 1000.", "Space Bar Hold Time", "Icon!")
        return
    }
    spaceSymMs := Integer(v)
    try IniWrite(spaceSymMs, prefsPath, "HoldKeys", "SpaceMs")
    TrayTip("Space Bar Hold Time", "Space hold time set to " . spaceSymMs . " ms.", "Iconi")
}

; key = the physical key or button, tapKey = what a tap types (default: key)
HoldKey(key, vkNum, modifier, tapKey := "") {
    global holdKeysMs
    static holdEndTick := Map()            ; key -> when its last hold ended
    ; While a key is held as Ctrl/Alt, Windows auto-repeats it. The hotkey
    ; saves one of those repeats (option B) and runs it the moment the key
    ; is let go - it isn't a real press, so it must not type the character.
    ; A real new press would find the key down; a repeat finds it up.
    if (holdEndTick.Has(key) && A_TickCount - holdEndTick[key] < 100
        && !GetKeyState(key, "P"))
        return
    typed    := (tapKey != "") ? tapKey : key
    priorKey := A_PriorKey                 ; the key pressed before this one

    ; ── Ordered key queue ────────────────────────────────────────────────
    ; Until we know whether this is a tap or a hold, EVERY key pressed after
    ; it - letters, Enter, arrows, F-keys alike - is held back and recorded
    ; as a key event, in the order Windows delivered it, together with the
    ; Shift/Ctrl/Alt/Win state at that moment. Nothing ends the hold-back
    ; early and lets later keys slip past: the queue is replayed in order
    ; while the hook is still holding back anything newer, and the hook is
    ; only stopped once typing pauses.
    ;   I2   this script's own replays (SendLevel 1) pass through untouched
    ;   NS   every key: report it (N) and hold it back (S)
    ;   -S   Shift/Ctrl/Alt/Win themselves are not held back (only tracked)
    downMods := Map()                      ; modifier vk -> true while down
    for , mvk in [0xA0, 0xA1, 0xA2, 0xA3, 0xA4, 0xA5, 0x5B, 0x5C]
        if (GetKeyState("vk" . Format("{:02X}", mvk), "P"))
            downMods[mvk] := true
    startPrefix := ModPrefix(downMods)
    q  := []                               ; [vk, sc, modifier prefix]
    st := {stopNow: false}

    OnDown(hook, vk, sc) {
        Critical
        if (ModChar(vk) != "") {
            downMods[NormalizeModVk(vk, sc)] := true
            if (ModChar(vk) != "+")
                st.stopNow := true         ; Ctrl/Alt/Win: a shortcut is coming
            return
        }
        if (vk = vkNum)
            return                         ; this key's own auto-repeat
        q.Push([vk, sc, ModPrefix(downMods)])
    }
    OnUp(hook, vk, sc) {
        Critical
        ; A release can arrive for a key never seen going down (pressed while
        ; the PC was locked, or sent by another program): nothing to forget
        upVk := NormalizeModVk(vk, sc)
        if (downMods.Has(upVk))
            downMods.Delete(upVk)
    }

    ih := InputHook("I2")
    ih.KeyOpt("{All}", "NS")
    ih.KeyOpt("{LShift}{RShift}{LCtrl}{RCtrl}{LAlt}{RAlt}{LWin}{RWin}", "-S")
    ih.OnKeyDown := OnDown
    ih.OnKeyUp   := OnUp
    ih.Start()
    t0 := A_TickCount
    result := ""
    loop {
        if (q.Length || st.stopNow) {
            result := "rolled"      ; another key came first: normal typing
            break
        }
        if (!GetKeyState(key, "P")) {
            result := "tap"         ; let go quickly
            break
        }
        if (A_TickCount - t0 >= holdKeysMs) {
            ih.Stop()
            Sleep(10)               ; let reports from the last instant arrive
            ; a key that arrived in the last instant still counts as typing
            result := (q.Length || st.stopNow) ? "rolled" : "hold"
            break
        }
        Sleep(5)
    }

    if (result != "hold") {
        ; A fast ; + letter that is a ; shortcut (;c ;v ;a ...): run it
        ; without typing the ; - typing it would replace highlighted text
        ; before ;c could copy it
        if (result = "rolled" && RunWinCmdFromRoll(typed, startPrefix, priorKey, ih, q, st))
            return
        ; This key first (with the modifiers held when it was pressed),
        ; then everything held back, in order
        HoldKeyType(typed, startPrefix)
        DrainHeldKeys(ih, q, st)
        return
    }

    ; Held: act as the modifier until the key is released
    state := {pressed: false, mouse: false}
    watch := InputHook("V")                 ; V = keys still go through
    watch.KeyOpt("{All}", "N")
    watch.OnKeyDown := (hook, vk, sc) => (vk != vkNum ? state.pressed := true : 0)
    cut := ""
    Send("{Blind}{" . modifier . " down}")
    try {
        watch.Start()
        cut := WaitHoldRelease(key, state)  ; not KeyWait - see WaitHoldRelease
    } finally {
        ; always let go of Ctrl/Alt, even if something above failed
        try watch.Stop()
        if (modifier = "LAlt")
            Send("{Blind}{vkE8}")           ; stops a lone Alt release opening menus
        Send("{Blind}{" . modifier . " up}")
        holdEndTick[key] := A_TickCount    ; a saved auto-repeat now is ignored
    }
    if (cut != "") {
        TrayTip("Hold Key Let Go",
                (modifier = "LAlt" ? "Alt" : "Ctrl") . " was let go because " . cut .
                " was in front.`nWindows hides your keys from MultiShortcuts there.", "Iconi")
        return
    }
    ; Held but used for no key or click: a key still types its character.
    ; Not the mouse button - its hold may have been Ctrl + scroll or click.
    if (!state.pressed && !state.mouse && key != "MButton")
        HoldKeyType(typed)
}

; Waits until a hold key is let go. Returns "" then, or - if it stopped
; early - the reason, for the notice.
;
; Why not KeyWait: Windows doesn't show this script any keys or clicks
; while a program running as administrator is the active window (Task
; Manager, an installer, an admin command prompt), or while the lock
; screen, a UAC prompt or Ctrl+Alt+Del is up. A hold key let go at such a
; moment was never seen as let go, so KeyWait waited forever and Ctrl or
; Alt stayed down - every later click became Ctrl+click or Alt+click (a
; link opened in a background tab, a file click only toggled selection).
; Ctrl/Alt sent by this script can't reach those windows anyway, so the
; hold simply ends there.
;
; Also notes in state.mouse whether a mouse button was pressed or the
; mouse used during the hold (then the key doesn't type its character).
WaitHoldRelease(key, state := "") {
    global mouseKeyOn
    t0 := A_TickCount
    loop {
        if (!GetKeyState(key, "P"))
            break
        if ((why := HoldInputHidden()) != "")
            return why
        if (IsObject(state) && !state.mouse
            && (GetKeyState("LButton", "P") || GetKeyState("RButton", "P")
                || GetKeyState("XButton1", "P") || GetKeyState("XButton2", "P")))
            state.mouse := true
        Sleep(20)
    }
    ; The wheel can't be polled. With the middle button in use the mouse
    ; hook is installed, and it times the last scroll, click or move.
    if (IsObject(state) && mouseKeyOn && A_TimeIdleMouse < A_TickCount - t0)
        state.mouse := true
    return ""
}

; "" when this script can see the keyboard and mouse, otherwise what is
; hiding them (used in the notice)
HoldInputHidden() {
    ; The lock screen, UAC prompts and Ctrl+Alt+Del run on another desktop,
    ; which a normal program can't open
    h := DllCall("OpenInputDesktop", "UInt", 0, "Int", 0, "UInt", 0x0100, "Ptr")
    if (!h)
        return "the lock screen or a Windows security prompt"
    DllCall("CloseDesktop", "Ptr", h)
    if (ActiveWindowIsElevated())
        return "a program running as administrator"
    return ""
}

; True if the active window's program runs with more rights than this
; script (as administrator). Looked up once per window.
ActiveWindowIsElevated() {
    static lastHwnd := 0, lastResult := false, myLevel := ""
    if (A_IsAdmin)
        return false
    hwnd := WinExist("A")
    if (!hwnd)
        return false
    if (hwnd = lastHwnd)
        return lastResult
    if (myLevel = "")
        myLevel := ProcessIntegrity(DllCall("GetCurrentProcessId", "UInt"))
    pid := 0
    try pid := WinGetPID("ahk_id " . hwnd)
    if (!pid)
        return false                        ; window just closed - ask again next time
    level := ProcessIntegrity(pid)
    lastHwnd   := hwnd
    ; A program whose rights can't even be read is treated as higher
    lastResult := (myLevel > 0) && (level < 0 || level > myLevel)
    return lastResult
}

; Windows integrity level of a process (0x2000 = normal, 0x3000 = admin),
; or -1 if it can't be read
ProcessIntegrity(pid) {
    hProc := DllCall("OpenProcess", "UInt", 0x1000, "Int", 0, "UInt", pid, "Ptr")  ; QUERY_LIMITED_INFORMATION
    if (!hProc)
        return -1
    level := -1
    hTok  := 0
    if (DllCall("advapi32\OpenProcessToken", "Ptr", hProc, "UInt", 0x8, "Ptr*", &hTok)) {  ; TOKEN_QUERY
        need := 0
        DllCall("advapi32\GetTokenInformation", "Ptr", hTok, "Int", 25, "Ptr", 0, "UInt", 0, "UInt*", &need)
        if (need) {
            buf := Buffer(need, 0)
            if (DllCall("advapi32\GetTokenInformation", "Ptr", hTok, "Int", 25,       ; TokenIntegrityLevel
                        "Ptr", buf, "UInt", need, "UInt*", &need)) {
                sid := NumGet(buf, 0, "Ptr")
                n   := NumGet(DllCall("advapi32\GetSidSubAuthorityCount", "Ptr", sid, "Ptr"), "UChar")
                if (n > 0)
                    level := NumGet(DllCall("advapi32\GetSidSubAuthority", "Ptr", sid, "UInt", n - 1, "Ptr"), "UInt")
            }
        }
        DllCall("CloseHandle", "Ptr", hTok)
    }
    DllCall("CloseHandle", "Ptr", hProc)
    return level
}

;------------------------------------------------
; RESCUE SHORTCUTS - keyboard only, for when clicks stop working.
; Both modes, and exempt from Pause (S), so they always answer.
;------------------------------------------------
SetupRescueHotkeys() {
    try {
        Hotkey("^!+k", ShowKeyCheck, "S")
        Hotkey("^!+r", ReleaseStuckKeys, "S")
    } catch Error as err {
        MsgBox("Could not set up Ctrl+Alt+Shift+K / R: " . err.Message, "Rescue Shortcuts", "Icon!")
    }
}

; Ctrl+Alt+Space steps the space bar: Off -> symbols -> Shift -> Off.
; Both modes. Run through RunCommand, like the Alt commands, so a hold key
; used as Alt is let go cleanly first.
SetupSpaceToggleHotkey() {
    try {
        Hotkey("^!Space", (*) => RunCommand(CycleSpaceMode))
    } catch Error as err {
        MsgBox("Could not set up Ctrl+Alt+Space: " . err.Message, "Space Bar", "Icon!")
    }
}

CycleSpaceMode(*) {
    global spaceSymOn, spaceMode
    SetSpaceMode(!spaceSymOn ? "symbols" : spaceMode = "symbols" ? "shift" : "off", true)
}

; Key Check: what Windows and this script think is pressed right now, in
; plain words. Press it the moment clicks stop working - it tells whether
; MultiShortcuts is holding something down, or the problem is elsewhere
; (another program's window). No window titles are shown, only program
; names, so nothing private is on screen. Ctrl+C copies the text.
ShowKeyCheck(*) {
    ; First wait for Ctrl/Alt/Shift + K to be let go, so the shortcut's own
    ; keys don't show up as "down"
    for , k in ["Ctrl", "Alt", "Shift", "k", "r"]
        KeyWait(k, "T2")
    Sleep(50)

    names := Map("LCtrl", "Left Ctrl", "RCtrl", "Right Ctrl", "LAlt", "Left Alt",
                 "RAlt", "Right Alt", "LShift", "Left Shift", "RShift", "Right Shift",
                 "LWin", "Left Win", "RWin", "Right Win",
                 "LButton", "Left mouse button", "RButton", "Right mouse button",
                 "MButton", "Middle mouse button", "XButton1", "Back mouse button",
                 "XButton2", "Forward mouse button",
                 "CapsLock", "Caps Lock key", "vkBA", "; key", "vkC0", "`` key",
                 "Space", "Space bar")
    stuck := []          ; down for Windows, but nobody is pressing it
    held  := []          ; this script thinks you are holding it
    for key, label in names {
        logical  := GetKeyState(key)
        physical := GetKeyState(key, "P")
        if (logical && !physical)
            stuck.Push(label)
        else if (physical)
            held.Push(label)
    }

    msg := ""
    if (stuck.Length) {
        msg .= "STUCK DOWN (Windows thinks these are pressed, but you aren't pressing them):`n"
        for , s in stuck
            msg .= "   " . s . "`n"
        msg .= "-> This is MultiShortcuts or another program leaving a key down.`n`n"
    } else {
        msg .= "Nothing is stuck down. Ctrl, Alt, Shift, Win and the mouse buttons are all up.`n`n"
    }
    if (held.Length) {
        msg .= "MultiShortcuts thinks you are still holding:`n"
        for , h in held
            msg .= "   " . h . "`n"
        msg .= "(If you aren't, its `"let go`" was missed - press and release that key once.)`n`n"
    }

    ; What is in front
    front := "(none)"
    try front := WinGetProcessName("A")
    msg .= "In front: " . front
    hidden := HoldInputHidden()
    if (hidden != "")
        msg .= "  - " . hidden . " (Windows hides keys and clicks from MultiShortcuts here)"
    msg .= "`n"

    ; Other AutoHotkey scripts - two copies of MultiShortcuts, or the old
    ; SpaceSymbols.ahk, fight over the same keys
    others := []
    myPid := DllCall("GetCurrentProcessId", "UInt")
    DetectHiddenWindows(true)
    for hwnd in WinGetList("ahk_class AutoHotkey") {
        try {
            if (WinGetPID(hwnd) = myPid)
                continue
            title := WinGetTitle(hwnd)
            SplitPath(RegExReplace(title, " - AutoHotkey v[\d.]+$"), &scriptName)
            others.Push(scriptName != "" ? scriptName : "(unknown)")
        }
    }
    DetectHiddenWindows(false)
    if (others.Length) {
        msg .= "`nOTHER AUTOHOTKEY SCRIPTS RUNNING:`n"
        for , o in others
            msg .= "   " . o . "`n"
        msg .= "Another copy of MultiShortcuts, or SpaceSymbols.ahk, can make keys misbehave - exit it.`n"
    } else {
        msg .= "No other AutoHotkey scripts are running.`n"
    }

    msg .= "`nVersion " . appVersion . ".  Ctrl+C copies this message."
    if (stuck.Length) {
        msg .= "`n`nRelease the stuck keys now?"
        ; 4 + 48 + 0x40000 = Yes/No, warning icon, always on top
        if (MsgBox(msg, "Key Check", 4 + 48 + 0x40000) = "Yes")
            ReleaseStuckKeys()
    } else {
        MsgBox(msg, "Key Check", 64 + 0x40000)           ; info, always on top
    }
}

; Tray menu "Release Stuck Keys": lets go of every modifier and mouse
; button that is down only because of this script - for the rare case
; something is still stuck. A key or button really held is left alone.
ReleaseStuckKeys(*) {
    ReleaseHoldModifiers()
    for , b in ["LButton", "RButton", "MButton", "XButton1", "XButton2"]
        if (GetKeyState(b) && !GetKeyState(b, "P"))
            Send("{Blind}{" . b . " up}")
    TrayTip("Keys Released", "Ctrl, Alt, Shift, Win and the mouse buttons are up.", "Iconi")
}

; Replays held-back keys in order. The hook keeps holding back (and
; queueing) anything newer while this runs, so a key pressed during the
; replay waits its turn instead of jumping ahead. The hook is stopped only
; once typing pauses (30 ms with nothing new), when Ctrl/Alt/Win starts a
; shortcut, or after 0.6 s of continuous typing - then the last reports
; are collected and replayed too.
DrainHeldKeys(ih, q, st) {
    quiet   := A_TickCount
    started := A_TickCount
    loop {
        if (q.Length) {
            ReplayHeldKey(q.RemoveAt(1))
            quiet := A_TickCount
            continue
        }
        if (!ih.InProgress || st.stopNow
            || A_TickCount - quiet >= 30 || A_TickCount - started >= 600)
            break
        Sleep(5)                           ; lets new key reports arrive
    }
    if (ih.InProgress)
        ih.Stop()
    Sleep(10)                              ; reports for keys held just before the stop
    while (q.Length)
        ReplayHeldKey(q.RemoveAt(1))
}

; Fast roll from the ; key into one key that makes a ; shortcut: runs the
; shortcut directly and returns true. Returns false - the caller then types
; everything normally - in every other case:
;   - not the ; key, or the ; family uses another trigger character
;   - ; was pressed with Shift/Ctrl/Alt/Win (Shift + ; is a colon)
;   - right after a letter or digit (inside a word, code, a URL), where
;     the ; shortcut wouldn't fire anyway
;   - more than one key, Ctrl/Alt/Win, or a key that isn't a ; shortcut
RunWinCmdFromRoll(typed, startPrefix, priorKey, ih, q, st) {
    global config, loadedExpansions
    if (typed != "vkBA" || config["Triggers"]["WinCmd"] != ";" || startPrefix != "")
        return false
    if (RegExMatch(priorKey, "^[A-Za-z0-9]$"))
        return false
    if (st.stopNow || q.Length != 1)
        return false
    ch := RollChar(q[1])
    if (ch = "" || !loadedExpansions.Has(";" . ch))
        return false
    ; Stop holding keys back, then make sure nothing else slipped in
    if (ih.InProgress)
        ih.Stop()
    Sleep(10)
    if (st.stopNow || q.Length != 1)
        return false                       ; the caller types it all, in order
    q.RemoveAt(1)
    DoExpand(loadedExpansions[";" . ch], ";" . ch)
    return true
}

; The character a held-back key event types, for the ; shortcuts only:
; letters, digits, < and >. "" for anything else.
RollChar(ev) {
    vk := ev[1]
    p  := ev[3]
    if (p != "" && p != "+")
        return ""                          ; Ctrl/Alt/Win involved
    shift := (p = "+")
    if (vk >= 0x41 && vk <= 0x5A) {        ; A-Z (Caps Lock flips the case)
        upper := (shift != GetKeyState("CapsLock", "T"))
        return upper ? Chr(vk) : StrLower(Chr(vk))
    }
    if (vk >= 0x30 && vk <= 0x39 && !shift)
        return Chr(vk)
    if (shift && vk = 0xBC)
        return "<"
    if (shift && vk = 0xBE)
        return ">"
    return ""
}

; One held-back key, pressed again exactly as it was: same key, same
; Shift/Ctrl/Alt/Win state. SendLevel 1 so this script's hotstrings see it.
ReplayHeldKey(ev) {
    SendLevel(1)
    SendEvent(ev[3] . "{vk" . Format("{:02X}", ev[1]) . "sc" . Format("{:03X}", ev[2]) . "}")
    SendLevel(0)
}

; "+" Shift, "^" Ctrl, "!" Alt, "#" Win, "" for any other key
ModChar(vk) {
    switch vk {
        case 0x10, 0xA0, 0xA1: return "+"
        case 0x11, 0xA2, 0xA3: return "^"
        case 0x12, 0xA4, 0xA5: return "!"
        case 0x5B, 0x5C:       return "#"
    }
    return ""
}

; Left/right-specific vk for a modifier (some reports use the generic one)
NormalizeModVk(vk, sc) {
    switch vk {
        case 0x10: return (sc = 0x36) ? 0xA1 : 0xA0
        case 0x11: return (sc & 0x100) ? 0xA3 : 0xA2
        case 0x12: return (sc & 0x100) ? 0xA5 : 0xA4
    }
    return vk
}

; Send prefix for the modifiers currently down, e.g. "+" or "^+"
ModPrefix(downMods) {
    p := ""
    for mvk in downMods {
        c := ModChar(mvk)
        if (c != "" && !InStr(p, c))
            p .= c
    }
    return p
}

; Types the key's character at SendLevel 1 so this script's own hotstrings
; (the ; ` = families and custom shortcuts) still see it.
;   prefix = "{Blind}" (default): with whatever modifiers are held now
;   prefix = "", "+", "^" ...: with exactly those modifiers
HoldKeyType(key, prefix := "{Blind}") {
    ; SendEvent, not Send: the default SendInput mode briefly removes the
    ; keyboard hook, so this script's own hotstrings would never see the key
    SendLevel(1)
    SendEvent(prefix . "{" . key . "}")
    SendLevel(0)
}

; Runs on every exit and reload, whatever the hold-key settings: a hold key
; or a sequence token ({key:^s}, {key:#l}) interrupted by a reload can leave
; any modifier logically down (a reload ends the running thread without its
; finally block). Every variant the user isn't physically holding is released.
ReleaseHoldModifiers(*) {
    for , m in ["LCtrl", "RCtrl", "LAlt", "RAlt", "LShift", "RShift", "LWin", "RWin"] {
        if (GetKeyState(m, "P"))
            continue                          ; really held - leave it alone
        if (InStr(m, "Alt") || InStr(m, "Win"))
            Send("{Blind}{vkE8}")             ; mask: a lone Alt/Win release won't open a menu or Start
        Send("{Blind}{" . m . " up}")
    }
}

;------------------------------------------------
; Save stats on exit so nothing is lost. Modifiers are released first
; (-1), so a slow stats save can't leave a key stuck down meanwhile.
OnExit((*) => SaveUsageStats())
OnExit(ReleaseHoldModifiers, -1)

;------------------------------------------------
; END OF SCRIPT
;------------------------------------------------
