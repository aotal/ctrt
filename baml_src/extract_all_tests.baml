

// Define una clase que saque capítulos del texto. El input es un fichero markdown con capítulos anidados
// y el output es una lista de capítulos.

class Chapter {
  title string
  type string
  subchapters Chapter[]
}

// Clase principal para almacenar las pruebas.
class Test {
  test_name string @description(#"
    El nombre de la prueba. Se excluye del nombre el tipo de informe (Constancy o Calibration)
  "#)
  tipo string
  description string
  last_calibration string
  Equipment map<string, string> // Equipamiento clave-valor.
  parameters map<string, string> // Parámetros clave-valor.
  results Result[] // Resultados.
}

function ExtractChapterDetails(report: string) -> Chapter {
  client Gemini
  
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


// Función genérica para extraer pruebas del informe.
function ExtractTest(report: string, section_name: string) -> Test {
  client Gemini
  prompt #" La salida de la función debería ser en catalán. El texto está en formato markdown.
            Las fechas deben ir en un formato como el siguiente. Si es el 1/1/2022 12:00:00 debe aperecer como 1 de enero de 2022. 
            
            La tolerancia ha de estar en un formato como el siguiente: 4.00 ... 6.00 mm y en la misma columna. Solamente pon los resultados de las cantidades que tengan tolerancias. 
    Extract the test data for the section: {{ section_name }}. Hay dos apartados en la parte de results, uno de ellos es el de la sección Typical head mode y la otra Typical pediatric head mode.
    For each test, include:
      - Test name
      - Tipo (Constancy o Calibration)
      - Description
      - Equipment
      - Parameters (key-value pairs)
      - Last reference measurement
      - Results with:
        - Metric name
        - Value (numerical with unit)
        - Tolerance (lower and upper bounds with units)
        - Status
    Input report:
    {{ report }}
    {{ ctx.output_format }}
  "#
}

function ExtractChapters(report: string) -> Chapter {
  client Gemini
  prompt #" Extrae los capítulos del informe que nos da el índice de la páginas 4 y 5. Puede haber hasta 5 niveles de anidamiento. La variable type
    indica el tipo de capítulo. Puede ser Description, Parameters o Test Data.


    {{ report }}
    {{ ctx.output_format }}
  "#
}

test example_ctrt_report {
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