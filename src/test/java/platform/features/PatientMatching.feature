Feature: Verify Patient Matching on Final FHIR Store

    Background: Set up
        * def GetFhir = Java.type('helpers.GCPDropHL7GetFhir')
        * def token = GetFhir.getAccessToken()
        * def dataGen = Java.type('helpers.dataGen')
        * def patientFhir = read('classpath:helpers/patientFhir.json')
        * def appointmentFhir = read('classpath:helpers/appointmentFhir.json')
        * def lastName = dataGen.lastName()
        * set patientFhir.name[0].family = lastName
        * def lastNameQuery = '?family:exact=' + lastName
        * def patientSearchUrlByLastName = finalPatientUrl + lastNameQuery
        * def appointmentSearchUrlByPatientId = appointmentUrl + '?patient='
        * configure retry = { count: 10, interval: 1000 }

    Scenario: Create Patient Resource, Post Identical one, verify no duplicate
        Given url patientUrl
        And header Content-Type = 'application/json; charset=utf-8'
        And header authorization = 'Bearer ' + token
        And request patientFhir
        And method post
        Then status 201

        Given url patientUrl
        And header Content-Type = 'application/json; charset=utf-8'
        And header authorization = 'Bearer ' + token
        And request patientFhir
        And method post
        Then status 201

        Given url patientSearchUrlByLastName
        And header Content-Type = 'application/json; charset=utf-8'
        And header authorization = 'Bearer ' + token
        And retry until response.total > 0
        And method get
        Then status 200
        * def patientInfo = response
        * def patientId = response.entry[0].resource.id
        * def newPatientTotal = response.total
        Then match newPatientTotal == 1

    # Scenario: Create Patient Resource, Post one with different last name, verify 2 created
    #     Given url patientUrl
    #     And header Content-Type = 'application/json; charset=utf-8'
    #     And header authorization = 'Bearer ' + token
    #     And request patientFhir
    #     And method post
    #     Then status 201

    #     * def lastName2 = dataGen.lastName()
    #     * set patientFhir.name[0].family = lastName2


    #     Given url patientUrl
    #     And header Content-Type = 'application/json; charset=utf-8'
    #     And header authorization = 'Bearer ' + token
    #     And request patientFhir
    #     And method post
    #     Then status 201