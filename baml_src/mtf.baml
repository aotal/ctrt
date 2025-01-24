

class TestData_mtf {
    bodypediatric Typicalbodypediatricmode_mtf
    head Typicalheadmode_mtf
    headpediatric Typicalpediatricheadmode_mtf
    body Typicalbodymode_mtf
    
}
   

class Typicalbodymode_mtf {
    parameters Parameter[] @description(#"
        Dentro de la sección typical body mode
    "#)

    resultados ResultwithReference[] @description(#"
        Dentro de la sección typical body mode.
    "#)
}


class Typicalbodypediatricmode_mtf {
    parameters Parameter[] @description(#"
        Dentro de la sección Typical pediatric body mode
    "#)
    resultados ResultwithReference[] @description(#"
        Dentro de la sección typical pediatric body mode
    "#)
}

class Typicalheadmode_mtf {
    parameters Parameter[] @description(#"
        Dentro de la sección typical head mode
    "#)
    resultados ResultwithReference[] @description(#"
        Dentro de la sección typical head mode
    "#)
}

class Typicalpediatricheadmode_mtf {
    parameters Parameter[] @description(#"
        Dentro de la sección Typical pediatric head mode
    "#)
    resultados ResultwithReference[] @description(#"
        Dentro de la sección Typical pediatric head mode
    "#)
}

class Mtf_results{
    description Description
    commonParameters CommonParameters
    testdata TestData_mtf
}


function CTRT_Mtf_test(resume: string) -> Mtf_results {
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
  functions [CTRT_Mtf_test]
  args {
    resume #"## 8 MTF (Constancy)

#### 8.1 Test Description

The High Contrast Resolution is determined by evaluating the image of a thin tungsten wire, which is slightly offcentered and aligned along the scanner axis. From the images of the wire, the point spread function is obtained
and the Modulation Transfer Function (MTF) is calculated as the Fourier Transformation of the point spread
function. The 50% and 10% value of the MTF are evaluated. The measurement is performed for five to six sets of
scan parameters, representing a typical head mode, a typical body mode, a typical pediatric body mode, a typical
pediatric head mode, the sharpest mode without UHR comb and, if available, the sharpest mode with UHR comb.

#### 8.2 Common Parameters

|Last Constancy Reference Measurement|Col2|
|---|---|
|Time|22/03/2021 12:29:27|

|Equipment|Col2|
|---|---|
|Wire Phantom|128058Wire|
|Wire Phantom Type|Wire in Air|

|Parameters|Col2|
|---|---|
|Scan Type|Sequence|
|UHR|false|
|Shaped Filter|Standard|
|Sn Filter|false|
|Window Width|100 HU|
|Window Center|30 HU|
|FoV|50 mm|


-----

3000031240


#### 8.3 Test Data

##### 8.3.1 Typical body mode

**Parameters**

Voltage

Current

Slice Width Reconstructed

Number of Images

Collimation

Scan Time

Rotation Time

Body Region

Kernel

**Results for System A**

Slice 50% [lp/cm]

2 **3.80**

##### 8.3.2 Typical pediatric body mode

|Parameters|Col2|
|---|---|
||System A|
|Voltage|120 kV|
|Current|286 mA|
|Slice Width Reconstructed|5.00 mm|
|Number of Images|3|
|Collimation|32x0.6 mm|
|Scan Time|0.5 s|
|Rotation Time|0.5 s|
|Body Region|Body|
|Kernel|Br40f|

|Results for System A|Col2|Col3|
|---|---|---|
|Slice|50% [lp/cm]|10% [lp/cm]|
||Reference: 3.79 Tolerance: 3.42 … 4.18|Reference: 6.25 Tolerance: 5.63 … 6.89|
|2|3.80|6.27|


-----

3000031240

|Parameters|Col2|
|---|---|
||System A|
|Voltage|100 kV|
|Current|192 mA|
|Slice Width Reconstructed|5.00 mm|
|Number of Images|3|
|Collimation|32x0.6 mm|
|Scan Time|0.5 s|
|Rotation Time|0.5 s|
|Body Region|Body|
|Kernel|Br40f|

|Results for System A|Col2|Col3|
|---|---|---|
|Slice|50% [lp/cm]|10% [lp/cm]|
||Reference: 3.80 Tolerance: 3.42 … 4.18|Reference: 6.26 Tolerance: 5.63 … 6.89|
|2|3.81|6.27|


##### 8.3.3 Typical head mode

**Parameters**

Voltage

Current

(continued)

|Parameters|Col2|
|---|---|
||System A|
|Voltage|120 kV|
|Current|345 mA|


-----

3000031240

|Parameters|Col2|
|---|---|
||System A|
|Slice Width Reconstructed|5.00 mm|
|Number of Images|3|
|Collimation|32x0.6 mm|
|Scan Time|1.0 s|
|Rotation Time|1.0 s|
|Body Region|Head|
|Kernel|Hr40f|

|Results for System A|Col2|Col3|
|---|---|---|
|Slice|50% [lp/cm]|10% [lp/cm]|
||Reference: 3.39 Tolerance: 3.07 … 3.75|Reference: 6.19 Tolerance: 5.57 … 6.81|
|2|3.38|6.19|


##### 8.3.4 Typical pediatric head mode

**Parameters**

Voltage

Current

Slice Width Reconstructed

(continued)

|Parameters|Col2|
|---|---|
||System A|
|Voltage|100 kV|
|Current|256 mA|
|Slice Width Reconstructed|5.00 mm|


-----

3000031240

|Parameters|Col2|
|---|---|
||System A|
|Number of Images|3|
|Collimation|32x0.6 mm|
|Scan Time|1.0 s|
|Rotation Time|1.0 s|
|Body Region|Head|
|Kernel|Hr40f|

|Results for System A|Col2|Col3|
|---|---|---|
|Slice|50% [lp/cm]|10% [lp/cm]|
||Reference: 3.38 Tolerance: 3.07 … 3.75|Reference: 6.19 Tolerance: 5.57 … 6.81|
|2|3.40|6.20|


##### 8.3.5 Sharpest mode

**Parameters**

Voltage

Current

Slice Width Reconstructed

Number of Images

(continued)

|Parameters|Col2|
|---|---|
||System A|
|Voltage|120 kV|
|Current|286 mA|
|Slice Width Reconstructed|5.00 mm|
|Number of Images|1|


-----

3000031240

|Parameters|Col2|
|---|---|
||System A|
|Collimation|1x5.0 mm|
|Scan Time|1.0 s|
|Rotation Time|1.0 s|
|Body Region|Body|
|Kernel|Hr68f|

|Results for System A|Col2|Col3|
|---|---|---|
|Slice|50% [lp/cm]|10% [lp/cm]|
||Reference: 11.63 Tolerance: 10.31 … 12.61|Reference: 14.44 Tolerance: 12.94 … 15.82|
|1|11.66|14.44|


-----

3000031240
"#
  }
}