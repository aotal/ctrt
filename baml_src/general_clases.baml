// Clase genérica para almacenar datos con unidades.
class ValueWithUnit {
  value float | float[] @description(#"
    Si aparece Collimation, el valor será de esta forma 32x0.6 mm. Esto quiere decir que el valor es una tupla (32,0.6) y la unidad mm. Si no aparece Collimation, es un parámetro y su valor va detrás del nombre del parámetro.
  "#)
  unit string
}

// Clase para almacenar tolerancias.
class Tolerance {
  lower_bound ValueWithUnit
  upper_bound ValueWithUnit
}

class Parameter {
  metric string
  value ValueWithUnit | string @description("La unidad va detrás del valor si comienza por número. Si no comienza por número, es un string")
}

// Clase para resultados individuales.
class ResultwithReference {
    metric string
    value ValueWithUnit
    tolerance Tolerance
    reference float
}


// Clase para resultados individuales.
class Result {
    metric string
    value ValueWithUnit
    tolerance Tolerance
}

class ResultwithStatus {
  metric string
  value ValueWithUnit
  tolerance Tolerance
  status string 
}

class Description{
    description string 
}

class CommonParameters {
  Equipment map<string, string> @description(#"Puede aparecer como equipment.
  Si en el segundo campo aparece -, el valor es "No used"
  "#)
  Last_calibration string @description(#"
    Last constancy reference measurement date. Las fechas deben ir en un formato como el siguiente. Si es el 1/1/2022 12:00:00 debe aperecer como 1 de enero de 2022. 
  "#)
  parameters Parameter[] @description("Parámetros comunes a todos los resultados.Scan Type es un parámetro y su valor va detrás del nombre del parámetro. No aparecen en subapartados")
}

class Slice {
  name string
  Center ResultwithReference
  Diff3 ResultwithReference
  Diff6 ResultwithReference
  Diff9 ResultwithReference
  Diff12 ResultwithReference 
}

class Contrast {
  name string
  Water Result
  CTair Result
  Contrast Result
}

class Table {
  name string
  Continous Result
  Stepwise Result
}

class CTDIair {
  DLP ValueWithUnit
  Result ResultwithReference[] @description(#"
    Las unidades son mGy/100mAs.
  "#)
  status string
}

class CTDI {
  DLPCenter ValueWithUnit
  DLPSurface ValueWithUnit
  Result ResultwithReference[] @description(#"
    Las unidades son mGy/100mAs.
  "#)
  status string
}

class Tube {
  Voltage ValueWithUnit
  Current ValueWithUnit
  Result ResultwithStatus[] @description(#"
    Las unidades son kV.
  "#)
  status string
}