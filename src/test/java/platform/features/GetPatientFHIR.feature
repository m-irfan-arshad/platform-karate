Feature: Get FHIR from GCP
    Background:

        * def GetFhir = Java.type('helpers.GCPDropHL7GetFhir')
        * def token = GetFhir.getAccessToken()
        * def patientId = karate.call('classpath:platform/features/SearchPatientByLastName.feature').patientId

    Scenario: Get Patient FHIR via ID

        Given url patientUrl + '/' + patientId
        And header Content-Type = 'application/json; charset=utf-8'
        And header authorization = 'Bearer ' + token
        And method get
        Then status 200
        * def patientInfo = response

