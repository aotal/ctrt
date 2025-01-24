

class TestData_noise {
    bodypediatric Typicalbodypediatricmode_noise
    head Typicalheadmode_noise
    headpediatric Typicalpediatricheadmode_noise
    body Typicalbodymode_noise
    
}
   

class Typicalbodymode_noise {
    parameters Parameter[] @description(#"
        Dentro de la sección typical body mode
    "#)

    resultados ResultwithReference[] @description(#"
        Dentro de la sección typical body mode.
    "#)
}


class Typicalbodypediatricmode_noise {
    parameters Parameter[] @description(#"
        Dentro de la sección Typical pediatric body mode
    "#)
    resultados ResultwithReference[] @description(#"
        Dentro de la sección typical pediatric body mode
    "#)
}

class Typicalheadmode_noise {
    parameters Parameter[] @description(#"
        Dentro de la sección typical head mode
    "#)
    resultados ResultwithReference[] @description(#"
        Dentro de la sección typical head mode
    "#)
}

class Typicalpediatricheadmode_noise {
    parameters Parameter[] @description(#"
        Dentro de la sección Typical pediatric head mode
    "#)
    resultados ResultwithReference[] @description(#"
        Dentro de la sección Typical pediatric head mode
    "#)
}

class Noise_results{
    description Description
    commonParameters CommonParameters
    testdata TestData_noise
}


function CTRT_Noise_test(resume: string) -> Noise_results {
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
  functions [CTRT_Noise_test]
  args {
    resume #"## 7 Noise (Constancy)

#### 7.1 Test Description

The measurement is performed for four sets of scan parameters, representing a typical head mode, a typical
body mode, a typical pediatric body mode, and a typical pediatric head mode. The image noise is evaluated
measuring the standard deviation of CT numbers in a Region of Interest (ROI) in the image of a cylindrical water
phantom with diameter 20 cm for all modes. The ROI is located in the phantom center. To suppress the influence
of image inhomogeneity and ring artifacts, the evaluation is performed for the difference between images of two
succeeding scans.

#### 7.2 Common Parameters

**Last Constancy Reference Measurement**

Time 22/03/2021 12:28:16

**Equipment**

Water Phantom 128058Water

Water Phantom Large  
**Parameters**

Scan Type Sequence

Number of Images **3**

Slice Width Reconstructed **5.00 mm**

Collimation 32x0.6 mm

UHR false

Shaped Filter Standard

Sn Filter false

(continued)

|Last Constancy Reference Measurement|Col2|
|---|---|
|Time|22/03/2021 12:28:16|

|Equipment|Col2|
|---|---|
|Water Phantom|128058Water|
|Water Phantom Large|-|

|Parameters|Col2|
|---|---|
|Scan Type|Sequence|
|Number of Images|3|
|Slice Width Reconstructed|5.00 mm|
|Collimation|32x0.6 mm|
|UHR|false|
|Shaped Filter|Standard|
|Sn Filter|false|


-----

3000031240

|Parameters|Col2|
|---|---|
|Window Width|500 HU|
|Window Center|0 HU|
|FoV|250 mm|


#### 7.3 Test Data

##### 7.3.1 Typical pediatric body mode

**Parameters**

Voltage

Current

Scan Time

Rotation Time

Body Region

Kernel

Radius of ROIs

**Result**

Slice Results for System A [HU]

1 **7.48**

2 **7.55**

(continued)

|Parameters|Col2|
|---|---|
||System A|
|Voltage|100 kV|
|Current|192 mA|
|Scan Time|0.5 s|
|Rotation Time|0.5 s|
|Body Region|Body|
|Kernel|Br40f|
|Radius of ROIs|40 mm|

|Result|Col2|Col3|Col4|Col5|
|---|---|---|---|---|
|Slice|Results for System A [HU]|||Status|
|||Reference|Tolerance||
|1|7.48|7.87|7.08 … 8.65|In Tol.|
|2|7.55|7.84|7.06 … 8.62|In Tol.|


-----

3000031240

|Result|Col2|Col3|Col4|Col5|
|---|---|---|---|---|
|Slice|Results for System A [HU]|||Status|
|||Reference|Tolerance||
|3|7.41|7.73|6.96 … 8.50|In Tol.|


##### 7.3.2 Typical head mode

|Parameters|Col2|
|---|---|
||System A|
|Voltage|120 kV|
|Current|345 mA|
|Scan Time|1.0 s|
|Rotation Time|1.0 s|
|Body Region|Head|
|Kernel|Hr40f|
|Radius of ROIs|40 mm|

|Result|Col2|Col3|Col4|Col5|
|---|---|---|---|---|
|Slice|Results for System A [HU]|||Status|
|||Reference|Tolerance||
|1|3.32|3.39|3.05 … 3.73|In Tol.|
|2|3.38|3.31|2.98 … 3.64|In Tol.|
|3|3.34|3.41|3.07 … 3.75|In Tol.|


-----

3000031240


##### 7.3.3 Typical pediatric head mode

**Parameters**

Voltage

Current

Scan Time

Rotation Time

Body Region

Kernel

Radius of ROIs

**Result**

Slice Results for System A [HU]

1 **4.87**

2 **4.92**

3 **4.75**

##### 7.3.4 Typical body mode

**Parameters**

(continued)

|Parameters|Col2|
|---|---|
||System A|
|Voltage|100 kV|
|Current|256 mA|
|Scan Time|1.0 s|
|Rotation Time|1.0 s|
|Body Region|Head|
|Kernel|Hr40f|
|Radius of ROIs|40 mm|

|Result|Col2|Col3|Col4|Col5|
|---|---|---|---|---|
|Slice|Results for System A [HU]|||Status|
|||Reference|Tolerance||
|1|4.87|4.97|4.47 … 5.47|In Tol.|
|2|4.92|5.12|4.61 … 5.61|In Tol.|
|3|4.75|4.99|4.49 … 5.49|In Tol.|

|Parameters|Col2|
|---|---|
||System A|


-----

3000031240

|Voltage|120 kV|
|---|---|
|Current|286 mA|
|Scan Time|0.5 s|
|Rotation Time|0.5 s|
|Body Region|Body|
|Kernel|Br40f|
|Radius of ROIs|40 mm|

|Result|Col2|Col3|Col4|Col5|
|---|---|---|---|---|
|Slice|Results for System A [HU]|||Status|
|||Reference|Tolerance||
|1|4.91|5.03|4.53 … 5.53|In Tol.|
|2|4.85|4.82|4.34 … 5.30|In Tol.|
|3|4.64|4.83|4.35 … 5.31|In Tol.|


-----

3000031240"#
  }
}