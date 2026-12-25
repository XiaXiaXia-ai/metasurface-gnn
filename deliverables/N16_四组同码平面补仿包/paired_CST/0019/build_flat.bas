' Paired planar control, N16 / ID 0019. Geometry only; no solve, no export.
' Expected 64 bits: 0011001111111110000101011011010111100001001001010100101110011001
Sub Main()
    With Units
        .SetUnit "Length", "mm"
        .SetUnit "Frequency", "GHz"
        .SetUnit "Time", "ns"
    End With
    Solver.FrequencyRange "9", "11"

    With Material
        .Reset
        .Name "material1"
        .Folder ""
        .FrqType "all"
        .Type "Normal"
        .MaterialUnit "Frequency", "GHz"
        .MaterialUnit "Geometry", "mm"
        .MaterialUnit "Time", "ns"
        .Epsilon "2.65"
        .Mu "1"
        .Sigma "0.0"
        .TanD "0.0013"
        .TanDFreq "0.0"
        .TanDGiven "True"
        .TanDModel "ConstTanD"
        .Colour "0", "1", "1"
        .Create
    End With

    With Boundary
        .Xmin "expanded open"
        .Xmax "expanded open"
        .Ymin "expanded open"
        .Ymax "expanded open"
        .Zmin "expanded open"
        .Zmax "expanded open"
        .Xsymmetry "none"
        .Ysymmetry "none"
        .Zsymmetry "none"
        .MinimumDistanceType "Fraction"
        .MinimumDistancePerWavelengthNewMeshEngine "4"
        .MinimumDistanceReferenceFrequencyType "Center"
        .FrequencyForMinimumDistance "10"
    End With

    With Background
        .ResetBackground
        .Type "Normal"
        .Epsilon "1.0"
        .Mu "1.0"
        .XminSpace "15"
        .XmaxSpace "15"
        .YminSpace "15"
        .YmaxSpace "15"
        .ZminSpace "15"
        .ZmaxSpace "15"
    End With

    ' ---------------- substrate: flat control --------
    With Extrude
        .Reset
        .Name "substrate"
        .Component "Array"
        .Material "material1"
        .Mode "Pointlist"
        .Height "224.000000"
        .Origin "0", "-112.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-112.000000", "-1.500000"
        .LineTo "112.000000", "-1.500000"
        .LineTo "112.000000", "0.000000"
        .LineTo "-112.000000", "0.000000"
        .LineTo "-112.000000", "-1.500000"
        .Create
    End With

    ' ---------------- ground: 0 mm PEC sheet at offset -1.50 mm -------
    Curve.NewCurve "ground_curve"
    With Polygon3D
        .Reset
        .Name "ground_arc_a"
        .Curve "ground_curve"
        .Point "-112.000000", "-112.000000", "-1.500000"
        .Point "112.000000", "-112.000000", "-1.500000"
        .Create
    End With
    With Polygon3D
        .Reset
        .Name "ground_arc_b"
        .Curve "ground_curve"
        .Point "-112.000000", "112.000000", "-1.500000"
        .Point "112.000000", "112.000000", "-1.500000"
        .Create
    End With
    With LoftCurves
        .Reset
        .Name "ground"
        .Component "Array"
        .Material "PEC"
        .Solid "False"
        .MinimizeTwist "True"
        .AddCurve "ground_curve:ground_arc_a"
        .AddCurve "ground_curve:ground_arc_b"
        .Create
    End With

    ' ---------------- 256 patches (flat discs, matched thickness) --------
    ' ---- patch_00_00 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_00_00"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-111.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-111.000000", "0.180000"
        .LineTo "-99.000000", "0.180000"
        .LineTo "-99.000000", "-0.020000"
        .LineTo "-111.000000", "-0.020000"
        .LineTo "-111.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-105.000000", "-105.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_00_00", "Array:tmp_cut"
    ' ---- patch_00_01 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_00_01"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-97.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-111.000000", "0.180000"
        .LineTo "-99.000000", "0.180000"
        .LineTo "-99.000000", "-0.020000"
        .LineTo "-111.000000", "-0.020000"
        .LineTo "-111.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-105.000000", "-91.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_00_01", "Array:tmp_cut"
    ' ---- patch_00_02 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_00_02"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-83.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-111.000000", "0.180000"
        .LineTo "-99.000000", "0.180000"
        .LineTo "-99.000000", "-0.020000"
        .LineTo "-111.000000", "-0.020000"
        .LineTo "-111.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-105.000000", "-77.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_00_02", "Array:tmp_cut"
    ' ---- patch_00_03 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_00_03"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-69.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-111.000000", "0.180000"
        .LineTo "-99.000000", "0.180000"
        .LineTo "-99.000000", "-0.020000"
        .LineTo "-111.000000", "-0.020000"
        .LineTo "-111.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-105.000000", "-63.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_00_03", "Array:tmp_cut"
    ' ---- patch_00_04 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_00_04"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-54.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-110.200000", "0.180000"
        .LineTo "-99.800000", "0.180000"
        .LineTo "-99.800000", "-0.020000"
        .LineTo "-110.200000", "-0.020000"
        .LineTo "-110.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-105.000000", "-49.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_00_04", "Array:tmp_cut"
    ' ---- patch_00_05 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_00_05"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-40.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-110.200000", "0.180000"
        .LineTo "-99.800000", "0.180000"
        .LineTo "-99.800000", "-0.020000"
        .LineTo "-110.200000", "-0.020000"
        .LineTo "-110.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-105.000000", "-35.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_00_05", "Array:tmp_cut"
    ' ---- patch_00_06 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_00_06"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-26.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-110.200000", "0.180000"
        .LineTo "-99.800000", "0.180000"
        .LineTo "-99.800000", "-0.020000"
        .LineTo "-110.200000", "-0.020000"
        .LineTo "-110.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-105.000000", "-21.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_00_06", "Array:tmp_cut"
    ' ---- patch_00_07 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_00_07"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-12.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-110.200000", "0.180000"
        .LineTo "-99.800000", "0.180000"
        .LineTo "-99.800000", "-0.020000"
        .LineTo "-110.200000", "-0.020000"
        .LineTo "-110.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-105.000000", "-7.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_00_07", "Array:tmp_cut"
    ' ---- patch_00_08 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_00_08"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "1.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-111.000000", "0.180000"
        .LineTo "-99.000000", "0.180000"
        .LineTo "-99.000000", "-0.020000"
        .LineTo "-111.000000", "-0.020000"
        .LineTo "-111.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-105.000000", "7.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_00_08", "Array:tmp_cut"
    ' ---- patch_00_09 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_00_09"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "15.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-111.000000", "0.180000"
        .LineTo "-99.000000", "0.180000"
        .LineTo "-99.000000", "-0.020000"
        .LineTo "-111.000000", "-0.020000"
        .LineTo "-111.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-105.000000", "21.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_00_09", "Array:tmp_cut"
    ' ---- patch_00_10 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_00_10"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "29.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-111.000000", "0.180000"
        .LineTo "-99.000000", "0.180000"
        .LineTo "-99.000000", "-0.020000"
        .LineTo "-111.000000", "-0.020000"
        .LineTo "-111.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-105.000000", "35.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_00_10", "Array:tmp_cut"
    ' ---- patch_00_11 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_00_11"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "43.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-111.000000", "0.180000"
        .LineTo "-99.000000", "0.180000"
        .LineTo "-99.000000", "-0.020000"
        .LineTo "-111.000000", "-0.020000"
        .LineTo "-111.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-105.000000", "49.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_00_11", "Array:tmp_cut"
    ' ---- patch_00_12 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_00_12"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "57.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-110.200000", "0.180000"
        .LineTo "-99.800000", "0.180000"
        .LineTo "-99.800000", "-0.020000"
        .LineTo "-110.200000", "-0.020000"
        .LineTo "-110.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-105.000000", "63.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_00_12", "Array:tmp_cut"
    ' ---- patch_00_13 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_00_13"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "71.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-110.200000", "0.180000"
        .LineTo "-99.800000", "0.180000"
        .LineTo "-99.800000", "-0.020000"
        .LineTo "-110.200000", "-0.020000"
        .LineTo "-110.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-105.000000", "77.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_00_13", "Array:tmp_cut"
    ' ---- patch_00_14 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_00_14"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "85.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-110.200000", "0.180000"
        .LineTo "-99.800000", "0.180000"
        .LineTo "-99.800000", "-0.020000"
        .LineTo "-110.200000", "-0.020000"
        .LineTo "-110.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-105.000000", "91.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_00_14", "Array:tmp_cut"
    ' ---- patch_00_15 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_00_15"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "99.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-110.200000", "0.180000"
        .LineTo "-99.800000", "0.180000"
        .LineTo "-99.800000", "-0.020000"
        .LineTo "-110.200000", "-0.020000"
        .LineTo "-110.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-105.000000", "105.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_00_15", "Array:tmp_cut"
    ' ---- patch_01_00 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_01_00"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-111.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-97.000000", "0.180000"
        .LineTo "-85.000000", "0.180000"
        .LineTo "-85.000000", "-0.020000"
        .LineTo "-97.000000", "-0.020000"
        .LineTo "-97.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-91.000000", "-105.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_01_00", "Array:tmp_cut"
    ' ---- patch_01_01 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_01_01"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-97.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-97.000000", "0.180000"
        .LineTo "-85.000000", "0.180000"
        .LineTo "-85.000000", "-0.020000"
        .LineTo "-97.000000", "-0.020000"
        .LineTo "-97.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-91.000000", "-91.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_01_01", "Array:tmp_cut"
    ' ---- patch_01_02 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_01_02"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-83.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-97.000000", "0.180000"
        .LineTo "-85.000000", "0.180000"
        .LineTo "-85.000000", "-0.020000"
        .LineTo "-97.000000", "-0.020000"
        .LineTo "-97.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-91.000000", "-77.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_01_02", "Array:tmp_cut"
    ' ---- patch_01_03 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_01_03"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-69.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-97.000000", "0.180000"
        .LineTo "-85.000000", "0.180000"
        .LineTo "-85.000000", "-0.020000"
        .LineTo "-97.000000", "-0.020000"
        .LineTo "-97.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-91.000000", "-63.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_01_03", "Array:tmp_cut"
    ' ---- patch_01_04 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_01_04"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-54.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-96.200000", "0.180000"
        .LineTo "-85.800000", "0.180000"
        .LineTo "-85.800000", "-0.020000"
        .LineTo "-96.200000", "-0.020000"
        .LineTo "-96.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-91.000000", "-49.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_01_04", "Array:tmp_cut"
    ' ---- patch_01_05 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_01_05"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-40.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-96.200000", "0.180000"
        .LineTo "-85.800000", "0.180000"
        .LineTo "-85.800000", "-0.020000"
        .LineTo "-96.200000", "-0.020000"
        .LineTo "-96.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-91.000000", "-35.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_01_05", "Array:tmp_cut"
    ' ---- patch_01_06 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_01_06"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-26.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-96.200000", "0.180000"
        .LineTo "-85.800000", "0.180000"
        .LineTo "-85.800000", "-0.020000"
        .LineTo "-96.200000", "-0.020000"
        .LineTo "-96.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-91.000000", "-21.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_01_06", "Array:tmp_cut"
    ' ---- patch_01_07 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_01_07"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-12.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-96.200000", "0.180000"
        .LineTo "-85.800000", "0.180000"
        .LineTo "-85.800000", "-0.020000"
        .LineTo "-96.200000", "-0.020000"
        .LineTo "-96.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-91.000000", "-7.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_01_07", "Array:tmp_cut"
    ' ---- patch_01_08 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_01_08"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "1.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-97.000000", "0.180000"
        .LineTo "-85.000000", "0.180000"
        .LineTo "-85.000000", "-0.020000"
        .LineTo "-97.000000", "-0.020000"
        .LineTo "-97.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-91.000000", "7.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_01_08", "Array:tmp_cut"
    ' ---- patch_01_09 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_01_09"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "15.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-97.000000", "0.180000"
        .LineTo "-85.000000", "0.180000"
        .LineTo "-85.000000", "-0.020000"
        .LineTo "-97.000000", "-0.020000"
        .LineTo "-97.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-91.000000", "21.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_01_09", "Array:tmp_cut"
    ' ---- patch_01_10 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_01_10"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "29.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-97.000000", "0.180000"
        .LineTo "-85.000000", "0.180000"
        .LineTo "-85.000000", "-0.020000"
        .LineTo "-97.000000", "-0.020000"
        .LineTo "-97.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-91.000000", "35.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_01_10", "Array:tmp_cut"
    ' ---- patch_01_11 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_01_11"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "43.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-97.000000", "0.180000"
        .LineTo "-85.000000", "0.180000"
        .LineTo "-85.000000", "-0.020000"
        .LineTo "-97.000000", "-0.020000"
        .LineTo "-97.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-91.000000", "49.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_01_11", "Array:tmp_cut"
    ' ---- patch_01_12 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_01_12"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "57.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-96.200000", "0.180000"
        .LineTo "-85.800000", "0.180000"
        .LineTo "-85.800000", "-0.020000"
        .LineTo "-96.200000", "-0.020000"
        .LineTo "-96.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-91.000000", "63.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_01_12", "Array:tmp_cut"
    ' ---- patch_01_13 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_01_13"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "71.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-96.200000", "0.180000"
        .LineTo "-85.800000", "0.180000"
        .LineTo "-85.800000", "-0.020000"
        .LineTo "-96.200000", "-0.020000"
        .LineTo "-96.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-91.000000", "77.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_01_13", "Array:tmp_cut"
    ' ---- patch_01_14 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_01_14"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "85.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-96.200000", "0.180000"
        .LineTo "-85.800000", "0.180000"
        .LineTo "-85.800000", "-0.020000"
        .LineTo "-96.200000", "-0.020000"
        .LineTo "-96.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-91.000000", "91.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_01_14", "Array:tmp_cut"
    ' ---- patch_01_15 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_01_15"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "99.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-96.200000", "0.180000"
        .LineTo "-85.800000", "0.180000"
        .LineTo "-85.800000", "-0.020000"
        .LineTo "-96.200000", "-0.020000"
        .LineTo "-96.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-91.000000", "105.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_01_15", "Array:tmp_cut"
    ' ---- patch_02_00 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_02_00"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-110.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-82.200000", "0.180000"
        .LineTo "-71.800000", "0.180000"
        .LineTo "-71.800000", "-0.020000"
        .LineTo "-82.200000", "-0.020000"
        .LineTo "-82.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-77.000000", "-105.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_02_00", "Array:tmp_cut"
    ' ---- patch_02_01 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_02_01"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-96.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-82.200000", "0.180000"
        .LineTo "-71.800000", "0.180000"
        .LineTo "-71.800000", "-0.020000"
        .LineTo "-82.200000", "-0.020000"
        .LineTo "-82.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-77.000000", "-91.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_02_01", "Array:tmp_cut"
    ' ---- patch_02_02 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_02_02"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-82.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-82.200000", "0.180000"
        .LineTo "-71.800000", "0.180000"
        .LineTo "-71.800000", "-0.020000"
        .LineTo "-82.200000", "-0.020000"
        .LineTo "-82.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-77.000000", "-77.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_02_02", "Array:tmp_cut"
    ' ---- patch_02_03 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_02_03"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-68.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-82.200000", "0.180000"
        .LineTo "-71.800000", "0.180000"
        .LineTo "-71.800000", "-0.020000"
        .LineTo "-82.200000", "-0.020000"
        .LineTo "-82.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-77.000000", "-63.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_02_03", "Array:tmp_cut"
    ' ---- patch_02_04 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_02_04"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-54.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-82.200000", "0.180000"
        .LineTo "-71.800000", "0.180000"
        .LineTo "-71.800000", "-0.020000"
        .LineTo "-82.200000", "-0.020000"
        .LineTo "-82.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-77.000000", "-49.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_02_04", "Array:tmp_cut"
    ' ---- patch_02_05 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_02_05"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-40.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-82.200000", "0.180000"
        .LineTo "-71.800000", "0.180000"
        .LineTo "-71.800000", "-0.020000"
        .LineTo "-82.200000", "-0.020000"
        .LineTo "-82.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-77.000000", "-35.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_02_05", "Array:tmp_cut"
    ' ---- patch_02_06 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_02_06"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-26.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-82.200000", "0.180000"
        .LineTo "-71.800000", "0.180000"
        .LineTo "-71.800000", "-0.020000"
        .LineTo "-82.200000", "-0.020000"
        .LineTo "-82.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-77.000000", "-21.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_02_06", "Array:tmp_cut"
    ' ---- patch_02_07 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_02_07"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-12.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-82.200000", "0.180000"
        .LineTo "-71.800000", "0.180000"
        .LineTo "-71.800000", "-0.020000"
        .LineTo "-82.200000", "-0.020000"
        .LineTo "-82.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-77.000000", "-7.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_02_07", "Array:tmp_cut"
    ' ---- patch_02_08 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_02_08"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "1.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-82.200000", "0.180000"
        .LineTo "-71.800000", "0.180000"
        .LineTo "-71.800000", "-0.020000"
        .LineTo "-82.200000", "-0.020000"
        .LineTo "-82.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-77.000000", "7.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_02_08", "Array:tmp_cut"
    ' ---- patch_02_09 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_02_09"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "15.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-82.200000", "0.180000"
        .LineTo "-71.800000", "0.180000"
        .LineTo "-71.800000", "-0.020000"
        .LineTo "-82.200000", "-0.020000"
        .LineTo "-82.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-77.000000", "21.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_02_09", "Array:tmp_cut"
    ' ---- patch_02_10 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_02_10"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "29.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-82.200000", "0.180000"
        .LineTo "-71.800000", "0.180000"
        .LineTo "-71.800000", "-0.020000"
        .LineTo "-82.200000", "-0.020000"
        .LineTo "-82.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-77.000000", "35.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_02_10", "Array:tmp_cut"
    ' ---- patch_02_11 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_02_11"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "43.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-82.200000", "0.180000"
        .LineTo "-71.800000", "0.180000"
        .LineTo "-71.800000", "-0.020000"
        .LineTo "-82.200000", "-0.020000"
        .LineTo "-82.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-77.000000", "49.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_02_11", "Array:tmp_cut"
    ' ---- patch_02_12 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_02_12"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "57.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-82.200000", "0.180000"
        .LineTo "-71.800000", "0.180000"
        .LineTo "-71.800000", "-0.020000"
        .LineTo "-82.200000", "-0.020000"
        .LineTo "-82.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-77.000000", "63.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_02_12", "Array:tmp_cut"
    ' ---- patch_02_13 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_02_13"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "71.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-82.200000", "0.180000"
        .LineTo "-71.800000", "0.180000"
        .LineTo "-71.800000", "-0.020000"
        .LineTo "-82.200000", "-0.020000"
        .LineTo "-82.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-77.000000", "77.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_02_13", "Array:tmp_cut"
    ' ---- patch_02_14 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_02_14"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "85.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-83.000000", "0.180000"
        .LineTo "-71.000000", "0.180000"
        .LineTo "-71.000000", "-0.020000"
        .LineTo "-83.000000", "-0.020000"
        .LineTo "-83.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-77.000000", "91.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_02_14", "Array:tmp_cut"
    ' ---- patch_02_15 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_02_15"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "99.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-83.000000", "0.180000"
        .LineTo "-71.000000", "0.180000"
        .LineTo "-71.000000", "-0.020000"
        .LineTo "-83.000000", "-0.020000"
        .LineTo "-83.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-77.000000", "105.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_02_15", "Array:tmp_cut"
    ' ---- patch_03_00 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_03_00"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-110.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-68.200000", "0.180000"
        .LineTo "-57.800000", "0.180000"
        .LineTo "-57.800000", "-0.020000"
        .LineTo "-68.200000", "-0.020000"
        .LineTo "-68.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-63.000000", "-105.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_03_00", "Array:tmp_cut"
    ' ---- patch_03_01 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_03_01"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-96.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-68.200000", "0.180000"
        .LineTo "-57.800000", "0.180000"
        .LineTo "-57.800000", "-0.020000"
        .LineTo "-68.200000", "-0.020000"
        .LineTo "-68.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-63.000000", "-91.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_03_01", "Array:tmp_cut"
    ' ---- patch_03_02 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_03_02"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-82.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-68.200000", "0.180000"
        .LineTo "-57.800000", "0.180000"
        .LineTo "-57.800000", "-0.020000"
        .LineTo "-68.200000", "-0.020000"
        .LineTo "-68.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-63.000000", "-77.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_03_02", "Array:tmp_cut"
    ' ---- patch_03_03 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_03_03"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-68.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-68.200000", "0.180000"
        .LineTo "-57.800000", "0.180000"
        .LineTo "-57.800000", "-0.020000"
        .LineTo "-68.200000", "-0.020000"
        .LineTo "-68.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-63.000000", "-63.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_03_03", "Array:tmp_cut"
    ' ---- patch_03_04 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_03_04"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-54.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-68.200000", "0.180000"
        .LineTo "-57.800000", "0.180000"
        .LineTo "-57.800000", "-0.020000"
        .LineTo "-68.200000", "-0.020000"
        .LineTo "-68.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-63.000000", "-49.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_03_04", "Array:tmp_cut"
    ' ---- patch_03_05 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_03_05"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-40.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-68.200000", "0.180000"
        .LineTo "-57.800000", "0.180000"
        .LineTo "-57.800000", "-0.020000"
        .LineTo "-68.200000", "-0.020000"
        .LineTo "-68.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-63.000000", "-35.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_03_05", "Array:tmp_cut"
    ' ---- patch_03_06 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_03_06"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-26.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-68.200000", "0.180000"
        .LineTo "-57.800000", "0.180000"
        .LineTo "-57.800000", "-0.020000"
        .LineTo "-68.200000", "-0.020000"
        .LineTo "-68.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-63.000000", "-21.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_03_06", "Array:tmp_cut"
    ' ---- patch_03_07 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_03_07"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-12.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-68.200000", "0.180000"
        .LineTo "-57.800000", "0.180000"
        .LineTo "-57.800000", "-0.020000"
        .LineTo "-68.200000", "-0.020000"
        .LineTo "-68.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-63.000000", "-7.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_03_07", "Array:tmp_cut"
    ' ---- patch_03_08 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_03_08"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "1.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-68.200000", "0.180000"
        .LineTo "-57.800000", "0.180000"
        .LineTo "-57.800000", "-0.020000"
        .LineTo "-68.200000", "-0.020000"
        .LineTo "-68.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-63.000000", "7.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_03_08", "Array:tmp_cut"
    ' ---- patch_03_09 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_03_09"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "15.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-68.200000", "0.180000"
        .LineTo "-57.800000", "0.180000"
        .LineTo "-57.800000", "-0.020000"
        .LineTo "-68.200000", "-0.020000"
        .LineTo "-68.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-63.000000", "21.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_03_09", "Array:tmp_cut"
    ' ---- patch_03_10 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_03_10"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "29.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-68.200000", "0.180000"
        .LineTo "-57.800000", "0.180000"
        .LineTo "-57.800000", "-0.020000"
        .LineTo "-68.200000", "-0.020000"
        .LineTo "-68.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-63.000000", "35.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_03_10", "Array:tmp_cut"
    ' ---- patch_03_11 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_03_11"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "43.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-68.200000", "0.180000"
        .LineTo "-57.800000", "0.180000"
        .LineTo "-57.800000", "-0.020000"
        .LineTo "-68.200000", "-0.020000"
        .LineTo "-68.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-63.000000", "49.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_03_11", "Array:tmp_cut"
    ' ---- patch_03_12 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_03_12"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "57.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-68.200000", "0.180000"
        .LineTo "-57.800000", "0.180000"
        .LineTo "-57.800000", "-0.020000"
        .LineTo "-68.200000", "-0.020000"
        .LineTo "-68.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-63.000000", "63.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_03_12", "Array:tmp_cut"
    ' ---- patch_03_13 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_03_13"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "71.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-68.200000", "0.180000"
        .LineTo "-57.800000", "0.180000"
        .LineTo "-57.800000", "-0.020000"
        .LineTo "-68.200000", "-0.020000"
        .LineTo "-68.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-63.000000", "77.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_03_13", "Array:tmp_cut"
    ' ---- patch_03_14 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_03_14"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "85.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-69.000000", "0.180000"
        .LineTo "-57.000000", "0.180000"
        .LineTo "-57.000000", "-0.020000"
        .LineTo "-69.000000", "-0.020000"
        .LineTo "-69.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-63.000000", "91.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_03_14", "Array:tmp_cut"
    ' ---- patch_03_15 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_03_15"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "99.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-69.000000", "0.180000"
        .LineTo "-57.000000", "0.180000"
        .LineTo "-57.000000", "-0.020000"
        .LineTo "-69.000000", "-0.020000"
        .LineTo "-69.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-63.000000", "105.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_03_15", "Array:tmp_cut"
    ' ---- patch_04_00 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_04_00"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-111.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-55.000000", "0.180000"
        .LineTo "-43.000000", "0.180000"
        .LineTo "-43.000000", "-0.020000"
        .LineTo "-55.000000", "-0.020000"
        .LineTo "-55.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-49.000000", "-105.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_04_00", "Array:tmp_cut"
    ' ---- patch_04_01 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_04_01"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-97.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-55.000000", "0.180000"
        .LineTo "-43.000000", "0.180000"
        .LineTo "-43.000000", "-0.020000"
        .LineTo "-55.000000", "-0.020000"
        .LineTo "-55.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-49.000000", "-91.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_04_01", "Array:tmp_cut"
    ' ---- patch_04_02 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_04_02"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-83.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-55.000000", "0.180000"
        .LineTo "-43.000000", "0.180000"
        .LineTo "-43.000000", "-0.020000"
        .LineTo "-55.000000", "-0.020000"
        .LineTo "-55.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-49.000000", "-77.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_04_02", "Array:tmp_cut"
    ' ---- patch_04_03 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_04_03"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-69.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-55.000000", "0.180000"
        .LineTo "-43.000000", "0.180000"
        .LineTo "-43.000000", "-0.020000"
        .LineTo "-55.000000", "-0.020000"
        .LineTo "-55.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-49.000000", "-63.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_04_03", "Array:tmp_cut"
    ' ---- patch_04_04 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_04_04"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-55.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-55.000000", "0.180000"
        .LineTo "-43.000000", "0.180000"
        .LineTo "-43.000000", "-0.020000"
        .LineTo "-55.000000", "-0.020000"
        .LineTo "-55.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-49.000000", "-49.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_04_04", "Array:tmp_cut"
    ' ---- patch_04_05 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_04_05"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-41.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-55.000000", "0.180000"
        .LineTo "-43.000000", "0.180000"
        .LineTo "-43.000000", "-0.020000"
        .LineTo "-55.000000", "-0.020000"
        .LineTo "-55.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-49.000000", "-35.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_04_05", "Array:tmp_cut"
    ' ---- patch_04_06 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_04_06"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-26.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-54.200000", "0.180000"
        .LineTo "-43.800000", "0.180000"
        .LineTo "-43.800000", "-0.020000"
        .LineTo "-54.200000", "-0.020000"
        .LineTo "-54.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-49.000000", "-21.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_04_06", "Array:tmp_cut"
    ' ---- patch_04_07 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_04_07"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-12.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-54.200000", "0.180000"
        .LineTo "-43.800000", "0.180000"
        .LineTo "-43.800000", "-0.020000"
        .LineTo "-54.200000", "-0.020000"
        .LineTo "-54.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-49.000000", "-7.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_04_07", "Array:tmp_cut"
    ' ---- patch_04_08 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_04_08"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "1.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-55.000000", "0.180000"
        .LineTo "-43.000000", "0.180000"
        .LineTo "-43.000000", "-0.020000"
        .LineTo "-55.000000", "-0.020000"
        .LineTo "-55.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-49.000000", "7.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_04_08", "Array:tmp_cut"
    ' ---- patch_04_09 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_04_09"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "15.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-55.000000", "0.180000"
        .LineTo "-43.000000", "0.180000"
        .LineTo "-43.000000", "-0.020000"
        .LineTo "-55.000000", "-0.020000"
        .LineTo "-55.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-49.000000", "21.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_04_09", "Array:tmp_cut"
    ' ---- patch_04_10 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_04_10"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "29.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-54.200000", "0.180000"
        .LineTo "-43.800000", "0.180000"
        .LineTo "-43.800000", "-0.020000"
        .LineTo "-54.200000", "-0.020000"
        .LineTo "-54.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-49.000000", "35.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_04_10", "Array:tmp_cut"
    ' ---- patch_04_11 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_04_11"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "43.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-54.200000", "0.180000"
        .LineTo "-43.800000", "0.180000"
        .LineTo "-43.800000", "-0.020000"
        .LineTo "-54.200000", "-0.020000"
        .LineTo "-54.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-49.000000", "49.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_04_11", "Array:tmp_cut"
    ' ---- patch_04_12 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_04_12"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "57.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-55.000000", "0.180000"
        .LineTo "-43.000000", "0.180000"
        .LineTo "-43.000000", "-0.020000"
        .LineTo "-55.000000", "-0.020000"
        .LineTo "-55.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-49.000000", "63.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_04_12", "Array:tmp_cut"
    ' ---- patch_04_13 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_04_13"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "71.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-55.000000", "0.180000"
        .LineTo "-43.000000", "0.180000"
        .LineTo "-43.000000", "-0.020000"
        .LineTo "-55.000000", "-0.020000"
        .LineTo "-55.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-49.000000", "77.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_04_13", "Array:tmp_cut"
    ' ---- patch_04_14 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_04_14"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "85.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-54.200000", "0.180000"
        .LineTo "-43.800000", "0.180000"
        .LineTo "-43.800000", "-0.020000"
        .LineTo "-54.200000", "-0.020000"
        .LineTo "-54.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-49.000000", "91.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_04_14", "Array:tmp_cut"
    ' ---- patch_04_15 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_04_15"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "99.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-54.200000", "0.180000"
        .LineTo "-43.800000", "0.180000"
        .LineTo "-43.800000", "-0.020000"
        .LineTo "-54.200000", "-0.020000"
        .LineTo "-54.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-49.000000", "105.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_04_15", "Array:tmp_cut"
    ' ---- patch_05_00 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_05_00"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-111.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-41.000000", "0.180000"
        .LineTo "-29.000000", "0.180000"
        .LineTo "-29.000000", "-0.020000"
        .LineTo "-41.000000", "-0.020000"
        .LineTo "-41.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-35.000000", "-105.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_05_00", "Array:tmp_cut"
    ' ---- patch_05_01 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_05_01"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-97.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-41.000000", "0.180000"
        .LineTo "-29.000000", "0.180000"
        .LineTo "-29.000000", "-0.020000"
        .LineTo "-41.000000", "-0.020000"
        .LineTo "-41.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-35.000000", "-91.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_05_01", "Array:tmp_cut"
    ' ---- patch_05_02 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_05_02"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-83.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-41.000000", "0.180000"
        .LineTo "-29.000000", "0.180000"
        .LineTo "-29.000000", "-0.020000"
        .LineTo "-41.000000", "-0.020000"
        .LineTo "-41.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-35.000000", "-77.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_05_02", "Array:tmp_cut"
    ' ---- patch_05_03 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_05_03"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-69.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-41.000000", "0.180000"
        .LineTo "-29.000000", "0.180000"
        .LineTo "-29.000000", "-0.020000"
        .LineTo "-41.000000", "-0.020000"
        .LineTo "-41.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-35.000000", "-63.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_05_03", "Array:tmp_cut"
    ' ---- patch_05_04 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_05_04"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-55.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-41.000000", "0.180000"
        .LineTo "-29.000000", "0.180000"
        .LineTo "-29.000000", "-0.020000"
        .LineTo "-41.000000", "-0.020000"
        .LineTo "-41.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-35.000000", "-49.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_05_04", "Array:tmp_cut"
    ' ---- patch_05_05 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_05_05"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-41.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-41.000000", "0.180000"
        .LineTo "-29.000000", "0.180000"
        .LineTo "-29.000000", "-0.020000"
        .LineTo "-41.000000", "-0.020000"
        .LineTo "-41.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-35.000000", "-35.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_05_05", "Array:tmp_cut"
    ' ---- patch_05_06 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_05_06"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-26.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-40.200000", "0.180000"
        .LineTo "-29.800000", "0.180000"
        .LineTo "-29.800000", "-0.020000"
        .LineTo "-40.200000", "-0.020000"
        .LineTo "-40.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-35.000000", "-21.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_05_06", "Array:tmp_cut"
    ' ---- patch_05_07 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_05_07"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-12.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-40.200000", "0.180000"
        .LineTo "-29.800000", "0.180000"
        .LineTo "-29.800000", "-0.020000"
        .LineTo "-40.200000", "-0.020000"
        .LineTo "-40.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-35.000000", "-7.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_05_07", "Array:tmp_cut"
    ' ---- patch_05_08 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_05_08"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "1.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-41.000000", "0.180000"
        .LineTo "-29.000000", "0.180000"
        .LineTo "-29.000000", "-0.020000"
        .LineTo "-41.000000", "-0.020000"
        .LineTo "-41.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-35.000000", "7.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_05_08", "Array:tmp_cut"
    ' ---- patch_05_09 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_05_09"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "15.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-41.000000", "0.180000"
        .LineTo "-29.000000", "0.180000"
        .LineTo "-29.000000", "-0.020000"
        .LineTo "-41.000000", "-0.020000"
        .LineTo "-41.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-35.000000", "21.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_05_09", "Array:tmp_cut"
    ' ---- patch_05_10 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_05_10"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "29.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-40.200000", "0.180000"
        .LineTo "-29.800000", "0.180000"
        .LineTo "-29.800000", "-0.020000"
        .LineTo "-40.200000", "-0.020000"
        .LineTo "-40.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-35.000000", "35.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_05_10", "Array:tmp_cut"
    ' ---- patch_05_11 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_05_11"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "43.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-40.200000", "0.180000"
        .LineTo "-29.800000", "0.180000"
        .LineTo "-29.800000", "-0.020000"
        .LineTo "-40.200000", "-0.020000"
        .LineTo "-40.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-35.000000", "49.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_05_11", "Array:tmp_cut"
    ' ---- patch_05_12 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_05_12"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "57.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-41.000000", "0.180000"
        .LineTo "-29.000000", "0.180000"
        .LineTo "-29.000000", "-0.020000"
        .LineTo "-41.000000", "-0.020000"
        .LineTo "-41.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-35.000000", "63.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_05_12", "Array:tmp_cut"
    ' ---- patch_05_13 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_05_13"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "71.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-41.000000", "0.180000"
        .LineTo "-29.000000", "0.180000"
        .LineTo "-29.000000", "-0.020000"
        .LineTo "-41.000000", "-0.020000"
        .LineTo "-41.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-35.000000", "77.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_05_13", "Array:tmp_cut"
    ' ---- patch_05_14 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_05_14"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "85.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-40.200000", "0.180000"
        .LineTo "-29.800000", "0.180000"
        .LineTo "-29.800000", "-0.020000"
        .LineTo "-40.200000", "-0.020000"
        .LineTo "-40.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-35.000000", "91.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_05_14", "Array:tmp_cut"
    ' ---- patch_05_15 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_05_15"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "99.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-40.200000", "0.180000"
        .LineTo "-29.800000", "0.180000"
        .LineTo "-29.800000", "-0.020000"
        .LineTo "-40.200000", "-0.020000"
        .LineTo "-40.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-35.000000", "105.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_05_15", "Array:tmp_cut"
    ' ---- patch_06_00 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_06_00"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-110.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-26.200000", "0.180000"
        .LineTo "-15.800000", "0.180000"
        .LineTo "-15.800000", "-0.020000"
        .LineTo "-26.200000", "-0.020000"
        .LineTo "-26.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-21.000000", "-105.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_06_00", "Array:tmp_cut"
    ' ---- patch_06_01 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_06_01"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-96.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-26.200000", "0.180000"
        .LineTo "-15.800000", "0.180000"
        .LineTo "-15.800000", "-0.020000"
        .LineTo "-26.200000", "-0.020000"
        .LineTo "-26.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-21.000000", "-91.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_06_01", "Array:tmp_cut"
    ' ---- patch_06_02 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_06_02"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-83.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-27.000000", "0.180000"
        .LineTo "-15.000000", "0.180000"
        .LineTo "-15.000000", "-0.020000"
        .LineTo "-27.000000", "-0.020000"
        .LineTo "-27.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-21.000000", "-77.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_06_02", "Array:tmp_cut"
    ' ---- patch_06_03 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_06_03"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-69.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-27.000000", "0.180000"
        .LineTo "-15.000000", "0.180000"
        .LineTo "-15.000000", "-0.020000"
        .LineTo "-27.000000", "-0.020000"
        .LineTo "-27.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-21.000000", "-63.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_06_03", "Array:tmp_cut"
    ' ---- patch_06_04 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_06_04"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-54.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-26.200000", "0.180000"
        .LineTo "-15.800000", "0.180000"
        .LineTo "-15.800000", "-0.020000"
        .LineTo "-26.200000", "-0.020000"
        .LineTo "-26.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-21.000000", "-49.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_06_04", "Array:tmp_cut"
    ' ---- patch_06_05 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_06_05"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-40.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-26.200000", "0.180000"
        .LineTo "-15.800000", "0.180000"
        .LineTo "-15.800000", "-0.020000"
        .LineTo "-26.200000", "-0.020000"
        .LineTo "-26.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-21.000000", "-35.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_06_05", "Array:tmp_cut"
    ' ---- patch_06_06 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_06_06"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-26.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-26.200000", "0.180000"
        .LineTo "-15.800000", "0.180000"
        .LineTo "-15.800000", "-0.020000"
        .LineTo "-26.200000", "-0.020000"
        .LineTo "-26.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-21.000000", "-21.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_06_06", "Array:tmp_cut"
    ' ---- patch_06_07 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_06_07"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-12.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-26.200000", "0.180000"
        .LineTo "-15.800000", "0.180000"
        .LineTo "-15.800000", "-0.020000"
        .LineTo "-26.200000", "-0.020000"
        .LineTo "-26.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-21.000000", "-7.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_06_07", "Array:tmp_cut"
    ' ---- patch_06_08 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_06_08"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "1.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-27.000000", "0.180000"
        .LineTo "-15.000000", "0.180000"
        .LineTo "-15.000000", "-0.020000"
        .LineTo "-27.000000", "-0.020000"
        .LineTo "-27.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-21.000000", "7.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_06_08", "Array:tmp_cut"
    ' ---- patch_06_09 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_06_09"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "15.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-27.000000", "0.180000"
        .LineTo "-15.000000", "0.180000"
        .LineTo "-15.000000", "-0.020000"
        .LineTo "-27.000000", "-0.020000"
        .LineTo "-27.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-21.000000", "21.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_06_09", "Array:tmp_cut"
    ' ---- patch_06_10 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_06_10"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "29.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-26.200000", "0.180000"
        .LineTo "-15.800000", "0.180000"
        .LineTo "-15.800000", "-0.020000"
        .LineTo "-26.200000", "-0.020000"
        .LineTo "-26.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-21.000000", "35.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_06_10", "Array:tmp_cut"
    ' ---- patch_06_11 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_06_11"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "43.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-26.200000", "0.180000"
        .LineTo "-15.800000", "0.180000"
        .LineTo "-15.800000", "-0.020000"
        .LineTo "-26.200000", "-0.020000"
        .LineTo "-26.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-21.000000", "49.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_06_11", "Array:tmp_cut"
    ' ---- patch_06_12 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_06_12"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "57.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-27.000000", "0.180000"
        .LineTo "-15.000000", "0.180000"
        .LineTo "-15.000000", "-0.020000"
        .LineTo "-27.000000", "-0.020000"
        .LineTo "-27.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-21.000000", "63.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_06_12", "Array:tmp_cut"
    ' ---- patch_06_13 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_06_13"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "71.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-27.000000", "0.180000"
        .LineTo "-15.000000", "0.180000"
        .LineTo "-15.000000", "-0.020000"
        .LineTo "-27.000000", "-0.020000"
        .LineTo "-27.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-21.000000", "77.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_06_13", "Array:tmp_cut"
    ' ---- patch_06_14 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_06_14"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "85.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-26.200000", "0.180000"
        .LineTo "-15.800000", "0.180000"
        .LineTo "-15.800000", "-0.020000"
        .LineTo "-26.200000", "-0.020000"
        .LineTo "-26.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-21.000000", "91.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_06_14", "Array:tmp_cut"
    ' ---- patch_06_15 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_06_15"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "99.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-26.200000", "0.180000"
        .LineTo "-15.800000", "0.180000"
        .LineTo "-15.800000", "-0.020000"
        .LineTo "-26.200000", "-0.020000"
        .LineTo "-26.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-21.000000", "105.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_06_15", "Array:tmp_cut"
    ' ---- patch_07_00 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_07_00"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-110.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-12.200000", "0.180000"
        .LineTo "-1.800000", "0.180000"
        .LineTo "-1.800000", "-0.020000"
        .LineTo "-12.200000", "-0.020000"
        .LineTo "-12.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-7.000000", "-105.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_07_00", "Array:tmp_cut"
    ' ---- patch_07_01 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_07_01"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-96.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-12.200000", "0.180000"
        .LineTo "-1.800000", "0.180000"
        .LineTo "-1.800000", "-0.020000"
        .LineTo "-12.200000", "-0.020000"
        .LineTo "-12.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-7.000000", "-91.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_07_01", "Array:tmp_cut"
    ' ---- patch_07_02 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_07_02"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-83.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-13.000000", "0.180000"
        .LineTo "-1.000000", "0.180000"
        .LineTo "-1.000000", "-0.020000"
        .LineTo "-13.000000", "-0.020000"
        .LineTo "-13.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-7.000000", "-77.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_07_02", "Array:tmp_cut"
    ' ---- patch_07_03 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_07_03"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-69.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-13.000000", "0.180000"
        .LineTo "-1.000000", "0.180000"
        .LineTo "-1.000000", "-0.020000"
        .LineTo "-13.000000", "-0.020000"
        .LineTo "-13.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-7.000000", "-63.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_07_03", "Array:tmp_cut"
    ' ---- patch_07_04 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_07_04"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-54.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-12.200000", "0.180000"
        .LineTo "-1.800000", "0.180000"
        .LineTo "-1.800000", "-0.020000"
        .LineTo "-12.200000", "-0.020000"
        .LineTo "-12.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-7.000000", "-49.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_07_04", "Array:tmp_cut"
    ' ---- patch_07_05 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_07_05"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-40.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-12.200000", "0.180000"
        .LineTo "-1.800000", "0.180000"
        .LineTo "-1.800000", "-0.020000"
        .LineTo "-12.200000", "-0.020000"
        .LineTo "-12.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-7.000000", "-35.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_07_05", "Array:tmp_cut"
    ' ---- patch_07_06 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_07_06"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-26.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-12.200000", "0.180000"
        .LineTo "-1.800000", "0.180000"
        .LineTo "-1.800000", "-0.020000"
        .LineTo "-12.200000", "-0.020000"
        .LineTo "-12.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-7.000000", "-21.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_07_06", "Array:tmp_cut"
    ' ---- patch_07_07 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_07_07"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-12.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-12.200000", "0.180000"
        .LineTo "-1.800000", "0.180000"
        .LineTo "-1.800000", "-0.020000"
        .LineTo "-12.200000", "-0.020000"
        .LineTo "-12.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-7.000000", "-7.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_07_07", "Array:tmp_cut"
    ' ---- patch_07_08 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_07_08"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "1.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-13.000000", "0.180000"
        .LineTo "-1.000000", "0.180000"
        .LineTo "-1.000000", "-0.020000"
        .LineTo "-13.000000", "-0.020000"
        .LineTo "-13.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-7.000000", "7.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_07_08", "Array:tmp_cut"
    ' ---- patch_07_09 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_07_09"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "15.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-13.000000", "0.180000"
        .LineTo "-1.000000", "0.180000"
        .LineTo "-1.000000", "-0.020000"
        .LineTo "-13.000000", "-0.020000"
        .LineTo "-13.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-7.000000", "21.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_07_09", "Array:tmp_cut"
    ' ---- patch_07_10 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_07_10"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "29.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-12.200000", "0.180000"
        .LineTo "-1.800000", "0.180000"
        .LineTo "-1.800000", "-0.020000"
        .LineTo "-12.200000", "-0.020000"
        .LineTo "-12.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-7.000000", "35.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_07_10", "Array:tmp_cut"
    ' ---- patch_07_11 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_07_11"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "43.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-12.200000", "0.180000"
        .LineTo "-1.800000", "0.180000"
        .LineTo "-1.800000", "-0.020000"
        .LineTo "-12.200000", "-0.020000"
        .LineTo "-12.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-7.000000", "49.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_07_11", "Array:tmp_cut"
    ' ---- patch_07_12 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_07_12"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "57.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-13.000000", "0.180000"
        .LineTo "-1.000000", "0.180000"
        .LineTo "-1.000000", "-0.020000"
        .LineTo "-13.000000", "-0.020000"
        .LineTo "-13.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-7.000000", "63.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_07_12", "Array:tmp_cut"
    ' ---- patch_07_13 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_07_13"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "71.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-13.000000", "0.180000"
        .LineTo "-1.000000", "0.180000"
        .LineTo "-1.000000", "-0.020000"
        .LineTo "-13.000000", "-0.020000"
        .LineTo "-13.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-7.000000", "77.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_07_13", "Array:tmp_cut"
    ' ---- patch_07_14 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_07_14"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "85.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-12.200000", "0.180000"
        .LineTo "-1.800000", "0.180000"
        .LineTo "-1.800000", "-0.020000"
        .LineTo "-12.200000", "-0.020000"
        .LineTo "-12.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-7.000000", "91.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_07_14", "Array:tmp_cut"
    ' ---- patch_07_15 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_07_15"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "99.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "-12.200000", "0.180000"
        .LineTo "-1.800000", "0.180000"
        .LineTo "-1.800000", "-0.020000"
        .LineTo "-12.200000", "-0.020000"
        .LineTo "-12.200000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "-7.000000", "105.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_07_15", "Array:tmp_cut"
    ' ---- patch_08_00 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_08_00"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-110.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "1.800000", "0.180000"
        .LineTo "12.200000", "0.180000"
        .LineTo "12.200000", "-0.020000"
        .LineTo "1.800000", "-0.020000"
        .LineTo "1.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "7.000000", "-105.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_08_00", "Array:tmp_cut"
    ' ---- patch_08_01 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_08_01"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-96.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "1.800000", "0.180000"
        .LineTo "12.200000", "0.180000"
        .LineTo "12.200000", "-0.020000"
        .LineTo "1.800000", "-0.020000"
        .LineTo "1.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "7.000000", "-91.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_08_01", "Array:tmp_cut"
    ' ---- patch_08_02 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_08_02"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-82.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "1.800000", "0.180000"
        .LineTo "12.200000", "0.180000"
        .LineTo "12.200000", "-0.020000"
        .LineTo "1.800000", "-0.020000"
        .LineTo "1.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "7.000000", "-77.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_08_02", "Array:tmp_cut"
    ' ---- patch_08_03 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_08_03"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-68.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "1.800000", "0.180000"
        .LineTo "12.200000", "0.180000"
        .LineTo "12.200000", "-0.020000"
        .LineTo "1.800000", "-0.020000"
        .LineTo "1.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "7.000000", "-63.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_08_03", "Array:tmp_cut"
    ' ---- patch_08_04 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_08_04"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-54.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "1.800000", "0.180000"
        .LineTo "12.200000", "0.180000"
        .LineTo "12.200000", "-0.020000"
        .LineTo "1.800000", "-0.020000"
        .LineTo "1.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "7.000000", "-49.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_08_04", "Array:tmp_cut"
    ' ---- patch_08_05 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_08_05"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-40.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "1.800000", "0.180000"
        .LineTo "12.200000", "0.180000"
        .LineTo "12.200000", "-0.020000"
        .LineTo "1.800000", "-0.020000"
        .LineTo "1.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "7.000000", "-35.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_08_05", "Array:tmp_cut"
    ' ---- patch_08_06 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_08_06"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-27.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "1.000000", "0.180000"
        .LineTo "13.000000", "0.180000"
        .LineTo "13.000000", "-0.020000"
        .LineTo "1.000000", "-0.020000"
        .LineTo "1.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "7.000000", "-21.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_08_06", "Array:tmp_cut"
    ' ---- patch_08_07 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_08_07"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-13.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "1.000000", "0.180000"
        .LineTo "13.000000", "0.180000"
        .LineTo "13.000000", "-0.020000"
        .LineTo "1.000000", "-0.020000"
        .LineTo "1.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "7.000000", "-7.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_08_07", "Array:tmp_cut"
    ' ---- patch_08_08 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_08_08"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "1.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "1.000000", "0.180000"
        .LineTo "13.000000", "0.180000"
        .LineTo "13.000000", "-0.020000"
        .LineTo "1.000000", "-0.020000"
        .LineTo "1.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "7.000000", "7.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_08_08", "Array:tmp_cut"
    ' ---- patch_08_09 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_08_09"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "15.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "1.000000", "0.180000"
        .LineTo "13.000000", "0.180000"
        .LineTo "13.000000", "-0.020000"
        .LineTo "1.000000", "-0.020000"
        .LineTo "1.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "7.000000", "21.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_08_09", "Array:tmp_cut"
    ' ---- patch_08_10 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_08_10"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "29.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "1.000000", "0.180000"
        .LineTo "13.000000", "0.180000"
        .LineTo "13.000000", "-0.020000"
        .LineTo "1.000000", "-0.020000"
        .LineTo "1.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "7.000000", "35.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_08_10", "Array:tmp_cut"
    ' ---- patch_08_11 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_08_11"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "43.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "1.000000", "0.180000"
        .LineTo "13.000000", "0.180000"
        .LineTo "13.000000", "-0.020000"
        .LineTo "1.000000", "-0.020000"
        .LineTo "1.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "7.000000", "49.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_08_11", "Array:tmp_cut"
    ' ---- patch_08_12 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_08_12"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "57.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "1.000000", "0.180000"
        .LineTo "13.000000", "0.180000"
        .LineTo "13.000000", "-0.020000"
        .LineTo "1.000000", "-0.020000"
        .LineTo "1.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "7.000000", "63.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_08_12", "Array:tmp_cut"
    ' ---- patch_08_13 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_08_13"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "71.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "1.000000", "0.180000"
        .LineTo "13.000000", "0.180000"
        .LineTo "13.000000", "-0.020000"
        .LineTo "1.000000", "-0.020000"
        .LineTo "1.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "7.000000", "77.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_08_13", "Array:tmp_cut"
    ' ---- patch_08_14 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_08_14"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "85.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "1.800000", "0.180000"
        .LineTo "12.200000", "0.180000"
        .LineTo "12.200000", "-0.020000"
        .LineTo "1.800000", "-0.020000"
        .LineTo "1.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "7.000000", "91.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_08_14", "Array:tmp_cut"
    ' ---- patch_08_15 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_08_15"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "99.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "1.800000", "0.180000"
        .LineTo "12.200000", "0.180000"
        .LineTo "12.200000", "-0.020000"
        .LineTo "1.800000", "-0.020000"
        .LineTo "1.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "7.000000", "105.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_08_15", "Array:tmp_cut"
    ' ---- patch_09_00 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_09_00"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-110.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "15.800000", "0.180000"
        .LineTo "26.200000", "0.180000"
        .LineTo "26.200000", "-0.020000"
        .LineTo "15.800000", "-0.020000"
        .LineTo "15.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "21.000000", "-105.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_09_00", "Array:tmp_cut"
    ' ---- patch_09_01 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_09_01"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-96.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "15.800000", "0.180000"
        .LineTo "26.200000", "0.180000"
        .LineTo "26.200000", "-0.020000"
        .LineTo "15.800000", "-0.020000"
        .LineTo "15.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "21.000000", "-91.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_09_01", "Array:tmp_cut"
    ' ---- patch_09_02 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_09_02"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-82.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "15.800000", "0.180000"
        .LineTo "26.200000", "0.180000"
        .LineTo "26.200000", "-0.020000"
        .LineTo "15.800000", "-0.020000"
        .LineTo "15.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "21.000000", "-77.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_09_02", "Array:tmp_cut"
    ' ---- patch_09_03 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_09_03"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-68.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "15.800000", "0.180000"
        .LineTo "26.200000", "0.180000"
        .LineTo "26.200000", "-0.020000"
        .LineTo "15.800000", "-0.020000"
        .LineTo "15.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "21.000000", "-63.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_09_03", "Array:tmp_cut"
    ' ---- patch_09_04 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_09_04"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-54.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "15.800000", "0.180000"
        .LineTo "26.200000", "0.180000"
        .LineTo "26.200000", "-0.020000"
        .LineTo "15.800000", "-0.020000"
        .LineTo "15.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "21.000000", "-49.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_09_04", "Array:tmp_cut"
    ' ---- patch_09_05 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_09_05"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-40.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "15.800000", "0.180000"
        .LineTo "26.200000", "0.180000"
        .LineTo "26.200000", "-0.020000"
        .LineTo "15.800000", "-0.020000"
        .LineTo "15.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "21.000000", "-35.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_09_05", "Array:tmp_cut"
    ' ---- patch_09_06 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_09_06"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-27.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "15.000000", "0.180000"
        .LineTo "27.000000", "0.180000"
        .LineTo "27.000000", "-0.020000"
        .LineTo "15.000000", "-0.020000"
        .LineTo "15.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "21.000000", "-21.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_09_06", "Array:tmp_cut"
    ' ---- patch_09_07 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_09_07"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-13.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "15.000000", "0.180000"
        .LineTo "27.000000", "0.180000"
        .LineTo "27.000000", "-0.020000"
        .LineTo "15.000000", "-0.020000"
        .LineTo "15.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "21.000000", "-7.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_09_07", "Array:tmp_cut"
    ' ---- patch_09_08 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_09_08"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "1.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "15.000000", "0.180000"
        .LineTo "27.000000", "0.180000"
        .LineTo "27.000000", "-0.020000"
        .LineTo "15.000000", "-0.020000"
        .LineTo "15.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "21.000000", "7.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_09_08", "Array:tmp_cut"
    ' ---- patch_09_09 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_09_09"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "15.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "15.000000", "0.180000"
        .LineTo "27.000000", "0.180000"
        .LineTo "27.000000", "-0.020000"
        .LineTo "15.000000", "-0.020000"
        .LineTo "15.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "21.000000", "21.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_09_09", "Array:tmp_cut"
    ' ---- patch_09_10 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_09_10"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "29.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "15.000000", "0.180000"
        .LineTo "27.000000", "0.180000"
        .LineTo "27.000000", "-0.020000"
        .LineTo "15.000000", "-0.020000"
        .LineTo "15.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "21.000000", "35.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_09_10", "Array:tmp_cut"
    ' ---- patch_09_11 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_09_11"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "43.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "15.000000", "0.180000"
        .LineTo "27.000000", "0.180000"
        .LineTo "27.000000", "-0.020000"
        .LineTo "15.000000", "-0.020000"
        .LineTo "15.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "21.000000", "49.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_09_11", "Array:tmp_cut"
    ' ---- patch_09_12 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_09_12"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "57.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "15.000000", "0.180000"
        .LineTo "27.000000", "0.180000"
        .LineTo "27.000000", "-0.020000"
        .LineTo "15.000000", "-0.020000"
        .LineTo "15.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "21.000000", "63.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_09_12", "Array:tmp_cut"
    ' ---- patch_09_13 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_09_13"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "71.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "15.000000", "0.180000"
        .LineTo "27.000000", "0.180000"
        .LineTo "27.000000", "-0.020000"
        .LineTo "15.000000", "-0.020000"
        .LineTo "15.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "21.000000", "77.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_09_13", "Array:tmp_cut"
    ' ---- patch_09_14 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_09_14"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "85.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "15.800000", "0.180000"
        .LineTo "26.200000", "0.180000"
        .LineTo "26.200000", "-0.020000"
        .LineTo "15.800000", "-0.020000"
        .LineTo "15.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "21.000000", "91.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_09_14", "Array:tmp_cut"
    ' ---- patch_09_15 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_09_15"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "99.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "15.800000", "0.180000"
        .LineTo "26.200000", "0.180000"
        .LineTo "26.200000", "-0.020000"
        .LineTo "15.800000", "-0.020000"
        .LineTo "15.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "21.000000", "105.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_09_15", "Array:tmp_cut"
    ' ---- patch_10_00 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_10_00"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-111.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "29.000000", "0.180000"
        .LineTo "41.000000", "0.180000"
        .LineTo "41.000000", "-0.020000"
        .LineTo "29.000000", "-0.020000"
        .LineTo "29.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "35.000000", "-105.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_10_00", "Array:tmp_cut"
    ' ---- patch_10_01 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_10_01"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-97.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "29.000000", "0.180000"
        .LineTo "41.000000", "0.180000"
        .LineTo "41.000000", "-0.020000"
        .LineTo "29.000000", "-0.020000"
        .LineTo "29.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "35.000000", "-91.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_10_01", "Array:tmp_cut"
    ' ---- patch_10_02 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_10_02"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-83.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "29.000000", "0.180000"
        .LineTo "41.000000", "0.180000"
        .LineTo "41.000000", "-0.020000"
        .LineTo "29.000000", "-0.020000"
        .LineTo "29.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "35.000000", "-77.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_10_02", "Array:tmp_cut"
    ' ---- patch_10_03 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_10_03"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-69.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "29.000000", "0.180000"
        .LineTo "41.000000", "0.180000"
        .LineTo "41.000000", "-0.020000"
        .LineTo "29.000000", "-0.020000"
        .LineTo "29.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "35.000000", "-63.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_10_03", "Array:tmp_cut"
    ' ---- patch_10_04 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_10_04"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-54.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "29.800000", "0.180000"
        .LineTo "40.200000", "0.180000"
        .LineTo "40.200000", "-0.020000"
        .LineTo "29.800000", "-0.020000"
        .LineTo "29.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "35.000000", "-49.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_10_04", "Array:tmp_cut"
    ' ---- patch_10_05 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_10_05"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-40.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "29.800000", "0.180000"
        .LineTo "40.200000", "0.180000"
        .LineTo "40.200000", "-0.020000"
        .LineTo "29.800000", "-0.020000"
        .LineTo "29.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "35.000000", "-35.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_10_05", "Array:tmp_cut"
    ' ---- patch_10_06 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_10_06"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-27.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "29.000000", "0.180000"
        .LineTo "41.000000", "0.180000"
        .LineTo "41.000000", "-0.020000"
        .LineTo "29.000000", "-0.020000"
        .LineTo "29.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "35.000000", "-21.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_10_06", "Array:tmp_cut"
    ' ---- patch_10_07 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_10_07"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-13.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "29.000000", "0.180000"
        .LineTo "41.000000", "0.180000"
        .LineTo "41.000000", "-0.020000"
        .LineTo "29.000000", "-0.020000"
        .LineTo "29.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "35.000000", "-7.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_10_07", "Array:tmp_cut"
    ' ---- patch_10_08 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_10_08"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "1.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "29.000000", "0.180000"
        .LineTo "41.000000", "0.180000"
        .LineTo "41.000000", "-0.020000"
        .LineTo "29.000000", "-0.020000"
        .LineTo "29.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "35.000000", "7.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_10_08", "Array:tmp_cut"
    ' ---- patch_10_09 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_10_09"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "15.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "29.000000", "0.180000"
        .LineTo "41.000000", "0.180000"
        .LineTo "41.000000", "-0.020000"
        .LineTo "29.000000", "-0.020000"
        .LineTo "29.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "35.000000", "21.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_10_09", "Array:tmp_cut"
    ' ---- patch_10_10 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_10_10"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "29.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "29.800000", "0.180000"
        .LineTo "40.200000", "0.180000"
        .LineTo "40.200000", "-0.020000"
        .LineTo "29.800000", "-0.020000"
        .LineTo "29.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "35.000000", "35.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_10_10", "Array:tmp_cut"
    ' ---- patch_10_11 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_10_11"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "43.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "29.800000", "0.180000"
        .LineTo "40.200000", "0.180000"
        .LineTo "40.200000", "-0.020000"
        .LineTo "29.800000", "-0.020000"
        .LineTo "29.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "35.000000", "49.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_10_11", "Array:tmp_cut"
    ' ---- patch_10_12 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_10_12"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "57.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "29.000000", "0.180000"
        .LineTo "41.000000", "0.180000"
        .LineTo "41.000000", "-0.020000"
        .LineTo "29.000000", "-0.020000"
        .LineTo "29.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "35.000000", "63.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_10_12", "Array:tmp_cut"
    ' ---- patch_10_13 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_10_13"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "71.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "29.000000", "0.180000"
        .LineTo "41.000000", "0.180000"
        .LineTo "41.000000", "-0.020000"
        .LineTo "29.000000", "-0.020000"
        .LineTo "29.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "35.000000", "77.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_10_13", "Array:tmp_cut"
    ' ---- patch_10_14 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_10_14"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "85.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "29.800000", "0.180000"
        .LineTo "40.200000", "0.180000"
        .LineTo "40.200000", "-0.020000"
        .LineTo "29.800000", "-0.020000"
        .LineTo "29.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "35.000000", "91.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_10_14", "Array:tmp_cut"
    ' ---- patch_10_15 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_10_15"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "99.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "29.800000", "0.180000"
        .LineTo "40.200000", "0.180000"
        .LineTo "40.200000", "-0.020000"
        .LineTo "29.800000", "-0.020000"
        .LineTo "29.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "35.000000", "105.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_10_15", "Array:tmp_cut"
    ' ---- patch_11_00 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_11_00"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-111.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "43.000000", "0.180000"
        .LineTo "55.000000", "0.180000"
        .LineTo "55.000000", "-0.020000"
        .LineTo "43.000000", "-0.020000"
        .LineTo "43.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "49.000000", "-105.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_11_00", "Array:tmp_cut"
    ' ---- patch_11_01 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_11_01"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-97.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "43.000000", "0.180000"
        .LineTo "55.000000", "0.180000"
        .LineTo "55.000000", "-0.020000"
        .LineTo "43.000000", "-0.020000"
        .LineTo "43.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "49.000000", "-91.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_11_01", "Array:tmp_cut"
    ' ---- patch_11_02 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_11_02"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-83.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "43.000000", "0.180000"
        .LineTo "55.000000", "0.180000"
        .LineTo "55.000000", "-0.020000"
        .LineTo "43.000000", "-0.020000"
        .LineTo "43.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "49.000000", "-77.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_11_02", "Array:tmp_cut"
    ' ---- patch_11_03 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_11_03"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-69.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "43.000000", "0.180000"
        .LineTo "55.000000", "0.180000"
        .LineTo "55.000000", "-0.020000"
        .LineTo "43.000000", "-0.020000"
        .LineTo "43.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "49.000000", "-63.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_11_03", "Array:tmp_cut"
    ' ---- patch_11_04 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_11_04"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-54.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "43.800000", "0.180000"
        .LineTo "54.200000", "0.180000"
        .LineTo "54.200000", "-0.020000"
        .LineTo "43.800000", "-0.020000"
        .LineTo "43.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "49.000000", "-49.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_11_04", "Array:tmp_cut"
    ' ---- patch_11_05 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_11_05"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-40.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "43.800000", "0.180000"
        .LineTo "54.200000", "0.180000"
        .LineTo "54.200000", "-0.020000"
        .LineTo "43.800000", "-0.020000"
        .LineTo "43.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "49.000000", "-35.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_11_05", "Array:tmp_cut"
    ' ---- patch_11_06 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_11_06"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-27.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "43.000000", "0.180000"
        .LineTo "55.000000", "0.180000"
        .LineTo "55.000000", "-0.020000"
        .LineTo "43.000000", "-0.020000"
        .LineTo "43.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "49.000000", "-21.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_11_06", "Array:tmp_cut"
    ' ---- patch_11_07 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_11_07"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-13.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "43.000000", "0.180000"
        .LineTo "55.000000", "0.180000"
        .LineTo "55.000000", "-0.020000"
        .LineTo "43.000000", "-0.020000"
        .LineTo "43.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "49.000000", "-7.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_11_07", "Array:tmp_cut"
    ' ---- patch_11_08 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_11_08"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "1.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "43.000000", "0.180000"
        .LineTo "55.000000", "0.180000"
        .LineTo "55.000000", "-0.020000"
        .LineTo "43.000000", "-0.020000"
        .LineTo "43.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "49.000000", "7.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_11_08", "Array:tmp_cut"
    ' ---- patch_11_09 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_11_09"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "15.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "43.000000", "0.180000"
        .LineTo "55.000000", "0.180000"
        .LineTo "55.000000", "-0.020000"
        .LineTo "43.000000", "-0.020000"
        .LineTo "43.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "49.000000", "21.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_11_09", "Array:tmp_cut"
    ' ---- patch_11_10 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_11_10"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "29.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "43.800000", "0.180000"
        .LineTo "54.200000", "0.180000"
        .LineTo "54.200000", "-0.020000"
        .LineTo "43.800000", "-0.020000"
        .LineTo "43.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "49.000000", "35.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_11_10", "Array:tmp_cut"
    ' ---- patch_11_11 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_11_11"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "43.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "43.800000", "0.180000"
        .LineTo "54.200000", "0.180000"
        .LineTo "54.200000", "-0.020000"
        .LineTo "43.800000", "-0.020000"
        .LineTo "43.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "49.000000", "49.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_11_11", "Array:tmp_cut"
    ' ---- patch_11_12 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_11_12"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "57.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "43.000000", "0.180000"
        .LineTo "55.000000", "0.180000"
        .LineTo "55.000000", "-0.020000"
        .LineTo "43.000000", "-0.020000"
        .LineTo "43.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "49.000000", "63.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_11_12", "Array:tmp_cut"
    ' ---- patch_11_13 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_11_13"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "71.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "43.000000", "0.180000"
        .LineTo "55.000000", "0.180000"
        .LineTo "55.000000", "-0.020000"
        .LineTo "43.000000", "-0.020000"
        .LineTo "43.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "49.000000", "77.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_11_13", "Array:tmp_cut"
    ' ---- patch_11_14 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_11_14"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "85.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "43.800000", "0.180000"
        .LineTo "54.200000", "0.180000"
        .LineTo "54.200000", "-0.020000"
        .LineTo "43.800000", "-0.020000"
        .LineTo "43.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "49.000000", "91.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_11_14", "Array:tmp_cut"
    ' ---- patch_11_15 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_11_15"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "99.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "43.800000", "0.180000"
        .LineTo "54.200000", "0.180000"
        .LineTo "54.200000", "-0.020000"
        .LineTo "43.800000", "-0.020000"
        .LineTo "43.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "49.000000", "105.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_11_15", "Array:tmp_cut"
    ' ---- patch_12_00 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_12_00"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-111.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "57.000000", "0.180000"
        .LineTo "69.000000", "0.180000"
        .LineTo "69.000000", "-0.020000"
        .LineTo "57.000000", "-0.020000"
        .LineTo "57.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "63.000000", "-105.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_12_00", "Array:tmp_cut"
    ' ---- patch_12_01 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_12_01"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-97.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "57.000000", "0.180000"
        .LineTo "69.000000", "0.180000"
        .LineTo "69.000000", "-0.020000"
        .LineTo "57.000000", "-0.020000"
        .LineTo "57.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "63.000000", "-91.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_12_01", "Array:tmp_cut"
    ' ---- patch_12_02 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_12_02"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-82.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "57.800000", "0.180000"
        .LineTo "68.200000", "0.180000"
        .LineTo "68.200000", "-0.020000"
        .LineTo "57.800000", "-0.020000"
        .LineTo "57.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "63.000000", "-77.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_12_02", "Array:tmp_cut"
    ' ---- patch_12_03 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_12_03"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-68.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "57.800000", "0.180000"
        .LineTo "68.200000", "0.180000"
        .LineTo "68.200000", "-0.020000"
        .LineTo "57.800000", "-0.020000"
        .LineTo "57.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "63.000000", "-63.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_12_03", "Array:tmp_cut"
    ' ---- patch_12_04 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_12_04"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-55.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "57.000000", "0.180000"
        .LineTo "69.000000", "0.180000"
        .LineTo "69.000000", "-0.020000"
        .LineTo "57.000000", "-0.020000"
        .LineTo "57.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "63.000000", "-49.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_12_04", "Array:tmp_cut"
    ' ---- patch_12_05 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_12_05"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-41.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "57.000000", "0.180000"
        .LineTo "69.000000", "0.180000"
        .LineTo "69.000000", "-0.020000"
        .LineTo "57.000000", "-0.020000"
        .LineTo "57.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "63.000000", "-35.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_12_05", "Array:tmp_cut"
    ' ---- patch_12_06 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_12_06"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-27.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "57.000000", "0.180000"
        .LineTo "69.000000", "0.180000"
        .LineTo "69.000000", "-0.020000"
        .LineTo "57.000000", "-0.020000"
        .LineTo "57.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "63.000000", "-21.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_12_06", "Array:tmp_cut"
    ' ---- patch_12_07 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_12_07"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-13.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "57.000000", "0.180000"
        .LineTo "69.000000", "0.180000"
        .LineTo "69.000000", "-0.020000"
        .LineTo "57.000000", "-0.020000"
        .LineTo "57.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "63.000000", "-7.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_12_07", "Array:tmp_cut"
    ' ---- patch_12_08 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_12_08"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "1.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "57.800000", "0.180000"
        .LineTo "68.200000", "0.180000"
        .LineTo "68.200000", "-0.020000"
        .LineTo "57.800000", "-0.020000"
        .LineTo "57.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "63.000000", "7.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_12_08", "Array:tmp_cut"
    ' ---- patch_12_09 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_12_09"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "15.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "57.800000", "0.180000"
        .LineTo "68.200000", "0.180000"
        .LineTo "68.200000", "-0.020000"
        .LineTo "57.800000", "-0.020000"
        .LineTo "57.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "63.000000", "21.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_12_09", "Array:tmp_cut"
    ' ---- patch_12_10 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_12_10"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "29.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "57.000000", "0.180000"
        .LineTo "69.000000", "0.180000"
        .LineTo "69.000000", "-0.020000"
        .LineTo "57.000000", "-0.020000"
        .LineTo "57.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "63.000000", "35.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_12_10", "Array:tmp_cut"
    ' ---- patch_12_11 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_12_11"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "43.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "57.000000", "0.180000"
        .LineTo "69.000000", "0.180000"
        .LineTo "69.000000", "-0.020000"
        .LineTo "57.000000", "-0.020000"
        .LineTo "57.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "63.000000", "49.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_12_11", "Array:tmp_cut"
    ' ---- patch_12_12 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_12_12"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "57.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "57.800000", "0.180000"
        .LineTo "68.200000", "0.180000"
        .LineTo "68.200000", "-0.020000"
        .LineTo "57.800000", "-0.020000"
        .LineTo "57.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "63.000000", "63.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_12_12", "Array:tmp_cut"
    ' ---- patch_12_13 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_12_13"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "71.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "57.800000", "0.180000"
        .LineTo "68.200000", "0.180000"
        .LineTo "68.200000", "-0.020000"
        .LineTo "57.800000", "-0.020000"
        .LineTo "57.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "63.000000", "77.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_12_13", "Array:tmp_cut"
    ' ---- patch_12_14 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_12_14"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "85.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "57.800000", "0.180000"
        .LineTo "68.200000", "0.180000"
        .LineTo "68.200000", "-0.020000"
        .LineTo "57.800000", "-0.020000"
        .LineTo "57.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "63.000000", "91.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_12_14", "Array:tmp_cut"
    ' ---- patch_12_15 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_12_15"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "99.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "57.800000", "0.180000"
        .LineTo "68.200000", "0.180000"
        .LineTo "68.200000", "-0.020000"
        .LineTo "57.800000", "-0.020000"
        .LineTo "57.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "63.000000", "105.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_12_15", "Array:tmp_cut"
    ' ---- patch_13_00 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_13_00"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-111.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "71.000000", "0.180000"
        .LineTo "83.000000", "0.180000"
        .LineTo "83.000000", "-0.020000"
        .LineTo "71.000000", "-0.020000"
        .LineTo "71.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "77.000000", "-105.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_13_00", "Array:tmp_cut"
    ' ---- patch_13_01 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_13_01"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-97.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "71.000000", "0.180000"
        .LineTo "83.000000", "0.180000"
        .LineTo "83.000000", "-0.020000"
        .LineTo "71.000000", "-0.020000"
        .LineTo "71.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "77.000000", "-91.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_13_01", "Array:tmp_cut"
    ' ---- patch_13_02 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_13_02"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-82.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "71.800000", "0.180000"
        .LineTo "82.200000", "0.180000"
        .LineTo "82.200000", "-0.020000"
        .LineTo "71.800000", "-0.020000"
        .LineTo "71.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "77.000000", "-77.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_13_02", "Array:tmp_cut"
    ' ---- patch_13_03 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_13_03"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-68.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "71.800000", "0.180000"
        .LineTo "82.200000", "0.180000"
        .LineTo "82.200000", "-0.020000"
        .LineTo "71.800000", "-0.020000"
        .LineTo "71.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "77.000000", "-63.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_13_03", "Array:tmp_cut"
    ' ---- patch_13_04 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_13_04"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-55.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "71.000000", "0.180000"
        .LineTo "83.000000", "0.180000"
        .LineTo "83.000000", "-0.020000"
        .LineTo "71.000000", "-0.020000"
        .LineTo "71.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "77.000000", "-49.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_13_04", "Array:tmp_cut"
    ' ---- patch_13_05 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_13_05"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-41.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "71.000000", "0.180000"
        .LineTo "83.000000", "0.180000"
        .LineTo "83.000000", "-0.020000"
        .LineTo "71.000000", "-0.020000"
        .LineTo "71.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "77.000000", "-35.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_13_05", "Array:tmp_cut"
    ' ---- patch_13_06 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_13_06"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-27.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "71.000000", "0.180000"
        .LineTo "83.000000", "0.180000"
        .LineTo "83.000000", "-0.020000"
        .LineTo "71.000000", "-0.020000"
        .LineTo "71.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "77.000000", "-21.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_13_06", "Array:tmp_cut"
    ' ---- patch_13_07 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_13_07"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-13.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "71.000000", "0.180000"
        .LineTo "83.000000", "0.180000"
        .LineTo "83.000000", "-0.020000"
        .LineTo "71.000000", "-0.020000"
        .LineTo "71.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "77.000000", "-7.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_13_07", "Array:tmp_cut"
    ' ---- patch_13_08 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_13_08"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "1.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "71.800000", "0.180000"
        .LineTo "82.200000", "0.180000"
        .LineTo "82.200000", "-0.020000"
        .LineTo "71.800000", "-0.020000"
        .LineTo "71.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "77.000000", "7.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_13_08", "Array:tmp_cut"
    ' ---- patch_13_09 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_13_09"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "15.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "71.800000", "0.180000"
        .LineTo "82.200000", "0.180000"
        .LineTo "82.200000", "-0.020000"
        .LineTo "71.800000", "-0.020000"
        .LineTo "71.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "77.000000", "21.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_13_09", "Array:tmp_cut"
    ' ---- patch_13_10 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_13_10"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "29.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "71.000000", "0.180000"
        .LineTo "83.000000", "0.180000"
        .LineTo "83.000000", "-0.020000"
        .LineTo "71.000000", "-0.020000"
        .LineTo "71.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "77.000000", "35.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_13_10", "Array:tmp_cut"
    ' ---- patch_13_11 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_13_11"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "43.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "71.000000", "0.180000"
        .LineTo "83.000000", "0.180000"
        .LineTo "83.000000", "-0.020000"
        .LineTo "71.000000", "-0.020000"
        .LineTo "71.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "77.000000", "49.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_13_11", "Array:tmp_cut"
    ' ---- patch_13_12 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_13_12"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "57.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "71.800000", "0.180000"
        .LineTo "82.200000", "0.180000"
        .LineTo "82.200000", "-0.020000"
        .LineTo "71.800000", "-0.020000"
        .LineTo "71.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "77.000000", "63.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_13_12", "Array:tmp_cut"
    ' ---- patch_13_13 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_13_13"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "71.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "71.800000", "0.180000"
        .LineTo "82.200000", "0.180000"
        .LineTo "82.200000", "-0.020000"
        .LineTo "71.800000", "-0.020000"
        .LineTo "71.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "77.000000", "77.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_13_13", "Array:tmp_cut"
    ' ---- patch_13_14 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_13_14"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "85.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "71.800000", "0.180000"
        .LineTo "82.200000", "0.180000"
        .LineTo "82.200000", "-0.020000"
        .LineTo "71.800000", "-0.020000"
        .LineTo "71.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "77.000000", "91.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_13_14", "Array:tmp_cut"
    ' ---- patch_13_15 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_13_15"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "99.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "71.800000", "0.180000"
        .LineTo "82.200000", "0.180000"
        .LineTo "82.200000", "-0.020000"
        .LineTo "71.800000", "-0.020000"
        .LineTo "71.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "77.000000", "105.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_13_15", "Array:tmp_cut"
    ' ---- patch_14_00 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_14_00"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-110.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "85.800000", "0.180000"
        .LineTo "96.200000", "0.180000"
        .LineTo "96.200000", "-0.020000"
        .LineTo "85.800000", "-0.020000"
        .LineTo "85.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "91.000000", "-105.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_14_00", "Array:tmp_cut"
    ' ---- patch_14_01 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_14_01"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-96.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "85.800000", "0.180000"
        .LineTo "96.200000", "0.180000"
        .LineTo "96.200000", "-0.020000"
        .LineTo "85.800000", "-0.020000"
        .LineTo "85.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "91.000000", "-91.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_14_01", "Array:tmp_cut"
    ' ---- patch_14_02 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_14_02"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-83.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "85.000000", "0.180000"
        .LineTo "97.000000", "0.180000"
        .LineTo "97.000000", "-0.020000"
        .LineTo "85.000000", "-0.020000"
        .LineTo "85.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "91.000000", "-77.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_14_02", "Array:tmp_cut"
    ' ---- patch_14_03 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_14_03"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-69.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "85.000000", "0.180000"
        .LineTo "97.000000", "0.180000"
        .LineTo "97.000000", "-0.020000"
        .LineTo "85.000000", "-0.020000"
        .LineTo "85.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "91.000000", "-63.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_14_03", "Array:tmp_cut"
    ' ---- patch_14_04 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_14_04"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-55.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "85.000000", "0.180000"
        .LineTo "97.000000", "0.180000"
        .LineTo "97.000000", "-0.020000"
        .LineTo "85.000000", "-0.020000"
        .LineTo "85.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "91.000000", "-49.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_14_04", "Array:tmp_cut"
    ' ---- patch_14_05 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_14_05"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-41.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "85.000000", "0.180000"
        .LineTo "97.000000", "0.180000"
        .LineTo "97.000000", "-0.020000"
        .LineTo "85.000000", "-0.020000"
        .LineTo "85.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "91.000000", "-35.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_14_05", "Array:tmp_cut"
    ' ---- patch_14_06 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_14_06"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-26.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "85.800000", "0.180000"
        .LineTo "96.200000", "0.180000"
        .LineTo "96.200000", "-0.020000"
        .LineTo "85.800000", "-0.020000"
        .LineTo "85.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "91.000000", "-21.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_14_06", "Array:tmp_cut"
    ' ---- patch_14_07 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_14_07"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-12.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "85.800000", "0.180000"
        .LineTo "96.200000", "0.180000"
        .LineTo "96.200000", "-0.020000"
        .LineTo "85.800000", "-0.020000"
        .LineTo "85.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "91.000000", "-7.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_14_07", "Array:tmp_cut"
    ' ---- patch_14_08 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_14_08"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "1.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "85.800000", "0.180000"
        .LineTo "96.200000", "0.180000"
        .LineTo "96.200000", "-0.020000"
        .LineTo "85.800000", "-0.020000"
        .LineTo "85.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "91.000000", "7.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_14_08", "Array:tmp_cut"
    ' ---- patch_14_09 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_14_09"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "15.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "85.800000", "0.180000"
        .LineTo "96.200000", "0.180000"
        .LineTo "96.200000", "-0.020000"
        .LineTo "85.800000", "-0.020000"
        .LineTo "85.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "91.000000", "21.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_14_09", "Array:tmp_cut"
    ' ---- patch_14_10 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_14_10"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "29.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "85.000000", "0.180000"
        .LineTo "97.000000", "0.180000"
        .LineTo "97.000000", "-0.020000"
        .LineTo "85.000000", "-0.020000"
        .LineTo "85.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "91.000000", "35.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_14_10", "Array:tmp_cut"
    ' ---- patch_14_11 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_14_11"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "43.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "85.000000", "0.180000"
        .LineTo "97.000000", "0.180000"
        .LineTo "97.000000", "-0.020000"
        .LineTo "85.000000", "-0.020000"
        .LineTo "85.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "91.000000", "49.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_14_11", "Array:tmp_cut"
    ' ---- patch_14_12 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_14_12"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "57.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "85.000000", "0.180000"
        .LineTo "97.000000", "0.180000"
        .LineTo "97.000000", "-0.020000"
        .LineTo "85.000000", "-0.020000"
        .LineTo "85.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "91.000000", "63.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_14_12", "Array:tmp_cut"
    ' ---- patch_14_13 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_14_13"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "71.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "85.000000", "0.180000"
        .LineTo "97.000000", "0.180000"
        .LineTo "97.000000", "-0.020000"
        .LineTo "85.000000", "-0.020000"
        .LineTo "85.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "91.000000", "77.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_14_13", "Array:tmp_cut"
    ' ---- patch_14_14 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_14_14"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "85.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "85.800000", "0.180000"
        .LineTo "96.200000", "0.180000"
        .LineTo "96.200000", "-0.020000"
        .LineTo "85.800000", "-0.020000"
        .LineTo "85.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "91.000000", "91.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_14_14", "Array:tmp_cut"
    ' ---- patch_14_15 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_14_15"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "99.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "85.800000", "0.180000"
        .LineTo "96.200000", "0.180000"
        .LineTo "96.200000", "-0.020000"
        .LineTo "85.800000", "-0.020000"
        .LineTo "85.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "91.000000", "105.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_14_15", "Array:tmp_cut"
    ' ---- patch_15_00 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_15_00"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-110.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "99.800000", "0.180000"
        .LineTo "110.200000", "0.180000"
        .LineTo "110.200000", "-0.020000"
        .LineTo "99.800000", "-0.020000"
        .LineTo "99.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "105.000000", "-105.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_15_00", "Array:tmp_cut"
    ' ---- patch_15_01 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_15_01"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-96.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "99.800000", "0.180000"
        .LineTo "110.200000", "0.180000"
        .LineTo "110.200000", "-0.020000"
        .LineTo "99.800000", "-0.020000"
        .LineTo "99.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "105.000000", "-91.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_15_01", "Array:tmp_cut"
    ' ---- patch_15_02 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_15_02"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-83.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "99.000000", "0.180000"
        .LineTo "111.000000", "0.180000"
        .LineTo "111.000000", "-0.020000"
        .LineTo "99.000000", "-0.020000"
        .LineTo "99.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "105.000000", "-77.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_15_02", "Array:tmp_cut"
    ' ---- patch_15_03 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_15_03"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-69.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "99.000000", "0.180000"
        .LineTo "111.000000", "0.180000"
        .LineTo "111.000000", "-0.020000"
        .LineTo "99.000000", "-0.020000"
        .LineTo "99.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "105.000000", "-63.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_15_03", "Array:tmp_cut"
    ' ---- patch_15_04 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_15_04"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-55.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "99.000000", "0.180000"
        .LineTo "111.000000", "0.180000"
        .LineTo "111.000000", "-0.020000"
        .LineTo "99.000000", "-0.020000"
        .LineTo "99.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "105.000000", "-49.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_15_04", "Array:tmp_cut"
    ' ---- patch_15_05 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_15_05"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "-41.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "99.000000", "0.180000"
        .LineTo "111.000000", "0.180000"
        .LineTo "111.000000", "-0.020000"
        .LineTo "99.000000", "-0.020000"
        .LineTo "99.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "105.000000", "-35.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_15_05", "Array:tmp_cut"
    ' ---- patch_15_06 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_15_06"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-26.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "99.800000", "0.180000"
        .LineTo "110.200000", "0.180000"
        .LineTo "110.200000", "-0.020000"
        .LineTo "99.800000", "-0.020000"
        .LineTo "99.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "105.000000", "-21.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_15_06", "Array:tmp_cut"
    ' ---- patch_15_07 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_15_07"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "-12.200000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "99.800000", "0.180000"
        .LineTo "110.200000", "0.180000"
        .LineTo "110.200000", "-0.020000"
        .LineTo "99.800000", "-0.020000"
        .LineTo "99.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "105.000000", "-7.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_15_07", "Array:tmp_cut"
    ' ---- patch_15_08 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_15_08"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "1.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "99.800000", "0.180000"
        .LineTo "110.200000", "0.180000"
        .LineTo "110.200000", "-0.020000"
        .LineTo "99.800000", "-0.020000"
        .LineTo "99.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "105.000000", "7.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_15_08", "Array:tmp_cut"
    ' ---- patch_15_09 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_15_09"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "15.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "99.800000", "0.180000"
        .LineTo "110.200000", "0.180000"
        .LineTo "110.200000", "-0.020000"
        .LineTo "99.800000", "-0.020000"
        .LineTo "99.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "105.000000", "21.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_15_09", "Array:tmp_cut"
    ' ---- patch_15_10 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_15_10"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "29.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "99.000000", "0.180000"
        .LineTo "111.000000", "0.180000"
        .LineTo "111.000000", "-0.020000"
        .LineTo "99.000000", "-0.020000"
        .LineTo "99.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "105.000000", "35.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_15_10", "Array:tmp_cut"
    ' ---- patch_15_11 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_15_11"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "43.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "99.000000", "0.180000"
        .LineTo "111.000000", "0.180000"
        .LineTo "111.000000", "-0.020000"
        .LineTo "99.000000", "-0.020000"
        .LineTo "99.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "105.000000", "49.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_15_11", "Array:tmp_cut"
    ' ---- patch_15_12 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_15_12"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "57.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "99.000000", "0.180000"
        .LineTo "111.000000", "0.180000"
        .LineTo "111.000000", "-0.020000"
        .LineTo "99.000000", "-0.020000"
        .LineTo "99.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "105.000000", "63.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_15_12", "Array:tmp_cut"
    ' ---- patch_15_13 : bit=0 r=5.00 mm
    With Extrude
        .Reset
        .Name "patch_15_13"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "12.000000"
        .Origin "0", "71.000000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "99.000000", "0.180000"
        .LineTo "111.000000", "0.180000"
        .LineTo "111.000000", "-0.020000"
        .LineTo "99.000000", "-0.020000"
        .LineTo "99.000000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "105.000000", "77.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "5.000000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_15_13", "Array:tmp_cut"
    ' ---- patch_15_14 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_15_14"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "85.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "99.800000", "0.180000"
        .LineTo "110.200000", "0.180000"
        .LineTo "110.200000", "-0.020000"
        .LineTo "99.800000", "-0.020000"
        .LineTo "99.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "105.000000", "91.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_15_14", "Array:tmp_cut"
    ' ---- patch_15_15 : bit=1 r=4.20 mm
    With Extrude
        .Reset
        .Name "patch_15_15"
        .Component "Array"
        .Material "PEC"
        .Mode "Pointlist"
        .Height "10.400000"
        .Origin "0", "99.800000", "0"
        .Uvector "1", "0", "0"
        .Vvector "0", "0", "1"
        .Point "99.800000", "0.180000"
        .LineTo "110.200000", "0.180000"
        .LineTo "110.200000", "-0.020000"
        .LineTo "99.800000", "-0.020000"
        .LineTo "99.800000", "0.180000"
        .Create
    End With
    With WCS
        .SetOrigin "105.000000", "105.000000", "0.000000"
        .SetNormal "0.000000", "0", "1.000000"
        .SetUVector "1.000000", "0", "0.000000"
        .ActivateWCS "local"
    End With
    With Cylinder
        .Reset
        .Name "tmp_cut"
        .Component "Array"
        .Material "Vacuum"
        .OuterRadius "4.200000"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "-1", "1.220000"
        .Xcenter "0"
        .Ycenter "0"
        .Segments "0"
        .Create
    End With
    WCS.ActivateWCS "global"
    Solid.Intersect "Array:patch_15_15", "Array:tmp_cut"

    Plot.ZoomToStructure

    With PlaneWave
        .Reset
        .Normal "0", "0", "-1"
        .EVector "1", "0", "0"
        .Polarization "Linear"
        .ReferenceFrequency "10"
        .PhaseDifference "0.0"
        .CircularDirection "Left"
        .AxialRatio "0.0"
        .SetUserDecouplingPlane "False"
        .Store
    End With

    With Monitor
        .Reset
        .Name "farfield (f=9)"
        .Domain "Frequency"
        .FieldType "Farfield"
        .MonitorValue "9"
        .UseSubvolume "False"
        .ExportFarfieldSource "False"
        .Create
    End With

    With Monitor
        .Reset
        .Name "farfield (f=9.6)"
        .Domain "Frequency"
        .FieldType "Farfield"
        .MonitorValue "9.6"
        .UseSubvolume "False"
        .ExportFarfieldSource "False"
        .Create
    End With

    With Monitor
        .Reset
        .Name "farfield (f=9.8)"
        .Domain "Frequency"
        .FieldType "Farfield"
        .MonitorValue "9.8"
        .UseSubvolume "False"
        .ExportFarfieldSource "False"
        .Create
    End With

    With Monitor
        .Reset
        .Name "farfield (f=10)"
        .Domain "Frequency"
        .FieldType "Farfield"
        .MonitorValue "10"
        .UseSubvolume "False"
        .ExportFarfieldSource "False"
        .Create
    End With

    With Monitor
        .Reset
        .Name "farfield (f=10.2)"
        .Domain "Frequency"
        .FieldType "Farfield"
        .MonitorValue "10.2"
        .UseSubvolume "False"
        .ExportFarfieldSource "False"
        .Create
    End With

    With Monitor
        .Reset
        .Name "farfield (f=10.4)"
        .Domain "Frequency"
        .FieldType "Farfield"
        .MonitorValue "10.4"
        .UseSubvolume "False"
        .ExportFarfieldSource "False"
        .Create
    End With

    With Monitor
        .Reset
        .Name "farfield (f=11)"
        .Domain "Frequency"
        .FieldType "Farfield"
        .MonitorValue "11"
        .UseSubvolume "False"
        .ExportFarfieldSource "False"
        .Create
    End With

    With MeshSettings
        .SetMeshType "Hex"
        .Set "StepsPerWaveNear", "20"
        .Set "StepsPerWaveFar", "20"
    End With

    ChangeSolverType "HF TLM"
    With Solver
        .StimulationPort "Plane wave"
        .StimulationMode "1"
        .HardwareAcceleration "True"
        .StoreTDResultsInCache "False"
    End With

End Sub
