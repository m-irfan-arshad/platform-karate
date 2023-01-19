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
    * def lastNameQuery = '?family:exact=' + lastName
    * def appointmentSearchUrlByPatientId = appointmentUrl + '?patient='
    * def encounterSearchUrlByPatientId = encounterUrl + '?patient='
    * def serviceRequestSearchUrlByPatientId = serviceRequestUrl + '?patient='
    * def patientSearchUrlByLastName = patientUrl + lastNameQuery

  Scenario: Create Patient Resource, Get Patient ID, Create Appointment Resource, Get Appointment ID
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
    * set appointmentFhir.participant[2].actor.reference = formattedPatientId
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
    * def formattedEncounterId1 = "Encounter/" + encounterId1
    * set serviceRequestFhir.encounter.reference = formattedEncounterId1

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
    * def formattedServiceRequestId1 = "ServiceRequest/" + serviceRequestId1
    * set appointmentFhir.basedOn[0].reference = formattedServiceRequestId1


# Post randomly created appointment resource using patient ID from prior step
    Given url appointmentUrl
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And request appointmentFhir
    And method post
    Then status 201
# verify and GET this appointment resource via Patient ID
    Given url appointmentSearchUrlByPatientId + patientId
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And method get
    Then status 200
    * def appointmentId1 = response.entry[0].resource.id

    Given url encounterUrl
#    * set encounterFhir.identifier[0].value = '496902000'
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
    * def formattedEncounterId2 = "Encounter/" + encounterId2
    * set serviceRequestFhir.encounter.reference = formattedEncounterId2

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
    * def formattedServiceRequestId2 = "ServiceRequest/" + serviceRequestId2
    * set appointmentFhir.basedOn[0].reference = formattedServiceRequestId2

    Given url appointmentUrl
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And request appointmentFhir
    And method post
    Then status 201

    Given url appointmentSearchUrlByPatientId + patientId
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And method get
    Then status 200
    * def appointmentId2 = response.entry[0].resource.id



    Then karate.log("Patient ID:", patientId)
    Then karate.log("Appointment ID:", appointmentId1)
    Then karate.log("Encounter ID:", encounterId1)
    Then karate.log("Service Request ID:", serviceRequestId1)
    Then karate.log("Second Encounter ID:", encounterId2)
    Then karate.log("Second Service Request ID:", serviceRequestId2)
    Then karate.log("Second Appointment ID:", appointmentId2)


