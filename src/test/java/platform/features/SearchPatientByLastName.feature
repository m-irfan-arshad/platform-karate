Feature: Get Patient Resource and ID from Healthcare API Search

    Background: Set up
        * def GetFhir = Java.type('helpers.GCPDropHL7GetFhir')
        * def token = GetFhir.getAccessToken()
        * def patientLastName = 'G17'
        * def lastNameQuery = '?family:exact=' + patientLastName
        * def patientSearchUrlByLastName = patientUrl + lastNameQuery
        * def appointmentSearchUrlByPatientId = appointmentUrl + '?patient='


    Scenario: Receive Patient ID + Appointment ID

        Given url patientSearchUrlByLastName
        And header Content-Type = 'application/json; charset=utf-8'
        And header authorization = 'Bearer ' + token
        And method get
        Then status 200
        * def patientInfo = response
        * def patientId = response.entry[0].resource.id

        Given url appointmentSearchUrlByPatientId + patientId
        And header Content-Type = 'application/json; charset=utf-8'
        And header authorization = 'Bearer ' + token
        And method get
        Then status 200
        * def appointmentInfo = response
        * def appointmentId = response.entry[0].resource.id

        Then karate.log("Patient ID:", patientId)
        Then karate.log("Appointment ID:", appointmentId)
