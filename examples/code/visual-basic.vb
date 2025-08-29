' comment
''' <summary>XML doc comment</summary>
Imports System
Imports System.Collections.Generic
Imports System.Linq

Namespace Example

    Public Enum Color
        Red = 1
        Green
    End Enum

    Public Interface ISpeaker
        Function Speak() As String
    End Interface

    Public Structure Point
        Public X As Double
        Public Y As Double
    End Structure

    Public MustInherit Class Animal
        Implements ISpeaker

        Private Const MAX_COUNT As Integer = 10
        Private ReadOnly _name As String
        Public Property Age As Integer = 0

        Public Sub New(name As String)
            _name = name
        End Sub

        Public Overridable Function Speak() As String Implements ISpeaker.Speak
            Return $"{_name} says hello {Age + 1}"
        End Function

        Public Shared Function Square(value As Integer) As Integer
            Return value * value
        End Function
    End Class

    Module Program
        Async Function FetchValue(Optional input As String = Nothing) As Task(Of Integer)
            Dim numbers As New List(Of Integer) From {1, 2, 3, 4}
            Dim text As String = "Say ""hello"""
            Dim letter As Char = "a"c
            Dim ratio As Double = 3.14E-2
            Dim hex As Integer = &HFF
            Dim moment As Date = #1/15/2024#
            Dim counter As Integer = 0

            Try
                Dim evens = From n In numbers Where n Mod 2 = 0 Select n * n
                For Each item In evens
                    If item > 2 AndAlso input IsNot Nothing Then
                        Continue For
                    ElseIf item = 3 OrElse Not numbers.Any() Then
                        Exit For
                    End If
                Next
                For index As Integer = 0 To 10 Step 2
                    counter += Animal.Square(index)
                Next
                Do While counter > 0
                    counter -= 50
                Loop
                Await Task.Delay(100)
            Catch ex As InvalidOperationException When ex.Message <> ""
                Throw New ArgumentException("bad", ex)
            Finally
                Console.WriteLine(text & letter & ratio & hex & moment)
            End Try

            Select Case counter
                Case 0
                    Return -1
                Case 1 To 5
                    Return 5
                Case Else
                    Return counter
            End Select
        End Function
    End Module

End Namespace
