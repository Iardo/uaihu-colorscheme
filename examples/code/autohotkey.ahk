; comment
/*
block comment
*/
#Requires AutoHotkey v2.0
#SingleInstance Force
#Include "lib\helpers.ahk"

MAX_COUNT := 10
global greeting := "Hello, `"world`"`n"
SetTitleMatchMode 2

class Animal {
    static count := 0
    name := ""

    __New(name, age := 0) {
        this.name := name
        this.age := age
        Animal.count++
    }

    Speak() => this.name " says hello " (this.age + 1)
}

Square(value) {
    return value * value
}

Process(items*) {
    total := 0
    for index, item in items {
        if (item > 2 && !(item = 4))
            total += Square(item)
        else if (item == 3 || item = "")
            break
        else
            continue
    }
    return total
}

^!n::Run "notepad.exe"
#c:: {
    if WinActive("ahk_exe chrome.exe") {
        Send "{Ctrl down}c{Ctrl up}"
        ToolTip "Copied: " A_Clipboard, 100, 100
        SetTimer () => ToolTip(), -1000
    }
}
:*:btw::by the way
+Esc::ExitApp

map := Map("key", "value", "other", 2.5)
numbers := [1, 2, 3, 4]
animal := Animal("Rex", 3)
hex := 0xFF
ratio := 3.14e-2

try {
    MsgBox animal.Speak() "`n" Process(numbers*), "Title", "OK Icon!"
    throw ValueError("bad")
} catch ValueError as err {
    MsgBox err.Message
} finally {
    FileAppend "done`n", "*"
}

Loop 3 {
    OutputDebug A_Index
}
