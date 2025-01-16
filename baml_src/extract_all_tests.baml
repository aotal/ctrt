// Clase genérica para almacenar datos con unidades.
class ValueWithUnit {
  value float
  unit string
}

// Clase para almacenar tolerancias.
class Tolerance {
  lower_bound ValueWithUnit
  upper_bound ValueWithUnit
}

// Clase para resultados individuales.
class Result {
  metric string
  value ValueWithUnit
  tolerance Tolerance
  status string
}

class LightmarkerTest {
  test_name string
  description string
  last_measurement string
  results Result[]
}

// Define una clase que saque capítulos del texto. El input es un fichero markdown con capítulos anidados
// y el output es una lista de capítulos.

class Chapter {
  title string
  type string
  subchapters Chapter[]
}

// Clase principal para almacenar las pruebas.
class Test {
  test_name string
  description string
  last_calibration string
  Equipment map<string, string> // Equipamiento clave-valor.
  parameters map<string, string> // Parámetros clave-valor.
  results Result[] // Resultados.
}

function ExtractChapters(report: string) -> Chapter {
  client CustomGPT4oMini
  
  //  Usamos un prompt enriquecido con Jinja
  prompt #"
    Extrae los capítulos y subcapítulos del siguiente informe. Sigue estas reglas:

    1. Los capítulos tienen un título (`title`), un tipo (`type`), y pueden tener subcapítulos (`subchapters`).
    2. Los subcapítulos contienen:
       - Si el tipo es "Description", incluye el texto descriptivo.
       - Si el tipo es "Parameters", genera un mapa clave-valor basado en los datos proporcionados.
       - Si el tipo es "Test Data", utiliza las siguientes clases:
          - **ValueWithUnit** para almacenar valores con unidades.
          - **Tolerance** para almacenar límites (inferior y superior).
          - **Result** para almacenar métricas, valores, tolerancias y estado.
    3. Si hay múltiples niveles de subcapítulos, anida los resultados según corresponda.

    Aquí está el informe de entrada:
    {{ report }}

    Formato de salida esperado:
    {{ ctx.output_format }}
  "#
}

function FillChapterDetails(report: string, chapters: Chapter) -> Chapter {
  client CustomGPT4oMini
  
  //  Usamos un prompt enriquecido con Jinja
  prompt #"
    Utilizando el json {{ chapters }}, rellena los detalles de los capítulos y subcapítulos del siguiente informe. Sigue estas reglas:

    Input report:
    {{ report }}

       - Si el tipo es "Description", incluye el texto descriptivo obtenido de .
       - Si el tipo es "Parameters", genera un mapa clave-valor basado en los datos proporcionados.
       - Si el tipo es "Test Data", utiliza las siguientes clases:
          - **ValueWithUnit** para almacenar valores con unidades.
          - **Tolerance** para almacenar límites (inferior y superior).
          - **Result** para almacenar métricas, valores, tolerancias y estado.
    3. Si hay múltiples niveles de subcapítulos, anida los resultados según corresponda.

    {{ ctx.output_format }}
  "#
}

