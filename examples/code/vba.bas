' comment
Rem old-style comment
Option Explicit

Private Const MAX_COUNT As Long = 10
Public Const GREETING As String = "Say ""hello"""

Public Enum Color
    Red = 1
    Green = 2
End Enum

Private Type Point
    X As Double
    Y As Double
End Type

Private counter As Long

Public Function Square(ByVal value As Long) As Long
    Square = value * value
End Function

Public Sub Process(ByRef items() As Variant, Optional ByVal verbose As Boolean = False)
    Dim index As Long
    Dim total As Long
    Dim text As String
    Dim ratio As Double
    Dim sheet As Worksheet
    Dim cell As Range
    Dim dict As Object

    Set dict = CreateObject("Scripting.Dictionary")
    Set sheet = ThisWorkbook.Sheets("Data")
    ratio = 3.14E-2
    text = "Total: " & CStr(total) & vbCrLf
    total = &HFF

    On Error GoTo ErrorHandler
    For index = LBound(items) To UBound(items) Step 2
        If items(index) > 2 And Not IsEmpty(items(index)) Then
            total = total + Square(items(index))
        ElseIf items(index) = 3 Or index = 0 Then
            Exit For
        Else
            Debug.Print index
        End If
    Next index

    For Each cell In sheet.Range("A1:A10")
        If cell.Value Is Nothing Then GoTo ContinueLoop
        dict(cell.Value) = True
ContinueLoop:
    Next cell

    Do While total > 0
        total = total - 50
    Loop

    Select Case total
        Case 0
            MsgBox "zero", vbInformation, "Title"
        Case 1 To 5
            MsgBox "small"
        Case Else
            MsgBox text
    End Select
    Exit Sub

ErrorHandler:
    MsgBox Err.Description
    Resume Next
End Sub
