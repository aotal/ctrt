

class TestData_tube {
    parameters Parameter[] @description(#"
        Dentro de la sección typical body mode
    "#)

    resultados Tube[] @description(#"
        Dentro de la sección typical body mode.
    "#)
}

class Tube_results{
    description Description
    commonParameters CommonParameters
    testdata TestData_tube
}


function Tube_test(resume: string) -> Tube_results {
    client Gemini
    prompt #"
    Extraer de este contenido:
    - description: Descripción
    - commonParameters: Parámetros comunes
    - testdata: Datos de la prueba
        
    {{ resume }}
    {{ ctx.output_format }}
    "#
}

test vaibhav_resume {
  functions [Tube_test]
  args {
    resume #"14Tube Voltage (Constancy)
14.1 Test Description
Tube Voltage is measured with an internal voltage divider for scans with all nominal tube voltages.
14.2 Common Parameters
Last Constancy Reference Measurement
Time 22/03/2021 12:57:09
Parameters
Scan Type Sequence
Current 13 mA
Collimation 32x0.6 mm
Scan Time 0.5 s
Rotation Time 0.5 s
UHR false
Shaped Filter Standard
Sn Filter false
Body Region Body
14.3 Test Data
14.3.1 Single Source
© Siemens Healthcare GmbH, 2024 | 12/15/2023 11:38:18 AM Page 48 of 50Hospital Universitari Arnau de Vilanova | SOMATOM go.Sim | Serial Number: 128058 | Customer ID:
3000031240
System A
Voltage [kV] Current [mA] Result [kV] Status
Tolerance
140 13 139.98 126.00 … 154.00 In Tol.
120 13 119.98 108.00 … 132.00 In Tol.
70 13 69.97 63.00 … 77.00 In Tol."#
  }
}