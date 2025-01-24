

class TestData_contrast {

    body Typicalbodymode_contrast
    
}
   

class Typicalbodymode_contrast {
    parameters Parameter[] @description(#"
        Dentro de la sección typical body mode
    "#)

    resultados Contrast[] @description(#"
        Dentro de la sección typical body mode.
    "#)
}

class Contrast_results{
    description Description
    commonParameters CommonParameters
    testdata TestData_contrast
}


function CTRT_Contrast_test(resume: string) -> Contrast_results {
    client Gemini
    prompt #"
    Extraer de la parte de este contenido el capítulo 9 Contrast, si existe el capítulo. La salida debe ir en la forma y orden:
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
  functions [CTRT_Contrast_test]
  args {
    resume #"## 9 Contrast (Constancy)

#### 9.1 Test Description

Contrast Scale is evaluated from the mean CT numbers in a central Region of Interest (ROI), measured from a
scan of a cylindrical water phantom of 20 cm diameter and a scan without phantom. Attenuation coefficients of 0
1/cm for air and 0.192 1/cm for water are taken for the evaluation. Evaluation is performed for a typical body
mode.

#### 9.2 Common Parameters

**Last Constancy Reference Measurement**

Time 22/03/2021 12:30:13

**Equipment**

Water Phantom 128058Water

#### 9.3 Test Data

##### 9.3.1 Typical body mode

**Parameters**

System A

Scan Type Sequence

Voltage **120 kV**

Current **286 mA**

Slice Width Reconstructed **5.00 mm**

Number of Images **3**

Collimation 32x0.6 mm

(continued)

|Last Constancy Reference Measurement|Col2|
|---|---|
|Time|22/03/2021 12:30:13|

|Equipment|Col2|
|---|---|
|Water Phantom|128058Water|

|Parameters|Col2|
|---|---|
||System A|
|Scan Type|Sequence|
|Voltage|120 kV|
|Current|286 mA|
|Slice Width Reconstructed|5.00 mm|
|Number of Images|3|
|Collimation|32x0.6 mm|


-----

3000031240

|Parameters|Col2|
|---|---|
||System A|
|Scan Time|0.5 s|
|Rotation Time|0.5 s|
|UHR|false|
|Shaped Filter|Standard|
|Sn Filter|false|
|Body Region|Body|
|Window Width|500 HU|
|Window Center|0 HU|
|FoV|250 mm|
|Kernel|Br40f|


**9.3.1.1** **Single Source**

|Results for System A|Col2|Col3|Col4|Col5|
|---|---|---|---|---|
|Slice|Water [HU]|CT Air [HU]|Contrast Scale [1/HUcm]|Status|
||Tolerance: -4.00 … 4.00|Tolerance: -1,004.00 … -996.00|Tolerance: 0.0001890 … 0.000195 0||
|1|-1.22|-1,000.15|0.0001920|In Tol.|
|2|-1.27|-1,000.14|0.0001920|In Tol.|
|3|-1.20|-1,000.12|0.0001920|In Tol.|


-----

3000031240"#
  }
}