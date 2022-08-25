Feature: Get FHIR from GCP

    @debug
    Scenario: Request token
        * def GetFhir = Java.type('helpers.GCPDropHL7GetFhir')
        * def token = GetFhir.getAccessToken()
        * def patientID = 'd898439d-3ed4-40a5-bf4f-f847ae7356e3'
        * def baseUrl = 'https://healthcare.googleapis.com/v1/projects/medtel-349114/locations/us-east4/datasets/datastore/fhirStores/fhirstore/fhir/Patient/' + patientID
        Given url baseUrl
        And header Content-Type = 'application/json; charset=utf-8'
        And header authorization = 'Bearer ' + token
        And method get
        Then status 200
        * def patientInfo = response

        Then karate.log(response)