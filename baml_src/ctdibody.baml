

class TestData_ctdibody {
    body Typicalbodymode_ctdibody
    bodypediatric Typicalbodypediatricmode_ctdibody
    
}
   

class Typicalbodymode_ctdibody {
    parameters Parameter[] @description(#"
        Dentro de la sección typical body mode
    "#)

    resultados CTDIair[] @description(#"
        Dentro de la sección typical body mode.
    "#)
}


class Typicalbodypediatricmode_ctdibody {
    parameters Parameter[] @description(#"
        Dentro de la sección Typical pediatric body mode
    "#)
    resultados CTDIair[] @description(#"
        Dentro de la sección typical pediatric body mode
    "#)
}

class Ctdibody_results{
    description Description
    commonParameters CommonParameters
    testdata TestData_ctdibody
}


function CTRT_Ctdibody_test(resume: string) -> Ctdibody_results {
    client Gemini
    prompt #"
    Extraer de este contenido. La salida debe ir en la forma y orden:
    - description: Descripción
    - commonParameters: Parámetros comunes
    - testdata: Hay 2 secciones:
        - Typical body mode: Parámetros y resultados
        - Typical pediatric body mode: Parámetros y resultados
        
    {{ resume }}
    {{ ctx.output_format }}
    "#
}

test vaibhav_resume {
  functions [CTRT_Ctdibody_test]
  args {
    resume #"13CTDI Body (Constancy)
Last Constancy Reference Measurement
Time 2021-03-22 12:45
13.1 Test Description
The CTDIw is evaluated from the dose integrated in a 10 cm ionization chamber for four sets of scan parameters,
representing a typical head mode, a typical body mode, a typical pediatric body mode, and a typical pediatric
head mode. For the head mode, a 16 cm PMMA phantom is used and for the body modes a 32 cm CTDI
phantom is used. For the measurement using Vector table, correction factors will be used to compensate the
deviation due to the eccentrical position of the phantom.
13.2 Common Parameters
Equipment
CTDI Body Phantom CTDI_B_171
Dosimeter 130934
CT-Ionisation Chamber 001270
Parameters
Scan Type Sequence
Collimation 32x0.6 mm
Scan Time 0.5 s
Rotation Time 0.5 s
UHR false
Shaped Filter Standard
(continued)
© Siemens Healthcare GmbH, 2024 | 12/15/2023 11:38:18 AM Page 45 of 50Hospital Universitari Arnau de Vilanova | SOMATOM go.Sim | Serial Number: 128058 | Customer ID:
3000031240
Parameters
Sn Filter false
Body Region Body
Window Center 0 HU
13.3 Test Data
13.3.1 Typical body mode
Parameters
System A
Voltage 120 kV
Current 286 mA
Number of Images 3
Slice Width Reconstructed 5.00 mm
Window Width 500 HU
FoV 400 mm
Kernel Br40f
DLP
DLP Center [mGy*cm] DLP Surface [mGy*cm] Result [mGy/100mAs] Status
Reference: 7.77
Tolerance: 6.21 … 9.21
14.30 mGy*cm 27.20 mGy*cm 8.34 OK
13.3.2 Typical pediatric body mode
© Siemens Healthcare GmbH, 2024 | 12/15/2023 11:38:18 AM Page 46 of 50Hospital Universitari Arnau de Vilanova | SOMATOM go.Sim | Serial Number: 128058 | Customer ID:
3000031240
Parameters
System A
Voltage 100 kV
Current 192 mA
DLP
DLP Center [mGy*cm] DLP Surface [mGy*cm] Result [mGy/100mAs] Status
Reference: 4.78
Tolerance: 3.83 … 5.63
5.70 mGy*cm 11.40 mGy*cm 5.15 OK
© Siemens Healthcare GmbH, 2024 | 12/15/2023 11:38:18 AM Page 47 of 50Hospital Universitari Arnau de Vilanova | SOMATOM go.Sim | Serial Number: 128058 | Customer ID:
3000031240"#
  }
}