

class TestData_slice {
    body Typicalbodymode_slice
    head Typicalheadmode_slice
}


class Typicalbodymode_slice {
    parameters Parameter[] @description(#"
        Dentro de la sección typical body mode
    "#)
    resultados ResultwithReference[] @description(#"
        Dentro de la sección typical body mode
    "#)
}


class Typicalheadmode_slice {
    parameters Parameter[] @description(#"
        Dentro de la sección typical head mode
    "#)
    resultados ResultwithReference[] @description(#"
        Dentro de la sección typical head mode
    "#)
}

class Slice_results{
    description Description
    commonParameters CommonParameters
    testdata TestData_slice
}

function CTRT_Slice_test(resume: string) -> Slice_results {
    client Gemini
    prompt #"
    Si algunos de los apartados quedan sin rellenar, vuelve a intentarlo. Extract from this content:
    {{ resume }}
    {{ ctx.output_format }}
    "#
}

test slice_test {
  functions [CTRT_Slice_test]
  args {
    resume #"5 Slice (Constancy)
5.1 Test Description
The tomographic section thickness is evaluated by measuring the width of the image of an inclined aluminium
ramp at the intersection of the ramp with the slice. The width is defined as the Full Width at Half Maximum
(FWHM) of the baseline-corrected CT value profile. The influence of the reconstruction kernel and the influence
of the cone angle on the measured width are considered. The measurement is performed for two sets of scan
parameters, representing a typical head mode and a typical body mode. The evaluation is performed for at least
the outer slice of one edge, the outer slice of the other edge, and one of the central slices.
5.2 Common Parameters
Last Constancy Reference Measurement
Time 22/03/2021 12:25:14
Equipment
Slice Phantom 128058Slice
Parameters
Scan Type Sequence
Voltage 120 kV
Number of Images 3
Slice Width Reconstructed 5.00 mm
Collimation 32x0.6 mm
UHR false
Shaped Filter Standard
Sn Filter false
(continued)
© Siemens Healthcare GmbH, 2024 | 12/15/2023 11:38:18 AM Page 10 of 50Hospital Universitari Arnau de Vilanova | SOMATOM go.Sim | Serial Number: 128058 | Customer ID:
3000031240
Parameters
Window Width 500 HU
Window Center 50 HU
FoV 120 mm
5.3 Test Data
5.3.1 Typical body mode
Parameters
System A
Current 286 mA
Scan Time 0.5 s
Rotation Time 0.5 s
Body Region Body
Kernel Br40f
Result
Slice System A [mm] Status
Reference Tolerance
1 5.18 5.14 4.14 … 6.00 In Tol.
2 4.93 4.96 4.00 … 5.96 In Tol.
3 5.06 5.00 4.00 … 6.00 In Tol.
5.3.2 Typical head mode
© Siemens Healthcare GmbH, 2024 | 12/15/2023 11:38:18 AM Page 11 of 50Hospital Universitari Arnau de Vilanova | SOMATOM go.Sim | Serial Number: 128058 | Customer ID:
3000031240
Parameters
System A
Current 345 mA
Scan Time 1.0 s
Rotation Time 1.0 s
Body Region Head
Kernel Hr40f
Result
Slice System A [mm] Status
Reference Tolerance
1 5.07 5.10 4.10 … 6.00 In Tol.
2 4.90 4.93 4.00 … 5.93 In Tol.
3 5.03 4.98 4.00 … 5.98 In Tol.
© Siemens Healthcare GmbH, 2024 | 12/15/2023 11:38:18 AM Page 12 of 50Hospital Universitari Arnau de Vilanova | SOMATOM go.Sim | Serial Number: 128058 | Customer ID:
3000031240"#
  }
}