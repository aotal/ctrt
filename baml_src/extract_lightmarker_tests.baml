// Clase para valores numéricos con unidades.




// Crear la función para extraer los datos de Lightmarker.
function ExtractLightmarkerTests(report: string, cap: string) -> LightmarkerTest[] {
  client CustomGPT4oMini
  prompt #"
    From the following report, extract the data for the {{ cap }} test. Include the following fields:

    - Test name
    - Description of the test
    - Last reference measurement date
    - Results with:
      - Metric name
      - Value (split into numerical value and unit)
      - Tolerance (split into lower_bound and upper_bound with numerical values and units)
      - Status

    Report:
    {{ report }}

    {{ ctx.output_format }}
  "#
}

// Probar la función con un ejemplo del informe.
test example_lightmarker_report {
  functions [ExtractLightmarkerTests]
  args {
    report #"
      1. Quality IEC Constancy Lightmarker
      Description:
      For the test of the lightmarkers the system phantom is centered and aligned, so that the lightmarkers hit the engraved
      notches on the phantom. From image of the phantom, scanned with narrow collimation, the congruence of the
      engraved notches with the scan plane as well as the sagittal and coronal planes are tested.
      Last IEC Constancy Reference measurement: 2023-09-18 09:43
      Result: 0.00 mm
      Tolerance: -2.00 ... 2.00 mm
      Status: OK

      2. Quality IEC Constancy Sag./Cor. Lightm.
      Description:
      For the test of the lightmarkers the system phantom is centered and aligned, so that the lightmarkers hit the engraved
      notches on the phantom. From image of the phantom, scanned with narrow collimation, the congruence of the
      engraved notches with the scan plane as well as the sagittal and coronal planes are tested.
      Last IEC Constancy Reference measurement: 2023-09-18 09:43
      Sagittal Light Marker: 1.00 mm
      Coronal Light Marker: 0.00 mm
      Tolerance: -2.00 ... 2.00 mm
      Status: OK
    "#,
    cap #"Quality IEC Constancy Lightmarker"#
  }
}
