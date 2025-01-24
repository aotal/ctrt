

class TestData_ctdihead {
    head Typicalheadmode_ctdihead
    headpediatric Typicalpediatricheadmode_ctdihead
    
}
   

class Typicalheadmode_ctdihead {
    parameters Parameter[] @description(#"
        Dentro de la sección Typical head mode encontramos los parámetros
    "#)
    resultados CTDI[] @description(#"
        Dentro de la sección Typical head mode
    "#)
}

class Typicalpediatricheadmode_ctdihead {
    parameters Parameter[] @description(#"
        Dentro de la sección Typical pediatric head mode
    "#)
    resultados CTDI[] @description(#"
        Dentro de la sección Typical pediatric head mode
    "#)
}

class Ctdihead_results{
    description Description
    commonParameters CommonParameters
    testdata TestData_ctdihead
}


function CTRT_Ctdihead_test(resume: string) -> Ctdihead_results {
    client Gemini
    prompt #"
    Extraer de este contenido. La salida debe ir en la forma y orden:
    - description: Descripción
    - commonParameters: Parámetros comunes
    - testdata: Hay 2 secciones:
        - Typical head mode: Parámetros y resultados
        - Typical pediatric head mode: Parámetros y resultados
    Agrupa por el término Slice
        
    {{ resume }}
    {{ ctx.output_format }}
    "#
}

test vaibhav_resume {
  functions [CTRT_Ctdihead_test]
  args {
    resume #"12CTDI Head (Constancy)
Last Constancy Reference Measurement
Time 2021-03-22 12:45
12.1 Test Description
The CTDIw is evaluated from the dose integrated in a 10 cm ionization chamber for four sets of scan parameters,
representing a typical head mode, a typical body mode, a typical pediatric body mode, and a typical pediatric
head mode. For the head mode, a 16 cm PMMA phantom is used and for the body modes a 32 cm CTDI
phantom is used. For the measurement using Vector table, correction factors will be used to compensate the
deviation due to the eccentrical position of the phantom.
12.2 Common Parameters
Equipment
CTDI Head phantom CTDI_H_171
Dosimeter 130934
CT-Ionisation Chamber 001270
Parameters
Scan Type Sequence
Collimation 32x0.6 mm
Scan Time 1.0 s
Rotation Time 1.0 s
UHR false
Shaped Filter Standard
(continued)
© Siemens Healthcare GmbH, 2024 | 12/15/2023 11:38:18 AM Page 42 of 50Hospital Universitari Arnau de Vilanova | SOMATOM go.Sim | Serial Number: 128058 | Customer ID:
3000031240
Parameters
Sn Filter false
Body Region Head
Window Center 0 HU
12.3 Test Data
12.3.1 Typical head mode
Parameters
System A
Voltage 120 kV
Current 345 mA
Number of Images 3
Slice Width Reconstructed 5.00 mm
Window Width 500 HU
FoV 250 mm
Kernel Hr40f
DLP
DLP Center [mGy*cm] DLP Surface [mGy*cm] Result [mGy/100mAs] Status
Reference: 16.63
Tolerance: 13.31 … 19.36
112.30 mGy*cm 119.10 mGy*cm 17.64 OK
12.3.2 Typical pediatric head mode
© Siemens Healthcare GmbH, 2024 | 12/15/2023 11:38:18 AM Page 43 of 50Hospital Universitari Arnau de Vilanova | SOMATOM go.Sim | Serial Number: 128058 | Customer ID:
3000031240
Parameters
System A
Voltage 100 kV
Current 256 mA
DLP
DLP Center [mGy*cm] DLP Surface [mGy*cm] Result [mGy/100mAs] Status
Reference: 10.60
Tolerance: 8.48 … 12.31
52.70 mGy*cm 56.60 mGy*cm 11.25 OK"#
  }
}