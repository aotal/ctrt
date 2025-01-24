

class TestData_homogeneity {
    bodypediatric Typicalbodypediatricmode_homogeneity
    head Typicalheadmode_homogeneity
    headpediatric Typicalpediatricheadmode_homogeneity
    body Typicalbodymode_homogeneity
    
}
   

class Typicalbodymode_homogeneity {
    parameters Parameter[] @description(#"
        Dentro de la sección typical body mode
    "#)

    resultadogeneral ResultwithReference[] @description(#"
        Water Value Results
    "#)

    resultados Slice[] @description(#"
        Dentro de la sección typical body mode. Agrupamos por Slices.
    "#)
}


class Typicalbodypediatricmode_homogeneity {
    parameters Parameter[] @description(#"
        Dentro de la sección Typical pediatric body mode
    "#)
    resultadogeneral ResultwithReference[] @description(#"
        Water Value Results
    "#)
    resultados Slice[] @description(#"
        Dentro de la sección typical pediatric body mode
    "#)
}

class Typicalheadmode_homogeneity {
    parameters Parameter[] @description(#"
        Dentro de la sección typical head mode
    "#)
    resultadogeneral ResultwithReference[] @description(#"
        Water Value Results
    "#)
    resultados Slice[] @description(#"
        Dentro de la sección typical head mode
    "#)
}

class Typicalpediatricheadmode_homogeneity {
    parameters Parameter[] @description(#"
        Dentro de la sección Typical pediatric head mode
    "#)
    resultadogeneral ResultwithReference[] @description(#"
        Water Value Results
    "#)
    resultados Slice[] @description(#"
        Dentro de la sección Typical pediatric head mode
    "#)
}

class Homogeneity_results{
    description Description
    commonParameters CommonParameters
    testdata TestData_homogeneity
}


function CTRT_Homogeneity_test(resume: string) -> Homogeneity_results {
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
  functions [CTRT_Homogeneity_test]
  args {
    resume #"6 Homogeneity (Constancy)
## 6 Homogeneity (Constancy)

#### 6.1 Test Description

The measurement is performed for four sets of scan parameters, representing a typical head mode, a typical
body mode, a typical pediatric body mode, and a typical pediatric head mode. The water value and homogeneity
are evaluated by measuring the mean CT number in five Regions of Interest (ROI) in the image of a cylindrical
water phantom with diameter 20 cm for all modes. The ROIs are located in the center and near the edge of the
water phantom, at 12 o'clock, 3 o'clock, 6 o'clock, and 9 o'clock. The water value is the CT number of the central
ROI. The homogeneity is the difference between each of the outer ROIs and the central ROI.

#### 6.2 Common Parameters

**Last Constancy Reference Measurement**

Time 22/03/2021 12:26:40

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
|Time|22/03/2021 12:26:40|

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


#### 6.3 Test Data

##### 6.3.1 Typical pediatric body mode

|Parameters|Col2|
|---|---|
||System A|
|Voltage|100 kV|
|Current|192 mA|
|Scan Time|0.5 s|
|Rotation Time|0.5 s|
|Body Region|Body|
|Kernel|Br40f|

|Radius of ROIs|Col2|
|---|---|
||[mm]|
|Radius of Central ROI|15.00|
|Radius of Peripheral ROI|10.00|


-----

3000031240

|Water Value Results|Col2|Col3|Col4|
|---|---|---|---|
|Slice|Water Value Results for System A [HU]|||
|||Reference|Tolerance|
|1|-0.70|0.06|-3.94 … 4.00|
|2|-0.62|0.71|-3.29 … 4.00|
|3|-0.72|0.68|-3.32 … 4.00|


**6.3.1.1** **Results for System A**

|Slice 1|Col2|Col3|Col4|
|---|---|---|---|
|Position|Result [HU]|||
|||Reference|Tolerance|
|Center|-0.70|0.06|-3.94 … 4.00|
|Diff.3|0.80|-0.01|-2.01 … 1.99|
|Diff.6|1.15|-0.18|-2.18 … 1.82|
|Diff.9|0.78|0.16|-1.84 … 2.16|
|Diff.12|1.13|0.21|-1.79 … 2.21|

|Slice 2|Col2|Col3|Col4|
|---|---|---|---|
|Position|Result [HU]|||
|||Reference|Tolerance|
|Center|-0.62|0.71|-3.29 … 4.00|
|Diff.3|0.64|-0.47|-2.47 … 1.53|
|Diff.6|0.83|-0.30|-2.30 … 1.70|
|Diff.9|0.90|-0.59|-2.59 … 1.41|
|Diff.12|0.81|-0.55|-2.55 … 1.45|


-----

3000031240

|Slice 3|Col2|Col3|Col4|
|---|---|---|---|
|Position|Result [HU]|||
|||Reference|Tolerance|
|Center|-0.72|0.68|-3.32 … 4.00|
|Diff.3|0.46|-0.98|-2.98 … 1.02|
|Diff.6|0.23|-0.58|-2.58 … 1.42|
|Diff.9|0.25|-0.71|-2.71 … 1.29|
|Diff.12|0.42|-0.62|-2.62 … 1.38|


##### 6.3.2 Typical head mode

**Parameters**

Voltage

Current

Scan Time

Rotation Time

Body Region

Kernel

**Radius of ROIs**

(continued)

|Parameters|Col2|
|---|---|
||System A|
|Voltage|120 kV|
|Current|345 mA|
|Scan Time|1.0 s|
|Rotation Time|1.0 s|
|Body Region|Head|
|Kernel|Hr40f|

|Radius of ROIs|Col2|
|---|---|
||[mm]|


-----

3000031240

|Radius of Central ROI|10.00|
|---|---|
|Radius of Peripheral ROI|10.00|

|Water Value Results|Col2|Col3|Col4|
|---|---|---|---|
|Slice|Water Value Results for System A [HU]|||
|||Reference|Tolerance|
|1|-1.80|-0.89|-4.00 … 3.11|
|2|-1.81|-1.47|-4.00 … 2.53|
|3|-2.35|-1.70|-4.00 … 2.30|


**6.3.2.1** **Results for System A**

|Slice 1|Col2|Col3|Col4|
|---|---|---|---|
|Position|Result [HU]|||
|||Reference|Tolerance|
|Center|-1.80|-0.89|-4.00 … 3.11|
|Diff.3|1.25|0.38|-1.62 … 2.38|
|Diff.6|1.49|0.61|-1.39 … 2.61|
|Diff.9|1.28|0.48|-1.52 … 2.48|
|Diff.12|1.16|0.25|-1.75 … 2.25|


-----

3000031240

|Slice 2|Col2|Col3|Col4|
|---|---|---|---|
|Position|Result [HU]|||
|||Reference|Tolerance|
|Center|-1.81|-1.47|-4.00 … 2.53|
|Diff.3|1.29|0.94|-1.06 … 2.94|
|Diff.6|1.33|0.89|-1.11 … 2.89|
|Diff.9|1.18|0.87|-1.13 … 2.87|
|Diff.12|1.14|0.83|-1.17 … 2.83|

|Slice 3|Col2|Col3|Col4|
|---|---|---|---|
|Position|Result [HU]|||
|||Reference|Tolerance|
|Center|-2.35|-1.70|-4.00 … 2.30|
|Diff.3|1.66|0.67|-1.33 … 2.67|
|Diff.6|1.53|0.76|-1.24 … 2.76|
|Diff.9|1.48|0.78|-1.22 … 2.78|
|Diff.12|1.46|0.84|-1.16 … 2.84|


##### 6.3.3 Typical pediatric head mode

**Parameters**

Voltage

Current

(continued)

|Parameters|Col2|
|---|---|
||System A|
|Voltage|100 kV|
|Current|256 mA|


-----

3000031240

|Parameters|Col2|
|---|---|
||System A|
|Scan Time|1.0 s|
|Rotation Time|1.0 s|
|Body Region|Head|
|Kernel|Hr40f|

|Radius of ROIs|Col2|
|---|---|
||[mm]|
|Radius of Central ROI|10.00|
|Radius of Peripheral ROI|10.00|

|Water Value Results|Col2|Col3|Col4|
|---|---|---|---|
|Slice|Water Value Results for System A [HU]|||
|||Reference|Tolerance|
|1|-1.20|-0.68|-4.00 … 3.32|
|2|-1.26|-0.17|-4.00 … 3.83|
|3|-1.44|-0.40|-4.00 … 3.60|


**6.3.3.1** **Results for System A**


-----

3000031240

|Slice 1|Col2|Col3|Col4|
|---|---|---|---|
|Position|Result [HU]|||
|||Reference|Tolerance|
|Center|-1.20|-0.68|-4.00 … 3.32|
|Diff.3|0.64|-0.13|-2.13 … 1.87|
|Diff.6|0.22|-0.08|-2.08 … 1.92|
|Diff.9|0.46|0.06|-1.94 … 2.06|
|Diff.12|0.33|-0.10|-2.10 … 1.90|

|Slice 2|Col2|Col3|Col4|
|---|---|---|---|
|Position|Result [HU]|||
|||Reference|Tolerance|
|Center|-1.26|-0.17|-4.00 … 3.83|
|Diff.3|0.47|-0.61|-2.61 … 1.39|
|Diff.6|0.25|-0.70|-2.70 … 1.30|
|Diff.9|0.33|-0.56|-2.56 … 1.44|
|Diff.12|0.43|-0.50|-2.50 … 1.50|

|Slice 3|Col2|Col3|Col4|
|---|---|---|---|
|Position|Result [HU]|||
|||Reference|Tolerance|
|Center|-1.44|-0.40|-4.00 … 3.60|
|Diff.3|0.22|-1.07|-3.07 … 0.93|
|Diff.6|0.15|-0.98|-2.98 … 1.02|


(continued)


-----

3000031240

|Slice 3|Col2|Col3|Col4|
|---|---|---|---|
|Position|Result [HU]|||
|||Reference|Tolerance|
|Diff.9|-0.02|-0.56|-2.56 … 1.44|
|Diff.12|0.02|-0.73|-2.73 … 1.27|


##### 6.3.4 Typical body mode

|Parameters|Col2|
|---|---|
||System A|
|Voltage|120 kV|
|Current|286 mA|
|Scan Time|0.5 s|
|Rotation Time|0.5 s|
|Body Region|Body|
|Kernel|Br40f|

|Radius of ROIs|Col2|
|---|---|
||[mm]|
|Radius of Central ROI|10.00|
|Radius of Peripheral ROI|10.00|


-----

3000031240

|Water Value Results|Col2|Col3|Col4|
|---|---|---|---|
|Slice|Water Value Results for System A [HU]|||
|||Reference|Tolerance|
|1|-0.76|-0.48|-4.00 … 3.52|
|2|-1.43|-0.26|-4.00 … 3.74|
|3|-1.33|-0.80|-4.00 … 3.20|


**6.3.4.1** **Results for System A**

|Slice 1|Col2|Col3|Col4|
|---|---|---|---|
|Position|Result [HU]|||
|||Reference|Tolerance|
|Center|-0.76|-0.48|-4.00 … 3.52|
|Diff.3|1.13|0.58|-1.42 … 2.58|
|Diff.6|0.86|0.72|-1.28 … 2.72|
|Diff.9|0.93|0.57|-1.43 … 2.57|
|Diff.12|1.04|0.44|-1.56 … 2.44|

|Slice 2|Col2|Col3|Col4|
|---|---|---|---|
|Position|Result [HU]|||
|||Reference|Tolerance|
|Center|-1.43|-0.26|-4.00 … 3.74|
|Diff.3|1.60|0.22|-1.78 … 2.22|
|Diff.6|1.62|0.40|-1.60 … 2.40|
|Diff.9|1.44|0.48|-1.52 … 2.48|
|Diff.12|1.62|0.21|-1.79 … 2.21|


-----

3000031240

|Slice 3|Col2|Col3|Col4|
|---|---|---|---|
|Position|Result [HU]|||
|||Reference|Tolerance|
|Center|-1.33|-0.80|-4.00 … 3.20|
|Diff.3|1.39|0.71|-1.29 … 2.71|
|Diff.6|0.87|0.77|-1.23 … 2.77|
|Diff.9|1.04|0.65|-1.35 … 2.65|
|Diff.12|1.17|0.77|-1.23 … 2.77|


-----"#
  }
}