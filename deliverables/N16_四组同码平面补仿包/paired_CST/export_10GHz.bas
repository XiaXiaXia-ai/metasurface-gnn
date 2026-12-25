' Run after the corresponding planar project has finished solving.
Sub Main()
    Dim pathOut As String
    Dim it As Long, ip As Long, i As Long
    Dim a1, a2, a3, a4
    pathOut = InputBox("Absolute path to this case's flat_10GHz.txt (existing folder required):", "10 GHz / N16")
    If Len(Trim$(pathOut)) = 0 Then Exit Sub
    If Len(Dir$(pathOut)) > 0 Then
        MsgBox "Output exists. Choose a new filename."
        Exit Sub
    End If
    SelectTreeItem ("Farfields\farfield (f=10) [pw]")
    FarfieldPlot.Reset
    For it = 0 To 45
        For ip = 0 To 179
            FarfieldPlot.AddListEvaluationPoint it*2, ip*2, 0, "spherical", "frequency", 10000000000#
        Next ip
    Next it
    FarfieldPlot.CalculateList ""
    a1 = FarfieldPlot.GetList("Spherical linear theta abs")
    a2 = FarfieldPlot.GetList("Spherical linear theta phase")
    a3 = FarfieldPlot.GetList("Spherical linear phi abs")
    a4 = FarfieldPlot.GetList("Spherical linear phi phase")
    Open pathOut For Output As #1
    For it = 0 To 45
        For ip = 0 To 179
            i = it * 180 + ip
            Print #1, (it*2) & " " & (ip*2) & " " & a1(i) & " " & a2(i) & " " & a3(i) & " " & a4(i)
        Next ip
    Next it
    Close #1
End Sub
