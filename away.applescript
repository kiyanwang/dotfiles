do shell script "caffeinate -is >/dev/null 2>&1 &"
tell application "Ghostty"
	activate
	repeat with sessionName in {"away-1", "away-2", "away-3"}
		set cfg to new surface configuration
		set initial working directory of cfg to "/Users/nadeemshabir/Development/mypholyo"
		set initial input of cfg to "clc --name " & sessionName & " --remote-control " & sessionName & linefeed
		new window with configuration cfg
	end repeat
end tell
