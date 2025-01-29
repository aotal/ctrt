

class TestData_table {
    parameters Parameter[] @description(#"
        Dentro de la sección typical body mode
    "#)

    resultados Table[] @description(#"
        Dentro de la sección typical body mode.
    "#)
}

class Table_results{
    description Description
    commonParameters CommonParameters
    testdata TestData_table
}


function CTRT_Table_test(resume: string) -> Table_results {
    client Gemini
    prompt #"
    Si algunos de los apartados quedan sin rellenar, vuelve a intentarlo. Extraer de este contenido:
    - description: Descripción
    - commonParameters: Parámetros comunes
    - testdata: Datos de la prueba
        
    {{ resume }}
    {{ ctx.output_format }}
    "#
}

test vaibhav_resume {
  functions [CTRT_Table_test]
  args {
    resume #"## 10Table Positioning (Constancy)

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

3000031240"#
  }
}