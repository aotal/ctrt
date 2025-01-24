

class TestData_ctdidose {
    body Typicalbodymode_ctdidose
    bodypediatric Typicalbodypediatricmode_ctdidose
    head Typicalheadmode_ctdidose
    headpediatric Typicalpediatricheadmode_ctdidose
    
    
}
   

class Typicalbodymode_ctdidose {
    parameters Parameter[] @description(#"
        Dentro de la sección typical body mode
    "#)

    resultados CTDIair[] @description(#"
        Dentro de la sección typical body mode.
    "#)
}


class Typicalbodypediatricmode_ctdidose {
    parameters Parameter[] @description(#"
        Dentro de la sección Typical pediatric body mode
    "#)
    resultados CTDIair[] @description(#"
        Dentro de la sección typical pediatric body mode
    "#)
}

class Typicalheadmode_ctdidose {
    parameters Parameter[] @description(#"
        Dentro de la sección typical head mode
    "#)
    resultados CTDIair[] @description(#"
        Dentro de la sección typical head mode
    "#)
}

class Typicalpediatricheadmode_ctdidose {
    parameters Parameter[] @description(#"
        Dentro de la sección Typical pediatric head mode
    "#)
    resultados CTDIair[] @description(#"
        Dentro de la sección Typical pediatric head mode
    "#)
}

class Ctdidose_results{
    description Description
    commonParameters CommonParameters
    testdata TestData_ctdidose
}


function CTRT_Ctdidose_test(resume: string) -> Ctdidose_results {
    client Gemini
    prompt #"
    Extraer de este contenido. La salida debe ir en la forma y orden:
    - description: Descripción
    - commonParameters: Parámetros comunes
    - testdata: Hay 4 secciones:
        - Typical body mode: Parámetros y resultados
        - Typical pediatric body mode: Parámetros y resultados
        - Typical head mode: Parámetros y resultados
        - Typical pediatric head mode: Parámetros y resultados
    Agrupa por el término Slice
        
    {{ resume }}
    {{ ctx.output_format }}
    "#
}

test vaibhav_resume {
  functions [CTRT_Ctdidose_test]
  args {
    resume #"## 11CTDI Dose (Constancy)

**Last Constancy Reference Measurement**

Time 2021-03-22 12:45

#### 11.1 Test Description

The CTDIfreeAir is evaluated from the measured Dose Length Product (over 10 cm) in a typical head mode, a
typical body mode, a typical pediatric head mode, and a typical pediatric body mode.

#### 11.2 Common Parameters

**Equipment**

Dosimeter 130934

CT-Ionisation Chamber 001270

**Parameters**

Scan Type Sequence

Collimation 32x0.6 mm

UHR false

Shaped Filter Standard

Sn Filter false

#### 11.3 Test Data

##### 11.3.1 Typical body mode

|Last Constancy Reference Measurement|Col2|
|---|---|
|Time|2021-03-22 12:45|

|Equipment|Col2|
|---|---|
|Dosimeter|130934|
|CT-Ionisation Chamber|001270|

|Parameters|Col2|
|---|---|
|Scan Type|Sequence|
|Collimation|32x0.6 mm|
|UHR|false|
|Shaped Filter|Standard|
|Sn Filter|false|


-----

3000031240

|Parameters|Col2|
|---|---|
||System A|
|Voltage|120 kV|
|Current|286 mA|
|Number of Images|3|
|Slice Width Reconstructed|5.00 mm|
|Scan Time|0.5 s|
|Rotation Time|0.5 s|
|Body Region|Body|
|Window Width|350 HU|
|Window Center|50 HU|
|FoV|250 mm|
|Kernel|Br40f|

|DLP|Col2|Col3|
|---|---|---|
|DLP [mGy*cm]|Result [mGy/100mAs]|Status|
||Reference: 24.70 Tolerance: 19.76 … 28.84||
|70.88 mGy*cm|25.82|OK|


##### 11.3.2 Typical pediatric body mode

**Parameters**

Voltage

(continued)

|Parameters|Col2|
|---|---|
||System A|
|Voltage|100 kV|


-----

3000031240

|Parameters|Col2|
|---|---|
||System A|
|Current|192 mA|
|Scan Time|0.5 s|
|Rotation Time|0.5 s|
|Body Region|Body|

|DLP|Col2|Col3|
|---|---|---|
|DLP [mGy*cm]|Result [mGy/100mAs]|Status|
||Reference: 16.59 Tolerance: 13.27 … 19.25||
|32.01 mGy*cm|17.37|OK|


##### 11.3.3 Typical head mode

|Parameters|Col2|
|---|---|
||System A|
|Voltage|120 kV|
|Current|345 mA|
|Scan Time|1.0 s|
|Rotation Time|1.0 s|
|Body Region|Head|


-----

3000031240

|DLP|Col2|Col3|
|---|---|---|
|DLP [mGy*cm]|Result [mGy/100mAs]|Status|
||Reference: 24.82 Tolerance: 19.86 … 28.84||
|172.00 mGy*cm|25.97|OK|


##### 11.3.4 Typical pediatric head mode

|Parameters|Col2|
|---|---|
||System A|
|Voltage|100 kV|
|Current|256 mA|
|Scan Time|1.0 s|
|Rotation Time|1.0 s|
|Body Region|Head|

|DLP|Col2|Col3|
|---|---|---|
|DLP [mGy*cm]|Result [mGy/100mAs]|Status|
||Reference: 16.60 Tolerance: 13.28 … 19.25||
|85.43 mGy*cm|17.38|OK|


-----

3000031240"#
  }
}