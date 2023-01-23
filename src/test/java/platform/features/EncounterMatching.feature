Feature: Create Patient/Appointment Resource, Verify Creation

  Background: Set up
    * def GetFhir = Java.type('helpers.GCPDropHL7GetFhir')
    * def token = GetFhir.getAccessToken()
    * def dataGen = Java.type('helpers.dataGen')
    * def patientFhir = read('classpath:helpers/patientFhir.json')
    * def encounterFhir = read('classpath:helpers/encounterFhir.json')
    * def lastName = dataGen.lastName()
    * set patientFhir.name[0].family = lastName
    * def encounterSearchUrlByPatientId = encounterUrl + '?patient='
    * def patientSearchUrlByLastName = patientUrl + '?family:exact=' + lastName

  Scenario: Create Patient Resource, Create Encounter, Send 2nd Encounter that should not match, verify IDs do not match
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
    Then match encounterId1 != encounterId2

  Scenario: Create Patient Resource, Create Encounter, Send 2nd Encounter that should match, verify IDs match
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
    * def encounterId2 = response.entry[0].resource.id
    Then match encounterId1 == encounterId2