function FillChapterDetalles(chapter: Chapter, chapter_content: string) -> Chapter {
  client CustomGPT4oMini

  prompt #" Extrae los detalles del capítulo

  Estás procesando un capítulo de un informe técnico. Tu objetivo es extraer la información relevante del capítulo y estructurarla en un formato JSON.

  Aquí tienes la información del capítulo:

  * **Título:** {{ chapter.title }}
  * **Tipo:** {{ chapter.type }}
  * **Contenido del capítulo:** 
  {{ chapter_content }}

  Debes extraer la información del capítulo según su tipo:

  * **Si el tipo es "Description":**
      * Extrae el texto descriptivo del capítulo.
      * Guarda el texto en un objeto JSON con la estructura:
          ```json
          {
              "text": "texto descriptivo"
          }
          ```
  * **Si el tipo es "Parameters":**
      * Extrae los parámetros del capítulo. Los parámetros son pares clave-valor.
      * Guarda los parámetros en un objeto JSON con la estructura:
          ```json
          {
              "parameters": {
                  "clave1": "valor1",
                  "clave2": "valor2",
                  ...
              }
          }
          ```
  * **Si el tipo es "Test Data":**
      * Extrae los datos de las pruebas. Cada prueba tiene un nombre (`metric`), un valor (`value`), una tolerancia (`tolerance`) y un estado (`status`).
      * El valor y la tolerancia tienen un valor numérico y una unidad.
      * Guarda los datos de las pruebas en un objeto JSON con la estructura:
          ```json
          {
              "results": [
                  {
                      "metric": "nombre de la prueba",
                      "value": {
                          "value": valor numérico,
                          "unit": "unidad"
                      },
                      "tolerance": {
                          "lower_bound": {
                              "value": valor numérico,
                              "unit": "unidad"
                          },
                          "upper_bound": {
                              "value": valor numérico,
                              "unit": "unidad"
                          }
                      },
                      "status": "estado de la prueba"
                  },
                  ...
              ]
          }
          ```

  Formato de salida:

  ```json
  {{ ctx.output_format }}
  "#
}

test example_ctrt_report2 {
  functions [ExtractTest]
args {
    report #"
      Calibration
      Mode System A
      32x0.6mm 120kV 0.5s small (BASE) OK
      Tolerance: 4.00 ... 6.00 mm

      Lightmarker (Constancy)
      Description:
      The lightmarkers are aligned with the phantom.
      Result: 0.00 mm
      Tolerance: -2.00 ... 2.00 mm
      Status: OK

      Noise (Constancy)
      Description:
      Measurement of image noise using water phantom.
      Slice 1: 4.91 HU
      Tolerance: 4.50 ... 5.50 HU
      Status: In Tol.

      CTDI Dose (Constancy)
      Description:
      Measured radiation dose.
      DLP: 70.88 mGy*cm
      Tolerance: 60.00 ... 80.00 mGy*cm
      Status: OK
    "#
    section_name "Homogeneity"
  }
}

test chapters {
  functions [ExtractChapterDetails]
args {
    report #"#### SOMATOM go.Sim


-----

3000031240


## Constancy

|Demographical Data|Col2|Col3|Col4|Col5|Col6|
|---|---|---|---|---|---|
|Customer||System||Service||
|Customer Name|Institut Català de la Salut|Product Name|SOMATOM go.Sim|Tester Name|aotal|
|Customer ID|3000031240|Material Number|11061660|Service Center Name|Siemens Healthineers|
|Hospital Name|Hospital Universitari Arnau de Vilanova|Serial Number|128058|Street|Lluis Muntadas|
|Street||Equipment Number|1048871080|Street Number|5|
|Street Number||Modality|CT|Zip Code||
|Zip Code||Handed Over Date|3/18/2021|City|Cornella de Llobregat|
|City||Software Version|VA30A|District||
|District||||Country|ES|
|Country|ES|||Phone|919022700|
|Customer Phone Number|670929989|||Fax||
|||||E-Mail|atencioncliente s@siemens-he althineers.com|


-----

3000031240

|Summary|Col2|Col3|Col4|
|---|---|---|---|
|Function|Start Time|Result||
|Calibration|12/15/2023 11:38:30 AM||OK|
|Lightmarker (Constancy)|12/15/2023 11:45:29 AM||OK|
|Sagittal/Coronal Lightmarker (Constancy)|12/15/2023 11:45:46 AM||OK|
|Topogram Positioning (Constancy)|12/15/2023 11:46:17 AM||OK|
|Slice (Constancy)|12/15/2023 11:48:04 AM||OK|
|Homogeneity (Constancy)|12/15/2023 11:48:43 AM||OK|
|Noise (Constancy)|12/15/2023 11:50:13 AM||OK|
|MTF (Constancy)|12/15/2023 11:51:55 AM||OK|
|Contrast (Constancy)|12/15/2023 11:53:09 AM||OK|
|Table Positioning (Constancy)|12/15/2023 11:53:57 AM||Not OK|
|CTDI Dose (Constancy)|12/15/2023 12:04:34 PM||OK|
|CTDI Head (Constancy)|12/15/2023 12:22:02 PM||OK|
|CTDI Body (Constancy)|12/15/2023 12:30:53 PM||OK|
|Tube Voltage (Constancy)|12/15/2023 12:34:29 PM||OK|


Constancy

**Standard: IEC 61223-2-6 Edition 2**

|Serial Number|Col2|Col3|
|---|---|---|
|Component|Serial Number|Revision Level|
|Tube Assembly A|675032172|00|
|Tube Assembly B|--|--|


-----

3000031240

## Table of Contents

##### 1 Calibration 6

 2 Lightmarker (Constancy) 7 2.1 Test Description 7 2.2 Common Parameters 7 2.3 Test Data 7

 3 Sagittal/Coronal Lightmarker (Constancy) 8 3.1 Test Description 8 3.2 Common Parameters 8 3.3 Test Data 8

 4 Topogram Positioning (Constancy) 9 4.1 Test Description 9 4.2 Common Parameters 9 4.3 Test Data 9

 5 Slice (Constancy) 10 5.1 Test Description 10 5.2 Common Parameters 10 5.3 Test Data 11

 6 Homogeneity (Constancy) 13 6.1 Test Description 13 6.2 Common Parameters 13 6.3 Test Data 14

 7 Noise (Constancy) 24 7.1 Test Description 24 7.2 Common Parameters 24 7.3 Test Data 25

 8 MTF (Constancy) 29 8.1 Test Description 29 8.2 Common Parameters 29 8.3 Test Data 30

 9 Contrast (Constancy) 35 9.1 Test Description 35 9.2 Common Parameters 35 9.3 Test Data 35

 10 Table Positioning (Constancy) 37 10.1 Test Description 37 10.2 Test Data 37

 11 CTDI Dose (Constancy) 38 11.1 Test Description 38 11.2 Common Parameters 38 11.3 Test Data 38

 12 CTDI Head (Constancy) 42 12.1 Test Description 42 12.2 Common Parameters 42 12.3 Test Data 43

 13 CTDI Body (Constancy) 45 13.1 Test Description 45 13.2 Common Parameters 45


-----

3000031240

##### 13.3 Test Data 46

 14 Tube Voltage (Constancy) 48 14.1 Test Description 48 14.2 Common Parameters 48 14.3 Test Data 48


-----

3000031240


## 1 Calibration

|Result|Col2|
|---|---|
|Mode|System A|
|32x0.6mm 120kV 0.5s small (BASE)|OK|
|32x0.6mm 120kV 0.5s large|OK|
|32x0.6mm (Sn) 100kV 0.5s small (BASE)|OK|
|32x0.6mm (Sn) 100kV 0.5s large|OK|
|1x5mm 120kV 0.5s small (BASE)|OK|
|1x10mm 120kV 0.5s small (BASE)|OK|
|1x10mm 120kV 0.5s large|OK|
|3x5mm 120kV 0.5s small (BASE)|OK|
|3x5mm 120kV 0.5s large|OK|
|3x3mm 120kV 0.5s small (BASE)|OK|
|3x3mm 120kV 0.5s large|OK|
|6x0.6mm 130kV 1.0s small (BASE)|OK|


-----

3000031240

## 2 Lightmarker (Constancy)

#### 2.1 Test Description

For the test of the lightmarkers, the system phantom is centered and aligned so that the lightmarkers hit the
engraved notches on the phantom. From the image of the phantom, scanned with narrow collimation, the
congruence of the engraved notches with the scan plane, as well as the sagittal and coronal planes, are tested.

#### 2.2 Common Parameters

**Last Constancy Reference Measurement**

Time 22/03/2021 12:20:32

**Equipment**

Slice Phantom 128058Slice

#### 2.3 Test Data

|Last Constancy Reference Measurement|Col2|
|---|---|
|Time|22/03/2021 12:20:32|

|Equipment|Col2|
|---|---|
|Slice Phantom|128058Slice|

|Result|Col2|Col3|
|---|---|---|
|Mode Description|Result [mm]|Status|
||Tolerance: -2.00 … 2.00||
|120kV; 32x0.6mm; Body; Aa|0.00|OK|


-----

3000031240

## 3 Sagittal/Coronal Lightmarker
 (Constancy)

#### 3.1 Test Description

For the test of the lightmarkers, the system phantom is centered and aligned so that the lightmarkers hit the
engraved notches on the phantom. From the image of the phantom, scanned with narrow collimation, the
congruence of the engraved notches with the scan plane, as well as the sagittal and coronal planes, are tested.

#### 3.2 Common Parameters

**Last Constancy Reference Measurement**

Time 22/03/2021 12:22:18

**Equipment**

Slice Phantom 128058Slice

#### 3.3 Test Data

|Last Constancy Reference Measurement|Col2|
|---|---|
|Time|22/03/2021 12:22:18|

|Equipment|Col2|
|---|---|
|Slice Phantom|128058Slice|

|Result|Col2|Col3|Col4|
|---|---|---|---|
|Mode Description|Sagittal Lightmarker [mm]|Coronal Lightmarker [mm]|Status|
||Tolerance: -2.00 … 2.00|Tolerance: -2.00 … 2.00||
|120kV; 32x0.6mm; Body; Aa|0.00|1.00|OK|


-----

3000031240

## 4 Topogram Positioning (Constancy)

#### 4.1 Test Description

In the Topogram image of the system phantom, the position of a tomogram scan with narrow collimation is
selected for the engraved notches in the phantom. From the recorded tomogram image of the phantom, the
congruence of the engraved notches with the scan plane is inspected.

#### 4.2 Common Parameters

**Last Constancy Reference Measurement**

Time 22/03/2021 12:24:35

**Equipment**

Slice Phantom 128058Slice

#### 4.3 Test Data

|Last Constancy Reference Measurement|Col2|
|---|---|
|Time|22/03/2021 12:24:35|

|Equipment|Col2|
|---|---|
|Slice Phantom|128058Slice|

|Result|Col2|Col3|
|---|---|---|
|Mode Description|Result [mm]|Status|
||Tolerance: -2.00 … 2.00||
|120kV; 32x0.6mm; Body; Aa; Evaluation|0.00|OK|


-----

3000031240

## 5 Slice (Constancy)

#### 5.1 Test Description

The tomographic section thickness is evaluated by measuring the width of the image of an inclined aluminium
ramp at the intersection of the ramp with the slice. The width is defined as the Full Width at Half Maximum
(FWHM) of the baseline-corrected CT value profile. The influence of the reconstruction kernel and the influence
of the cone angle on the measured width are considered. The measurement is performed for two sets of scan
parameters, representing a typical head mode and a typical body mode. The evaluation is performed for at least
the outer slice of one edge, the outer slice of the other edge, and one of the central slices.

#### 5.2 Common Parameters

**Last Constancy Reference Measurement**

Time 22/03/2021 12:25:14

**Equipment**

Slice Phantom 128058Slice

**Parameters**

Scan Type Sequence

Voltage **120 kV**

Number of Images **3**

Slice Width Reconstructed **5.00 mm**

Collimation 32x0.6 mm

UHR false

Shaped Filter Standard

Sn Filter false

(continued)

|Last Constancy Reference Measurement|Col2|
|---|---|
|Time|22/03/2021 12:25:14|

|Equipment|Col2|
|---|---|
|Slice Phantom|128058Slice|

|Parameters|Col2|
|---|---|
|Scan Type|Sequence|
|Voltage|120 kV|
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
|Window Center|50 HU|
|FoV|120 mm|


#### 5.3 Test Data

##### 5.3.1 Typical body mode

**Parameters**

Current

Scan Time

Rotation Time

Body Region

Kernel

**Result**

Slice System A [mm]

1 **5.18**

2 **4.93**

3 **5.06**

##### 5.3.2 Typical head mode

|Parameters|Col2|
|---|---|
||System A|
|Current|286 mA|
|Scan Time|0.5 s|
|Rotation Time|0.5 s|
|Body Region|Body|
|Kernel|Br40f|

|Result|Col2|Col3|Col4|Col5|
|---|---|---|---|---|
|Slice|System A [mm]|||Status|
|||Reference|Tolerance||
|1|5.18|5.14|4.14 … 6.00|In Tol.|
|2|4.93|4.96|4.00 … 5.96|In Tol.|
|3|5.06|5.00|4.00 … 6.00|In Tol.|


-----

3000031240

|Parameters|Col2|
|---|---|
||System A|
|Current|345 mA|
|Scan Time|1.0 s|
|Rotation Time|1.0 s|
|Body Region|Head|
|Kernel|Hr40f|

|Result|Col2|Col3|Col4|Col5|
|---|---|---|---|---|
|Slice|System A [mm]|||Status|
|||Reference|Tolerance||
|1|5.07|5.10|4.10 … 6.00|In Tol.|
|2|4.90|4.93|4.00 … 5.93|In Tol.|
|3|5.03|4.98|4.00 … 5.98|In Tol.|


-----

3000031240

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


-----

3000031240

## 7 Noise (Constancy)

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

3000031240

## 8 MTF (Constancy)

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

## 9 Contrast (Constancy)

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

3000031240

## 10Table Positioning (Constancy)

#### 10.1 Test Description

The patient table is automatically moved forwards and backwards over 30 cm in continuous movement and
stepwise movement. After each series of movements, the distance is measured with a ruler.

**Last Constancy Reference Measurement**

Time 22/03/2021 12:38:06

#### 10.2 Test Data

|Last Constancy Reference Measurement|Col2|
|---|---|
|Time|22/03/2021 12:38:06|

|Result|Col2|Col3|Col4|Col5|
|---|---|---|---|---|
|Position|Continuous Move [mm]||Stepwise Move [mm]||
|||Tolerance||Tolerance|
|Position 1|-300.00|-301.00 … -299.00|-300.00|-301.00 … -299.00|
|Position 2|300.00|-1.00 … 1.00|-300.00|-1.00 … 1.00|
|Position 3|300.00|299.00 … 301.00|300.00|299.00 … 301.00|
|Position 4|-300.00|-1.00 … 1.00|300.00|-1.00 … 1.00|


-----

3000031240

## 11CTDI Dose (Constancy)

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

3000031240

## 12CTDI Head (Constancy)

**Last Constancy Reference Measurement**

Time 2021-03-22 12:45

#### 12.1 Test Description

The CTDIw is evaluated from the dose integrated in a 10 cm ionization chamber for four sets of scan parameters,
representing a typical head mode, a typical body mode, a typical pediatric body mode, and a typical pediatric
head mode. For the head mode, a 16 cm PMMA phantom is used and for the body modes a 32 cm CTDI
phantom is used. For the measurement using Vector table, correction factors will be used to compensate the
deviation due to the eccentrical position of the phantom.

#### 12.2 Common Parameters

**Equipment**

CTDI Head phantom CTDI_H_171

Dosimeter 130934

CT-Ionisation Chamber 001270

**Parameters**

Scan Type Sequence

Collimation 32x0.6 mm

Scan Time **1.0 s**

Rotation Time **1.0 s**

UHR false

Shaped Filter Standard

(continued)

|Last Constancy Reference Measurement|Col2|
|---|---|
|Time|2021-03-22 12:45|

|Equipment|Col2|
|---|---|
|CTDI Head phantom|CTDI_H_171|
|Dosimeter|130934|
|CT-Ionisation Chamber|001270|

|Parameters|Col2|
|---|---|
|Scan Type|Sequence|
|Collimation|32x0.6 mm|
|Scan Time|1.0 s|
|Rotation Time|1.0 s|
|UHR|false|
|Shaped Filter|Standard|


-----

3000031240

|Parameters|Col2|
|---|---|
|Sn Filter|false|
|Body Region|Head|
|Window Center|0 HU|


#### 12.3 Test Data

##### 12.3.1 Typical head mode

**Parameters**

Voltage

Current

Number of Images

Slice Width Reconstructed

Window Width

FoV

Kernel

**DLP**

DLP Center [mGy*cm] DLP Surface [mGy*cm]

**112.30 mGy*cm** **119.10 mGy*cm**

##### 12.3.2 Typical pediatric head mode

|Parameters|Col2|
|---|---|
||System A|
|Voltage|120 kV|
|Current|345 mA|
|Number of Images|3|
|Slice Width Reconstructed|5.00 mm|
|Window Width|500 HU|
|FoV|250 mm|
|Kernel|Hr40f|

|DLP|Col2|Col3|Col4|
|---|---|---|---|
|DLP Center [mGy*cm]|DLP Surface [mGy*cm]|Result [mGy/100mAs]|Status|
|||Reference: 16.63 Tolerance: 13.31 … 19.36||
|112.30 mGy*cm|119.10 mGy*cm|17.64|OK|


-----

3000031240

|Parameters|Col2|
|---|---|
||System A|
|Voltage|100 kV|
|Current|256 mA|

|DLP|Col2|Col3|Col4|
|---|---|---|---|
|DLP Center [mGy*cm]|DLP Surface [mGy*cm]|Result [mGy/100mAs]|Status|
|||Reference: 10.60 Tolerance: 8.48 … 12.31||
|52.70 mGy*cm|56.60 mGy*cm|11.25|OK|


-----

3000031240

## 13CTDI Body (Constancy)

**Last Constancy Reference Measurement**

Time 2021-03-22 12:45

#### 13.1 Test Description

The CTDIw is evaluated from the dose integrated in a 10 cm ionization chamber for four sets of scan parameters,
representing a typical head mode, a typical body mode, a typical pediatric body mode, and a typical pediatric
head mode. For the head mode, a 16 cm PMMA phantom is used and for the body modes a 32 cm CTDI
phantom is used. For the measurement using Vector table, correction factors will be used to compensate the
deviation due to the eccentrical position of the phantom.

#### 13.2 Common Parameters

**Equipment**

CTDI Body Phantom CTDI_B_171

Dosimeter 130934

CT-Ionisation Chamber 001270

**Parameters**

Scan Type Sequence

Collimation 32x0.6 mm

Scan Time **0.5 s**

Rotation Time **0.5 s**

UHR false

Shaped Filter Standard

(continued)

|Last Constancy Reference Measurement|Col2|
|---|---|
|Time|2021-03-22 12:45|

|Equipment|Col2|
|---|---|
|CTDI Body Phantom|CTDI_B_171|
|Dosimeter|130934|
|CT-Ionisation Chamber|001270|

|Parameters|Col2|
|---|---|
|Scan Type|Sequence|
|Collimation|32x0.6 mm|
|Scan Time|0.5 s|
|Rotation Time|0.5 s|
|UHR|false|
|Shaped Filter|Standard|


-----

3000031240

|Parameters|Col2|
|---|---|
|Sn Filter|false|
|Body Region|Body|
|Window Center|0 HU|


#### 13.3 Test Data

##### 13.3.1 Typical body mode

**Parameters**

Voltage

Current

Number of Images

Slice Width Reconstructed

Window Width

FoV

Kernel

**DLP**

DLP Center [mGy*cm] DLP Surface [mGy*cm]

**14.30 mGy*cm** **27.20 mGy*cm**

##### 13.3.2 Typical pediatric body mode

|Parameters|Col2|
|---|---|
||System A|
|Voltage|120 kV|
|Current|286 mA|
|Number of Images|3|
|Slice Width Reconstructed|5.00 mm|
|Window Width|500 HU|
|FoV|400 mm|
|Kernel|Br40f|

|DLP|Col2|Col3|Col4|
|---|---|---|---|
|DLP Center [mGy*cm]|DLP Surface [mGy*cm]|Result [mGy/100mAs]|Status|
|||Reference: 7.77 Tolerance: 6.21 … 9.21||
|14.30 mGy*cm|27.20 mGy*cm|8.34|OK|


-----

3000031240

|Parameters|Col2|
|---|---|
||System A|
|Voltage|100 kV|
|Current|192 mA|

|DLP|Col2|Col3|Col4|
|---|---|---|---|
|DLP Center [mGy*cm]|DLP Surface [mGy*cm]|Result [mGy/100mAs]|Status|
|||Reference: 4.78 Tolerance: 3.83 … 5.63||
|5.70 mGy*cm|11.40 mGy*cm|5.15|OK|


-----

3000031240


## 14Tube Voltage (Constancy)

#### 14.1 Test Description

Tube Voltage is measured with an internal voltage divider for scans with all nominal tube voltages.

#### 14.2 Common Parameters

**Last Constancy Reference Measurement**

Time 22/03/2021 12:57:09

**Parameters**

Scan Type Sequence

Current **13 mA**

Collimation 32x0.6 mm

Scan Time **0.5 s**

Rotation Time **0.5 s**

UHR false

Shaped Filter Standard

Sn Filter false

Body Region Body

#### 14.3 Test Data

##### 14.3.1 Single Source

|Last Constancy Reference Measurement|Col2|
|---|---|
|Time|22/03/2021 12:57:09|

|Parameters|Col2|
|---|---|
|Scan Type|Sequence|
|Current|13 mA|
|Collimation|32x0.6 mm|
|Scan Time|0.5 s|
|Rotation Time|0.5 s|
|UHR|false|
|Shaped Filter|Standard|
|Sn Filter|false|
|Body Region|Body|


-----

3000031240

|System A|Col2|Col3|Col4|Col5|
|---|---|---|---|---|
|Voltage [kV]|Current [mA]|Result [kV]||Status|
||||Tolerance||
|140|13|139.98|126.00 … 154.00|In Tol.|
|120|13|119.98|108.00 … 132.00|In Tol.|
|70|13|69.97|63.00 … 77.00|In Tol.|


-----

Siemens Healthcare Headquarters
Siemens Healthcare GmbH
Henkestr. 127
91052 Erlangen
Germany
Phone: +49 9131 84-0
siemens.com/healthcare


###### © Siemens Healthcare GmbH, 2024


-----


    "#
  }
}

// Prueba de la función con una entrada del informe CTRT.pdf.
test Test {
  functions [ExtractTest]
  args {
    report #"SOMATOM go.Sim
Constancy
Serial Number: 128058
Hospital Universitari Arnau de VilanovaHospital Universitari Arnau de Vilanova | SOMATOM go.Sim | Serial Number: 128058 | Customer ID:
3000031240
Constancy
Demographical Data
Customer System Service
Customer Institut Català Product SOMATOM Tester Name aotal
Name de la Salut Name go.Sim
Customer ID 3000031240 Material 11061660 Service Siemens
Number Center Name Healthineers
Hospital Hospital Serial 128058 Street Lluis Muntadas
Name Universitari Number
Arnau de
Vilanova
Street Equipment 1048871080 Street 5
Number Number
Street Modality CT Zip Code
Number
Zip Code Handed Over 3/18/2021 City Cornella de
Date Llobregat
City Software VA30A District
Version
District Country ES
Country ES Phone 919022700
Customer 670929989 Fax
Phone
Number
E-Mail atencioncliente
s@siemens-he
althineers.com
© Siemens Healthcare GmbH, 2024 | 12/15/2023 11:38:18 AM Page 2 of 50Hospital Universitari Arnau de Vilanova | SOMATOM go.Sim | Serial Number: 128058 | Customer ID:
3000031240
Summary
Function Start Time Result
Calibration 12/15/2023 11:38:30 AM OK
Lightmarker (Constancy) 12/15/2023 11:45:29 AM OK
Sagittal/Coronal Lightmarker (Constancy) 12/15/2023 11:45:46 AM OK
Topogram Positioning (Constancy) 12/15/2023 11:46:17 AM OK
Slice (Constancy) 12/15/2023 11:48:04 AM OK
Homogeneity (Constancy) 12/15/2023 11:48:43 AM OK
Noise (Constancy) 12/15/2023 11:50:13 AM OK
MTF (Constancy) 12/15/2023 11:51:55 AM OK
Contrast (Constancy) 12/15/2023 11:53:09 AM OK
Table Positioning (Constancy) 12/15/2023 11:53:57 AM Not OK
CTDI Dose (Constancy) 12/15/2023 12:04:34 PM OK
CTDI Head (Constancy) 12/15/2023 12:22:02 PM OK
CTDI Body (Constancy) 12/15/2023 12:30:53 PM OK
Tube Voltage (Constancy) 12/15/2023 12:34:29 PM OK
Constancy
Standard: IEC 61223-2-6 Edition 2
Serial Number
Component Serial Number Revision Level
Tube Assembly A 675032172 00
Tube Assembly B -- --
© Siemens Healthcare GmbH, 2024 | 12/15/2023 11:38:18 AM Page 3 of 50Hospital Universitari Arnau de Vilanova | SOMATOM go.Sim | Serial Number: 128058 | Customer ID:
3000031240
Table of Contents
1 Calibration 6
2 Lightmarker (Constancy) 7
2.1 Test Description 7
2.2 Common Parameters 7
2.3 Test Data 7
3 Sagittal/Coronal Lightmarker (Constancy) 8
3.1 Test Description 8
3.2 Common Parameters 8
3.3 Test Data 8
4 Topogram Positioning (Constancy) 9
4.1 Test Description 9
4.2 Common Parameters 9
4.3 Test Data 9
5 Slice (Constancy) 10
5.1 Test Description 10
5.2 Common Parameters 10
5.3 Test Data 11
6 Homogeneity (Constancy) 13
6.1 Test Description 13
6.2 Common Parameters 13
6.3 Test Data 14
7 Noise (Constancy) 24
7.1 Test Description 24
7.2 Common Parameters 24
7.3 Test Data 25
8 MTF (Constancy) 29
8.1 Test Description 29
8.2 Common Parameters 29
8.3 Test Data 30
9 Contrast (Constancy) 35
9.1 Test Description 35
9.2 Common Parameters 35
9.3 Test Data 35
10 Table Positioning (Constancy) 37
10.1 Test Description 37
10.2 Test Data 37
11 CTDI Dose (Constancy) 38
11.1 Test Description 38
11.2 Common Parameters 38
11.3 Test Data 38
12 CTDI Head (Constancy) 42
12.1 Test Description 42
12.2 Common Parameters 42
12.3 Test Data 43
13 CTDI Body (Constancy) 45
13.1 Test Description 45
13.2 Common Parameters 45
© Siemens Healthcare GmbH, 2024 | 12/15/2023 11:38:18 AM Page 4 of 50Hospital Universitari Arnau de Vilanova | SOMATOM go.Sim | Serial Number: 128058 | Customer ID:
3000031240
13.3 Test Data 46
14 Tube Voltage (Constancy) 48
14.1 Test Description 48
14.2 Common Parameters 48
14.3 Test Data 48
© Siemens Healthcare GmbH, 2024 | 12/15/2023 11:38:18 AM Page 5 of 50Hospital Universitari Arnau de Vilanova | SOMATOM go.Sim | Serial Number: 128058 | Customer ID:
3000031240
1 Calibration
Result
Mode System A
32x0.6mm 120kV 0.5s small (BASE) OK
32x0.6mm 120kV 0.5s large OK
32x0.6mm (Sn) 100kV 0.5s small (BASE) OK
32x0.6mm (Sn) 100kV 0.5s large OK
1x5mm 120kV 0.5s small (BASE) OK
1x10mm 120kV 0.5s small (BASE) OK
1x10mm 120kV 0.5s large OK
3x5mm 120kV 0.5s small (BASE) OK
3x5mm 120kV 0.5s large OK
3x3mm 120kV 0.5s small (BASE) OK
3x3mm 120kV 0.5s large OK
6x0.6mm 130kV 1.0s small (BASE) OK
© Siemens Healthcare GmbH, 2024 | 12/15/2023 11:38:18 AM Page 6 of 50Hospital Universitari Arnau de Vilanova | SOMATOM go.Sim | Serial Number: 128058 | Customer ID:
3000031240
2 Lightmarker (Constancy)
2.1 Test Description
For the test of the lightmarkers, the system phantom is centered and aligned so that the lightmarkers hit the
engraved notches on the phantom. From the image of the phantom, scanned with narrow collimation, the
congruence of the engraved notches with the scan plane, as well as the sagittal and coronal planes, are tested.
2.2 Common Parameters
Last Constancy Reference Measurement
Time 22/03/2021 12:20:32
Equipment
Slice Phantom 128058Slice
2.3 Test Data
Result
Mode Description Result [mm] Status
Tolerance: -2.00 … 2.00
120kV; 32x0.6mm; Body; Aa 0.00 OK
© Siemens Healthcare GmbH, 2024 | 12/15/2023 11:38:18 AM Page 7 of 50Hospital Universitari Arnau de Vilanova | SOMATOM go.Sim | Serial Number: 128058 | Customer ID:
3000031240
3 Sagittal/Coronal Lightmarker
(Constancy)
3.1 Test Description
For the test of the lightmarkers, the system phantom is centered and aligned so that the lightmarkers hit the
engraved notches on the phantom. From the image of the phantom, scanned with narrow collimation, the
congruence of the engraved notches with the scan plane, as well as the sagittal and coronal planes, are tested.
3.2 Common Parameters
Last Constancy Reference Measurement
Time 22/03/2021 12:22:18
Equipment
Slice Phantom 128058Slice
3.3 Test Data
Result
Sagittal Lightmarker Coronal Lightmarker
Mode Description Status
[mm] [mm]
Tolerance: -2.00 … 2.00 Tolerance: -2.00 … 2.00
120kV; 32x0.6mm;
0.00 1.00 OK
Body; Aa
© Siemens Healthcare GmbH, 2024 | 12/15/2023 11:38:18 AM Page 8 of 50Hospital Universitari Arnau de Vilanova | SOMATOM go.Sim | Serial Number: 128058 | Customer ID:
3000031240
4 Topogram Positioning (Constancy)
4.1 Test Description
In the Topogram image of the system phantom, the position of a tomogram scan with narrow collimation is
selected for the engraved notches in the phantom. From the recorded tomogram image of the phantom, the
congruence of the engraved notches with the scan plane is inspected.
4.2 Common Parameters
Last Constancy Reference Measurement
Time 22/03/2021 12:24:35
Equipment
Slice Phantom 128058Slice
4.3 Test Data
Result
Mode Description Result [mm] Status
Tolerance: -2.00 … 2.00
120kV; 32x0.6mm; Body; Aa;
0.00 OK
Evaluation
© Siemens Healthcare GmbH, 2024 | 12/15/2023 11:38:18 AM Page 9 of 50Hospital Universitari Arnau de Vilanova | SOMATOM go.Sim | Serial Number: 128058 | Customer ID:
3000031240
5 Slice (Constancy)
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
3000031240
6 Homogeneity (Constancy)
6.1 Test Description
The measurement is performed for four sets of scan parameters, representing a typical head mode, a typical
body mode, a typical pediatric body mode, and a typical pediatric head mode. The water value and homogeneity
are evaluated by measuring the mean CT number in five Regions of Interest (ROI) in the image of a cylindrical
water phantom with diameter 20 cm for all modes. The ROIs are located in the center and near the edge of the
water phantom, at 12 o'clock, 3 o'clock, 6 o'clock, and 9 o'clock. The water value is the CT number of the central
ROI. The homogeneity is the difference between each of the outer ROIs and the central ROI.
6.2 Common Parameters
Last Constancy Reference Measurement
Time 22/03/2021 12:26:40
Equipment
Water Phantom 128058Water
Water Phantom Large -
Parameters
Scan Type Sequence
Number of Images 3
Slice Width Reconstructed 5.00 mm
Collimation 32x0.6 mm
UHR false
Shaped Filter Standard
Sn Filter false
(continued)
© Siemens Healthcare GmbH, 2024 | 12/15/2023 11:38:18 AM Page 13 of 50Hospital Universitari Arnau de Vilanova | SOMATOM go.Sim | Serial Number: 128058 | Customer ID:
3000031240
Parameters
Window Width 500 HU
Window Center 0 HU
FoV 250 mm
6.3 Test Data
6.3.1 Typical pediatric body mode
Parameters
System A
Voltage 100 kV
Current 192 mA
Scan Time 0.5 s
Rotation Time 0.5 s
Body Region Body
Kernel Br40f
Radius of ROIs
[mm]
Radius of Central ROI 15.00
Radius of Peripheral ROI 10.00
© Siemens Healthcare GmbH, 2024 | 12/15/2023 11:38:18 AM Page 14 of 50Hospital Universitari Arnau de Vilanova | SOMATOM go.Sim | Serial Number: 128058 | Customer ID:
3000031240
Water Value Results
Slice Water Value Results for System A [HU]
Reference Tolerance
1 -0.70 0.06 -3.94 … 4.00
2 -0.62 0.71 -3.29 … 4.00
3 -0.72 0.68 -3.32 … 4.00
6.3.1.1 Results for System A
Slice 1
Position Result [HU]
Reference Tolerance
Center -0.70 0.06 -3.94 … 4.00
Diff.3 0.80 -0.01 -2.01 … 1.99
Diff.6 1.15 -0.18 -2.18 … 1.82
Diff.9 0.78 0.16 -1.84 … 2.16
Diff.12 1.13 0.21 -1.79 … 2.21
Slice 2
Position Result [HU]
Reference Tolerance
Center -0.62 0.71 -3.29 … 4.00
Diff.3 0.64 -0.47 -2.47 … 1.53
Diff.6 0.83 -0.30 -2.30 … 1.70
Diff.9 0.90 -0.59 -2.59 … 1.41
Diff.12 0.81 -0.55 -2.55 … 1.45
© Siemens Healthcare GmbH, 2024 | 12/15/2023 11:38:18 AM Page 15 of 50Hospital Universitari Arnau de Vilanova | SOMATOM go.Sim | Serial Number: 128058 | Customer ID:
3000031240
Slice 3
Position Result [HU]
Reference Tolerance
Center -0.72 0.68 -3.32 … 4.00
Diff.3 0.46 -0.98 -2.98 … 1.02
Diff.6 0.23 -0.58 -2.58 … 1.42
Diff.9 0.25 -0.71 -2.71 … 1.29
Diff.12 0.42 -0.62 -2.62 … 1.38
6.3.2 Typical head mode
Parameters
System A
Voltage 120 kV
Current 345 mA
Scan Time 1.0 s
Rotation Time 1.0 s
Body Region Head
Kernel Hr40f
Radius of ROIs
[mm]
(continued)
© Siemens Healthcare GmbH, 2024 | 12/15/2023 11:38:18 AM Page 16 of 50Hospital Universitari Arnau de Vilanova | SOMATOM go.Sim | Serial Number: 128058 | Customer ID:
3000031240
Radius of Central ROI 10.00
Radius of Peripheral ROI 10.00
Water Value Results
Slice Water Value Results for System A [HU]
Reference Tolerance
1 -1.80 -0.89 -4.00 … 3.11
2 -1.81 -1.47 -4.00 … 2.53
3 -2.35 -1.70 -4.00 … 2.30
6.3.2.1 Results for System A
Slice 1
Position Result [HU]
Reference Tolerance
Center -1.80 -0.89 -4.00 … 3.11
Diff.3 1.25 0.38 -1.62 … 2.38
Diff.6 1.49 0.61 -1.39 … 2.61
Diff.9 1.28 0.48 -1.52 … 2.48
Diff.12 1.16 0.25 -1.75 … 2.25
© Siemens Healthcare GmbH, 2024 | 12/15/2023 11:38:18 AM Page 17 of 50
(continued)Hospital Universitari Arnau de Vilanova | SOMATOM go.Sim | Serial Number: 128058 | Customer ID:
3000031240
Slice 2
Position Result [HU]
Reference Tolerance
Center -1.81 -1.47 -4.00 … 2.53
Diff.3 1.29 0.94 -1.06 … 2.94
Diff.6 1.33 0.89 -1.11 … 2.89
Diff.9 1.18 0.87 -1.13 … 2.87
Diff.12 1.14 0.83 -1.17 … 2.83
Slice 3
Position Result [HU]
Reference Tolerance
Center -2.35 -1.70 -4.00 … 2.30
Diff.3 1.66 0.67 -1.33 … 2.67
Diff.6 1.53 0.76 -1.24 … 2.76
Diff.9 1.48 0.78 -1.22 … 2.78
Diff.12 1.46 0.84 -1.16 … 2.84
6.3.3 Typical pediatric head mode
Parameters
System A
Voltage 100 kV
Current 256 mA
(continued)
© Siemens Healthcare GmbH, 2024 | 12/15/2023 11:38:18 AM Page 18 of 50Hospital Universitari Arnau de Vilanova | SOMATOM go.Sim | Serial Number: 128058 | Customer ID:
3000031240
Parameters
System A
Scan Time 1.0 s
Rotation Time 1.0 s
Body Region Head
Kernel Hr40f
Radius of ROIs
[mm]
Radius of Central ROI 10.00
Radius of Peripheral ROI 10.00
Water Value Results
Slice Water Value Results for System A [HU]
Reference Tolerance
1 -1.20 -0.68 -4.00 … 3.32
2 -1.26 -0.17 -4.00 … 3.83
3 -1.44 -0.40 -4.00 … 3.60
6.3.3.1 Results for System A
© Siemens Healthcare GmbH, 2024 | 12/15/2023 11:38:18 AM Page 19 of 50Hospital Universitari Arnau de Vilanova | SOMATOM go.Sim | Serial Number: 128058 | Customer ID:
3000031240
Slice 1
Position Result [HU]
Reference Tolerance
Center -1.20 -0.68 -4.00 … 3.32
Diff.3 0.64 -0.13 -2.13 … 1.87
Diff.6 0.22 -0.08 -2.08 … 1.92
Diff.9 0.46 0.06 -1.94 … 2.06
Diff.12 0.33 -0.10 -2.10 … 1.90
Slice 2
Position Result [HU]
Reference Tolerance
Center -1.26 -0.17 -4.00 … 3.83
Diff.3 0.47 -0.61 -2.61 … 1.39
Diff.6 0.25 -0.70 -2.70 … 1.30
Diff.9 0.33 -0.56 -2.56 … 1.44
Diff.12 0.43 -0.50 -2.50 … 1.50
Slice 3
Position Result [HU]
Reference Tolerance
Center -1.44 -0.40 -4.00 … 3.60
Diff.3 0.22 -1.07 -3.07 … 0.93
Diff.6 0.15 -0.98 -2.98 … 1.02
(continued)
© Siemens Healthcare GmbH, 2024 | 12/15/2023 11:38:18 AM Page 20 of 50Hospital Universitari Arnau de Vilanova | SOMATOM go.Sim | Serial Number: 128058 | Customer ID:
3000031240
Slice 3
Position Result [HU]
Reference Tolerance
Diff.9 -0.02 -0.56 -2.56 … 1.44
Diff.12 0.02 -0.73 -2.73 … 1.27
6.3.4 Typical body mode
Parameters
System A
Voltage 120 kV
Current 286 mA
Scan Time 0.5 s
Rotation Time 0.5 s
Body Region Body
Kernel Br40f
Radius of ROIs
[mm]
Radius of Central ROI 10.00
Radius of Peripheral ROI 10.00
© Siemens Healthcare GmbH, 2024 | 12/15/2023 11:38:18 AM Page 21 of 50Hospital Universitari Arnau de Vilanova | SOMATOM go.Sim | Serial Number: 128058 | Customer ID:
3000031240
Water Value Results
Slice Water Value Results for System A [HU]
Reference Tolerance
1 -0.76 -0.48 -4.00 … 3.52
2 -1.43 -0.26 -4.00 … 3.74
3 -1.33 -0.80 -4.00 … 3.20
6.3.4.1 Results for System A
Slice 1
Position Result [HU]
Reference Tolerance
Center -0.76 -0.48 -4.00 … 3.52
Diff.3 1.13 0.58 -1.42 … 2.58
Diff.6 0.86 0.72 -1.28 … 2.72
Diff.9 0.93 0.57 -1.43 … 2.57
Diff.12 1.04 0.44 -1.56 … 2.44
Slice 2
Position Result [HU]
Reference Tolerance
Center -1.43 -0.26 -4.00 … 3.74
Diff.3 1.60 0.22 -1.78 … 2.22
Diff.6 1.62 0.40 -1.60 … 2.40
Diff.9 1.44 0.48 -1.52 … 2.48
Diff.12 1.62 0.21 -1.79 … 2.21
© Siemens Healthcare GmbH, 2024 | 12/15/2023 11:38:18 AM Page 22 of 50Hospital Universitari Arnau de Vilanova | SOMATOM go.Sim | Serial Number: 128058 | Customer ID:
3000031240
Slice 3
Position Result [HU]
Reference Tolerance
Center -1.33 -0.80 -4.00 … 3.20
Diff.3 1.39 0.71 -1.29 … 2.71
Diff.6 0.87 0.77 -1.23 … 2.77
Diff.9 1.04 0.65 -1.35 … 2.65
Diff.12 1.17 0.77 -1.23 … 2.77
© Siemens Healthcare GmbH, 2024 | 12/15/2023 11:38:18 AM Page 23 of 50Hospital Universitari Arnau de Vilanova | SOMATOM go.Sim | Serial Number: 128058 | Customer ID:
3000031240
7 Noise (Constancy)
7.1 Test Description
The measurement is performed for four sets of scan parameters, representing a typical head mode, a typical
body mode, a typical pediatric body mode, and a typical pediatric head mode. The image noise is evaluated
measuring the standard deviation of CT numbers in a Region of Interest (ROI) in the image of a cylindrical water
phantom with diameter 20 cm for all modes. The ROI is located in the phantom center. To suppress the influence
of image inhomogeneity and ring artifacts, the evaluation is performed for the difference between images of two
succeeding scans.
7.2 Common Parameters
Last Constancy Reference Measurement
Time 22/03/2021 12:28:16
Equipment
Water Phantom 128058Water
Water Phantom Large -
Parameters
Scan Type Sequence
Number of Images 3
Slice Width Reconstructed 5.00 mm
Collimation 32x0.6 mm
UHR false
Shaped Filter Standard
Sn Filter false
(continued)
© Siemens Healthcare GmbH, 2024 | 12/15/2023 11:38:18 AM Page 24 of 50Hospital Universitari Arnau de Vilanova | SOMATOM go.Sim | Serial Number: 128058 | Customer ID:
3000031240
Parameters
Window Width 500 HU
Window Center 0 HU
FoV 250 mm
7.3 Test Data
7.3.1 Typical pediatric body mode
Parameters
System A
Voltage 100 kV
Current 192 mA
Scan Time 0.5 s
Rotation Time 0.5 s
Body Region Body
Kernel Br40f
Radius of ROIs 40 mm
Result
Slice Results for System A [HU] Status
Reference Tolerance
1 7.48 7.87 7.08 … 8.65 In Tol.
2 7.55 7.84 7.06 … 8.62 In Tol.
(continued)
© Siemens Healthcare GmbH, 2024 | 12/15/2023 11:38:18 AM Page 25 of 50Hospital Universitari Arnau de Vilanova | SOMATOM go.Sim | Serial Number: 128058 | Customer ID:
3000031240
Result
Slice Results for System A [HU] Status
Reference Tolerance
3 7.41 7.73 6.96 … 8.50 In Tol.
7.3.2 Typical head mode
Parameters
System A
Voltage 120 kV
Current 345 mA
Scan Time 1.0 s
Rotation Time 1.0 s
Body Region Head
Kernel Hr40f
Radius of ROIs 40 mm
Result
Slice Results for System A [HU] Status
Reference Tolerance
1 3.32 3.39 3.05 … 3.73 In Tol.
2 3.38 3.31 2.98 … 3.64 In Tol.
3 3.34 3.41 3.07 … 3.75 In Tol.
© Siemens Healthcare GmbH, 2024 | 12/15/2023 11:38:18 AM Page 26 of 50Hospital Universitari Arnau de Vilanova | SOMATOM go.Sim | Serial Number: 128058 | Customer ID:
3000031240
7.3.3 Typical pediatric head mode
Parameters
System A
Voltage 100 kV
Current 256 mA
Scan Time 1.0 s
Rotation Time 1.0 s
Body Region Head
Kernel Hr40f
Radius of ROIs 40 mm
Result
Slice Results for System A [HU] Status
Reference Tolerance
1 4.87 4.97 4.47 … 5.47 In Tol.
2 4.92 5.12 4.61 … 5.61 In Tol.
3 4.75 4.99 4.49 … 5.49 In Tol.
7.3.4 Typical body mode
Parameters
System A
(continued)
© Siemens Healthcare GmbH, 2024 | 12/15/2023 11:38:18 AM Page 27 of 50Hospital Universitari Arnau de Vilanova | SOMATOM go.Sim | Serial Number: 128058 | Customer ID:
3000031240
Voltage 120 kV
Current 286 mA
Scan Time 0.5 s
Rotation Time 0.5 s
Body Region Body
Kernel Br40f
Radius of ROIs 40 mm
Result
Slice Results for System A [HU] Status
Reference Tolerance
1 4.91 5.03 4.53 … 5.53 In Tol.
2 4.85 4.82 4.34 … 5.30 In Tol.
3 4.64 4.83 4.35 … 5.31 In Tol.
© Siemens Healthcare GmbH, 2024 | 12/15/2023 11:38:18 AM Page 28 of 50Hospital Universitari Arnau de Vilanova | SOMATOM go.Sim | Serial Number: 128058 | Customer ID:
3000031240
8 MTF (Constancy)
8.1 Test Description
The High Contrast Resolution is determined by evaluating the image of a thin tungsten wire, which is slightly off-
centered and aligned along the scanner axis. From the images of the wire, the point spread function is obtained
and the Modulation Transfer Function (MTF) is calculated as the Fourier Transformation of the point spread
function. The 50% and 10% value of the MTF are evaluated. The measurement is performed for five to six sets of
scan parameters, representing a typical head mode, a typical body mode, a typical pediatric body mode, a typical
pediatric head mode, the sharpest mode without UHR comb and, if available, the sharpest mode with UHR comb.
8.2 Common Parameters
Last Constancy Reference Measurement
Time 22/03/2021 12:29:27
Equipment
Wire Phantom 128058Wire
Wire Phantom Type Wire in Air
Parameters
Scan Type Sequence
UHR false
Shaped Filter Standard
Sn Filter false
Window Width 100 HU
Window Center 30 HU
FoV 50 mm
© Siemens Healthcare GmbH, 2024 | 12/15/2023 11:38:18 AM Page 29 of 50Hospital Universitari Arnau de Vilanova | SOMATOM go.Sim | Serial Number: 128058 | Customer ID:
3000031240
8.3 Test Data
8.3.1 Typical body mode
Parameters
System A
Voltage 120 kV
Current 286 mA
Slice Width Reconstructed 5.00 mm
Number of Images 3
Collimation 32x0.6 mm
Scan Time 0.5 s
Rotation Time 0.5 s
Body Region Body
Kernel Br40f
Results for System A
Slice 50% [lp/cm] 10% [lp/cm]
Reference: 3.79 Reference: 6.25
Tolerance: 3.42 … 4.18 Tolerance: 5.63 … 6.89
2 3.80 6.27
8.3.2 Typical pediatric body mode
© Siemens Healthcare GmbH, 2024 | 12/15/2023 11:38:18 AM Page 30 of 50
(continued)Hospital Universitari Arnau de Vilanova | SOMATOM go.Sim | Serial Number: 128058 | Customer ID:
3000031240
Parameters
System A
Voltage 100 kV
Current 192 mA
Slice Width Reconstructed 5.00 mm
Number of Images 3
Collimation 32x0.6 mm
Scan Time 0.5 s
Rotation Time 0.5 s
Body Region Body
Kernel Br40f
Results for System A
Slice 50% [lp/cm] 10% [lp/cm]
Reference: 3.80 Reference: 6.26
Tolerance: 3.42 … 4.18 Tolerance: 5.63 … 6.89
2 3.81 6.27
8.3.3 Typical head mode
Parameters
System A
Voltage 120 kV
Current 345 mA
(continued)
© Siemens Healthcare GmbH, 2024 | 12/15/2023 11:38:18 AM Page 31 of 50Hospital Universitari Arnau de Vilanova | SOMATOM go.Sim | Serial Number: 128058 | Customer ID:
3000031240
Parameters
System A
Slice Width Reconstructed 5.00 mm
Number of Images 3
Collimation 32x0.6 mm
Scan Time 1.0 s
Rotation Time 1.0 s
Body Region Head
Kernel Hr40f
Results for System A
Slice 50% [lp/cm] 10% [lp/cm]
Reference: 3.39 Reference: 6.19
Tolerance: 3.07 … 3.75 Tolerance: 5.57 … 6.81
2 3.38 6.19
8.3.4 Typical pediatric head mode
Parameters
System A
Voltage 100 kV
Current 256 mA
Slice Width Reconstructed 5.00 mm
(continued)
© Siemens Healthcare GmbH, 2024 | 12/15/2023 11:38:18 AM Page 32 of 50Hospital Universitari Arnau de Vilanova | SOMATOM go.Sim | Serial Number: 128058 | Customer ID:
3000031240
Parameters
System A
Number of Images 3
Collimation 32x0.6 mm
Scan Time 1.0 s
Rotation Time 1.0 s
Body Region Head
Kernel Hr40f
Results for System A
Slice 50% [lp/cm] 10% [lp/cm]
Reference: 3.38 Reference: 6.19
Tolerance: 3.07 … 3.75 Tolerance: 5.57 … 6.81
2 3.40 6.20
8.3.5 Sharpest mode
Parameters
System A
Voltage 120 kV
Current 286 mA
Slice Width Reconstructed 5.00 mm
Number of Images 1
(continued)
© Siemens Healthcare GmbH, 2024 | 12/15/2023 11:38:18 AM Page 33 of 50Hospital Universitari Arnau de Vilanova | SOMATOM go.Sim | Serial Number: 128058 | Customer ID:
3000031240
Parameters
System A
Collimation 1x5.0 mm
Scan Time 1.0 s
Rotation Time 1.0 s
Body Region Body
Kernel Hr68f
Results for System A
Slice 50% [lp/cm] 10% [lp/cm]
Reference: 11.63 Reference: 14.44
Tolerance: 10.31 … 12.61 Tolerance: 12.94 … 15.82
1 11.66 14.44
© Siemens Healthcare GmbH, 2024 | 12/15/2023 11:38:18 AM Page 34 of 50Hospital Universitari Arnau de Vilanova | SOMATOM go.Sim | Serial Number: 128058 | Customer ID:
3000031240
9 Contrast (Constancy)
9.1 Test Description
Contrast Scale is evaluated from the mean CT numbers in a central Region of Interest (ROI), measured from a
scan of a cylindrical water phantom of 20 cm diameter and a scan without phantom. Attenuation coefficients of 0
1/cm for air and 0.192 1/cm for water are taken for the evaluation. Evaluation is performed for a typical body
mode.
9.2 Common Parameters
Last Constancy Reference Measurement
Time 22/03/2021 12:30:13
Equipment
Water Phantom 128058Water
9.3 Test Data
9.3.1 Typical body mode
Parameters
System A
Scan Type Sequence
Voltage 120 kV
Current 286 mA
Slice Width Reconstructed 5.00 mm
Number of Images 3
Collimation 32x0.6 mm
(continued)
© Siemens Healthcare GmbH, 2024 | 12/15/2023 11:38:18 AM Page 35 of 50Hospital Universitari Arnau de Vilanova | SOMATOM go.Sim | Serial Number: 128058 | Customer ID:
3000031240
Parameters
System A
Scan Time 0.5 s
Rotation Time 0.5 s
UHR false
Shaped Filter Standard
Sn Filter false
Body Region Body
Window Width 500 HU
Window Center 0 HU
FoV 250 mm
Kernel Br40f
9.3.1.1 Single Source
Results for System A
Contrast Scale
Slice Water [HU] CT Air [HU] Status
[1/HUcm]
Tolerance:
Tolerance:
Tolerance: -4.00 … 4.00 0.0001890 … 0.000195
-1,004.00 … -996.00
0
1 -1.22 -1,000.15 0.0001920 In Tol.
2 -1.27 -1,000.14 0.0001920 In Tol.
3 -1.20 -1,000.12 0.0001920 In Tol.
© Siemens Healthcare GmbH, 2024 | 12/15/2023 11:38:18 AM Page 36 of 50Hospital Universitari Arnau de Vilanova | SOMATOM go.Sim | Serial Number: 128058 | Customer ID:
3000031240
10Table Positioning (Constancy)
10.1 Test Description
The patient table is automatically moved forwards and backwards over 30 cm in continuous movement and
stepwise movement. After each series of movements, the distance is measured with a ruler.
Last Constancy Reference Measurement
Time 22/03/2021 12:38:06
10.2 Test Data
Result
Position Continuous Move [mm] Stepwise Move [mm]
Tolerance Tolerance
Position 1 -300.00 -301.00 … -299.00 -300.00 -301.00 … -299.00
Position 2 300.00 -1.00 … 1.00 -300.00 -1.00 … 1.00
S_t_a_t_u_s.NotOkError.9.S_t_a_t_u_s S_t_a_t_u_s.NotOkError.9.S_t_a_t_u_s
Position 3 300.00 299.00 … 301.00 300.00 299.00 … 301.00
Position 4 -300.00 -1.00 … 1.00 300.00 -1.00 … 1.00
S_t_a_t_u_s.NotOkError.9.S_t_a_t_u_s S_t_a_t_u_s.NotOkError.9.S_t_a_t_u_s
© Siemens Healthcare GmbH, 2024 | 12/15/2023 11:38:18 AM Page 37 of 50Hospital Universitari Arnau de Vilanova | SOMATOM go.Sim | Serial Number: 128058 | Customer ID:
3000031240
11CTDI Dose (Constancy)
Last Constancy Reference Measurement
Time 2021-03-22 12:45
11.1 Test Description
The CTDIfreeAir is evaluated from the measured Dose Length Product (over 10 cm) in a typical head mode, a
typical body mode, a typical pediatric head mode, and a typical pediatric body mode.
11.2 Common Parameters
Equipment
Dosimeter 130934
CT-Ionisation Chamber 001270
Parameters
Scan Type Sequence
Collimation 32x0.6 mm
UHR false
Shaped Filter Standard
Sn Filter false
11.3 Test Data
11.3.1 Typical body mode
© Siemens Healthcare GmbH, 2024 | 12/15/2023 11:38:18 AM Page 38 of 50Hospital Universitari Arnau de Vilanova | SOMATOM go.Sim | Serial Number: 128058 | Customer ID:
3000031240
Parameters
System A
Voltage 120 kV
Current 286 mA
Number of Images 3
Slice Width Reconstructed 5.00 mm
Scan Time 0.5 s
Rotation Time 0.5 s
Body Region Body
Window Width 350 HU
Window Center 50 HU
FoV 250 mm
Kernel Br40f
DLP
DLP [mGy*cm] Result [mGy/100mAs] Status
Reference: 24.70
Tolerance: 19.76 … 28.84
70.88 mGy*cm 25.82 OK
11.3.2 Typical pediatric body mode
Parameters
System A
Voltage 100 kV
(continued)
© Siemens Healthcare GmbH, 2024 | 12/15/2023 11:38:18 AM Page 39 of 50Hospital Universitari Arnau de Vilanova | SOMATOM go.Sim | Serial Number: 128058 | Customer ID:
3000031240
Parameters
System A
Current 192 mA
Scan Time 0.5 s
Rotation Time 0.5 s
Body Region Body
DLP
DLP [mGy*cm] Result [mGy/100mAs] Status
Reference: 16.59
Tolerance: 13.27 … 19.25
32.01 mGy*cm 17.37 OK
11.3.3 Typical head mode
Parameters
System A
Voltage 120 kV
Current 345 mA
Scan Time 1.0 s
Rotation Time 1.0 s
Body Region Head
© Siemens Healthcare GmbH, 2024 | 12/15/2023 11:38:18 AM Page 40 of 50Hospital Universitari Arnau de Vilanova | SOMATOM go.Sim | Serial Number: 128058 | Customer ID:
3000031240
DLP
DLP [mGy*cm] Result [mGy/100mAs] Status
Reference: 24.82
Tolerance: 19.86 … 28.84
172.00 mGy*cm 25.97 OK
11.3.4 Typical pediatric head mode
Parameters
System A
Voltage 100 kV
Current 256 mA
Scan Time 1.0 s
Rotation Time 1.0 s
Body Region Head
DLP
DLP [mGy*cm] Result [mGy/100mAs] Status
Reference: 16.60
Tolerance: 13.28 … 19.25
85.43 mGy*cm 17.38 OK
© Siemens Healthcare GmbH, 2024 | 12/15/2023 11:38:18 AM Page 41 of 50Hospital Universitari Arnau de Vilanova | SOMATOM go.Sim | Serial Number: 128058 | Customer ID:
3000031240
12CTDI Head (Constancy)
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
52.70 mGy*cm 56.60 mGy*cm 11.25 OK
© Siemens Healthcare GmbH, 2024 | 12/15/2023 11:38:18 AM Page 44 of 50Hospital Universitari Arnau de Vilanova | SOMATOM go.Sim | Serial Number: 128058 | Customer ID:
3000031240
13CTDI Body (Constancy)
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
3000031240
14Tube Voltage (Constancy)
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
70 13 69.97 63.00 … 77.00 In Tol.
© Siemens Healthcare GmbH, 2024 | 12/15/2023 11:38:18 AM Page 49 of 50Siemens Healthcare Headquarters
Siemens Healthcare GmbH
Henkestr. 127
91052 Erlangen
Germany
Phone: +49 9131 84-0
siemens.com/healthcare
© Siemens Healthcare GmbH, 2024
siemens.com/healthcare "#

  }
}