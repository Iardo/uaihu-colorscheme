-- comment
# comment
(* block
comment *)
use AppleScript version "2.4"
use scripting additions
use framework "Foundation"

property MAX_COUNT : 10
property greeting : "Hello, \"world\""

on square(value)
	return value * value
end square

on process(items, verbose)
	local total, text_value
	set total to 0
	set text_value to "Total: " & total & return
	repeat with index from 1 to count of items
		set current_item to item index of items
		if current_item > 2 and not (current_item is equal to 4) then
			set total to total + square(current_item)
		else if current_item = 3 or current_item is missing value then
			exit repeat
		else
			log current_item
		end if
	end repeat
	return {total:total, text:text_value, ratio:3.14e-2, flag:true}
end process

tell application "Finder"
	activate
	set folder_name to name of (front window's target as alias)
	if exists folder "Documents" of home then
		display dialog "Found " & folder_name buttons {"OK", "Cancel"} default button "OK"
	end if
end tell

tell application "System Events" to keystroke "a" using {command down, shift down}

try
	set result_value to process({1, 2, 3, 4}, false)
	repeat while (result_value's total) > 0
		set result_value's total to (result_value's total) - 50
	end repeat
on error error_message number error_number
	display notification error_message with title "Error " & error_number
end try

considering case
	if "A" is "a" then beep
end considering
