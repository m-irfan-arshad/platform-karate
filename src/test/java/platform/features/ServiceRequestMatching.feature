Feature: Create Patient/Appointment Resource, Verify Creation

  Background: Set up
    * def GetFhir = Java.type('helpers.GCPDropHL7GetFhir')
    * def token = GetFhir.getAccessToken()
    * def dataGen = Java.type('helpers.dataGen')
    * def patientFhir = read('classpath:helpers/patientFhir.json')
    * def appointmentFhir = read('classpath:helpers/appointmentFhir.json')
    * def encounterFhir = read('classpath:helpers/encounterFhir.json')
    * def serviceRequestFhir = read('classpath:helpers/serviceRequestFhir.json')
    * def lastName = dataGen.lastName()
    * set patientFhir.name[0].family = lastName
    * def encounterSearchUrlByPatientId = encounterUrl + '?patient='
    * def patientSearchUrlByLastName = patientUrl + '?family:exact=' + lastName
    * def serviceRequestSearchUrlByPatientId = serviceRequestUrl + '?patient='

  Scenario: Create Patient Resource, Create Encounter, Create Service Request, send a 2nd identical SR to validate match occurs
# First post a randomly created patient resource

    Given url patientUrl
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And request patientFhir
    And method post
    Then status 201

    Given url patientSearchUrlByLastName
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And method get
    Then status 200
    * def patientId = response.entry[0].resource.id
    * def formattedPatientId = "Patient/" + patientId
    * set encounterFhir.subject.reference = formattedPatientId
    * set serviceRequestFhir.subject.reference = formattedPatientId

    Given url encounterUrl
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And request encounterFhir
    And method post
    Then status 201

    Given url encounterSearchUrlByPatientId + patientId
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And method get
    Then status 200
    * def encounterId1 = response.entry[0].resource.id
    * set serviceRequestFhir.encounter.reference = "Encounter/" + encounterId1

    Given url serviceRequestUrl
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And request serviceRequestFhir
    And method post
    Then status 201

    Given url serviceRequestSearchUrlByPatientId + patientId
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And method get
    Then status 200
    * def serviceRequestId1 = response.entry[0].resource.id

    Given url serviceRequestUrl
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And request serviceRequestFhir
    And method post
    Then status 201

    Given url serviceRequestSearchUrlByPatientId + patientId
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And method get
    Then status 200
    * def serviceRequestId2 = response.entry[0].resource.id
    Then match serviceRequestId1 == serviceRequestId2


  Scenario: Create Patient Resource, Create Encounter, Create SR.  Send 2nd Encounter new encounter make new SR, verify IDs do not match
# First post a randomly created patient resource
    Given url patientUrl
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And request patientFhir
    And method post
    Then status 201

    Given url patientSearchUrlByLastName
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And method get
    Then status 200
    * def patientId = response.entry[0].resource.id
    * def formattedPatientId = "Patient/" + patientId
    * set encounterFhir.subject.reference = formattedPatientId
    * set serviceRequestFhir.subject.reference = formattedPatientId

    Given url encounterUrl
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And request encounterFhir
    And method post
    Then status 201

    Given url encounterSearchUrlByPatientId + patientId
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And method get
    Then status 200
    * def encounterId1 = response.entry[0].resource.id
    * set serviceRequestFhir.encounter.reference = "Encounter/" + encounterId1

    Given url serviceRequestUrl
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And request serviceRequestFhir
    And method post
    Then status 201

    Given url serviceRequestSearchUrlByPatientId + patientId
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And method get
    Then status 200
    * def serviceRequestId1 = response.entry[0].resource.id

    Given url encounterUrl
    * set encounterFhir.identifier[0].value = '496902000'
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And request encounterFhir
    And method post
    Then status 201

    Given url encounterSearchUrlByPatientId + patientId
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And method get
    Then status 200
    * def encounterId2 = response.entry[0].resource.id
    * set serviceRequestFhir.encounter.reference = "Encounter/" + encounterId2

    Given url serviceRequestUrl
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And request serviceRequestFhir
    And method post
    Then status 201

    Given url serviceRequestSearchUrlByPatientId + patientId
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And method get
    Then status 200
    * def serviceRequestId2 = response.entry[0].resource.id
    Then match encounterId1 != encounterId2
