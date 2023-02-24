Feature: Test Patient Matching via a Bundle with Patient/Appointment/Encounter/ServiceReq Resources, Use to Te

  Background: Set up
    * def GetFhir = Java.type('helpers.GCPDropHL7GetFhir')
    * def token = GetFhir.getAccessToken()
    * def dataGen = Java.type('helpers.dataGen')
    * def bundle = read('classpath:helpers/bundle.json')
    * def lastName = dataGen.lastName()
    * def firstName = dataGen.firstName()

    * def patientId = dataGen.uuid()
    * def patientId2 = dataGen.uuid()
    * def formattedPatientId = "Patient/" + patientId
    * def formattedPatientId2 = "Patient/" + patientId2
    * def serviceRequestId = dataGen.uuid()
    * def serviceRequestId2 = dataGen.uuid()
    * def formattedServiceRequestId = "ServiceRequest/" + serviceRequestId
    * def formattedServiceRequestId2 = "ServiceRequest/" + serviceRequestId2
    * def encounterId = dataGen.uuid()
    * def encounterId2 = dataGen.uuid()
    * def formattedEncounterId = "Encounter/" + encounterId
    * def formattedEncounterId2 = "Encounter/" + encounterId2
    * def appointmentId = dataGen.uuid()
    * def appointmentId2 = dataGen.uuid()
    * def formattedAppointmentId = "Appointment/" + appointmentId
    * def formattedAppointmentId2 = "Appointment/" + appointmentId2
    * set bundle.entry[0].resource.subject.reference = formattedPatientId
    * set bundle.entry[1].resource.subject.reference = formattedPatientId
    * set bundle.entry[2].request.url = formattedPatientId
    * set bundle.entry[2].resource.id = patientId
    * set bundle.entry[3].resource.participant[2].actor.reference = formattedPatientId
    * set bundle.entry[0].request.url = formattedServiceRequestId
    * set bundle.entry[0].resource.id = serviceRequestId
    * set bundle.entry[3].resource.basedOn[0].reference = formattedServiceRequestId
    * set bundle.entry[0].resource.encounter.reference = formattedEncounterId
    * set bundle.entry[1].request.url = formattedEncounterId
    * set bundle.entry[1].resource.id = encounterId
    * set bundle.entry[0].resource.encounter.reference = formattedEncounterId
    * set bundle.entry[3].request.url = formattedAppointmentId
    * set bundle.entry[3].resource.id = appointmentId
    * set bundle.entry[2].resource.name[0].family = lastName
    * set bundle.entry[2].resource.name[0].given[0] = firstName
    * def patientSearchUrlByName = finalPatientUrl + '?family:exact=' + lastName + '&given=' + firstName

  Scenario: Create 2 bundles, same resources, verify patient resource matches

    Given url bundleUrl
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And request bundle
    And method post
    Then status 201

    Given url patientSearchUrlByName
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And retry until response.total > 0
    And method get
    Then status 200

    * set bundle.entry[0].resource.subject.reference = formattedPatientId2
    * set bundle.entry[1].resource.subject.reference = formattedPatientId2
    * set bundle.entry[2].request.url = formattedPatientId2
    * set bundle.entry[2].resource.id = patientId2
    * set bundle.entry[3].resource.participant[2].actor.reference = formattedPatientId2
    * set bundle.entry[0].request.url = formattedServiceRequestId2
    * set bundle.entry[0].resource.id = serviceRequestId2
    * set bundle.entry[3].resource.basedOn[0].reference = formattedServiceRequestId2
    * set bundle.entry[0].resource.encounter.reference = formattedEncounterId2
    * set bundle.entry[1].request.url = formattedEncounterId2
    * set bundle.entry[1].resource.id = encounterId2
    * set bundle.entry[0].resource.encounter.reference = formattedEncounterId2
    * set bundle.entry[3].request.url = formattedAppointmentId2

    Given url bundleUrl
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And request bundle
    And method post
    Then status 201

    Given url patientSearchUrlByName
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And retry until response.total > 0
    And method get
    Then status 200
    * def newPatientTotal = response.total
    Then match newPatientTotal == 1

  Scenario: Different last name, verify 2 created

    Given url bundleUrl
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And request bundle
    And method post
    Then status 201

    * def lastName2 = dataGen.lastName()
    * set bundle.entry[0].resource.subject.reference = formattedPatientId2
    * set bundle.entry[1].resource.subject.reference = formattedPatientId2
    * set bundle.entry[2].request.url = formattedPatientId2
    * set bundle.entry[2].resource.id = patientId2
    * set bundle.entry[3].resource.participant[2].actor.reference = formattedPatientId2
    * set bundle.entry[0].request.url = formattedServiceRequestId2
    * set bundle.entry[0].resource.id = serviceRequestId2
    * set bundle.entry[3].resource.basedOn[0].reference = formattedServiceRequestId2
    * set bundle.entry[0].resource.encounter.reference = formattedEncounterId2
    * set bundle.entry[1].request.url = formattedEncounterId2
    * set bundle.entry[1].resource.id = encounterId2
    * set bundle.entry[0].resource.encounter.reference = formattedEncounterId2
    * set bundle.entry[3].request.url = formattedAppointmentId2
    * set bundle.entry[3].resource.id = appointmentId2
    * set bundle.entry[2].resource.name[0].family = lastName2
    * def patientSearchUrlByName2 = finalPatientUrl + '?family:exact=' + lastName2 + '&given=' + firstName

    Given url bundleUrl
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And request bundle
    And method post
    Then status 201

    Given url patientSearchUrlByName
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And retry until response.total > 0
    And method get
    Then status 200
    * def retrievedPatientId1 = response.entry[0].resource.id

    Given url patientSearchUrlByName2
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And retry until response.total > 0
    And method get
    Then status 200
    * def retrievedPatientId2 = response.entry[0].resource.id
    Then match retrievedPatientId2 != retrievedPatientId1

  Scenario: Different first name, verify 2 created

    Given url bundleUrl
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And request bundle
    And method post
    Then status 201

    * def firstName2 = dataGen.firstName()
    * set bundle.entry[0].resource.subject.reference = formattedPatientId2
    * set bundle.entry[1].resource.subject.reference = formattedPatientId2
    * set bundle.entry[2].request.url = formattedPatientId2
    * set bundle.entry[2].resource.id = patientId2
    * set bundle.entry[3].resource.participant[2].actor.reference = formattedPatientId2
    * set bundle.entry[0].request.url = formattedServiceRequestId2
    * set bundle.entry[0].resource.id = serviceRequestId2
    * set bundle.entry[3].resource.basedOn[0].reference = formattedServiceRequestId2
    * set bundle.entry[0].resource.encounter.reference = formattedEncounterId2
    * set bundle.entry[1].request.url = formattedEncounterId2
    * set bundle.entry[1].resource.id = encounterId2
    * set bundle.entry[0].resource.encounter.reference = formattedEncounterId2
    * set bundle.entry[3].request.url = formattedAppointmentId2
    * set bundle.entry[3].resource.id = appointmentId2
    * set bundle.entry[2].resource.name[0].given[0] = firstName2
    * def patientSearchUrlByName2 = finalPatientUrl + '?family:exact=' + lastName + '&given=' + firstName2

    Given url bundleUrl
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And request bundle
    And method post
    Then status 201

    Given url patientSearchUrlByName
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And retry until response.total > 0
    And method get
    Then status 200
    * def retrievedPatientId1 = response.entry[0].resource.id

    Given url patientSearchUrlByName2
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And retry until response.total > 0
    And method get
    Then status 200
    * def retrievedPatientId2 = response.entry[0].resource.id
    Then match retrievedPatientId2 != retrievedPatientId1

  Scenario: Different SSN, verify 2 created

    Given url bundleUrl
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And request bundle
    And method post
    Then status 201

    Given url patientSearchUrlByName
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And retry until response.total > 0
    And method get
    Then status 200


    * def ssn2 = dataGen.ssn()
    * set bundle.entry[0].resource.subject.reference = formattedPatientId2
    * set bundle.entry[1].resource.subject.reference = formattedPatientId2
    * set bundle.entry[2].request.url = formattedPatientId2
    * set bundle.entry[2].resource.id = patientId2
    * set bundle.entry[3].resource.participant[2].actor.reference = formattedPatientId2
    * set bundle.entry[0].request.url = formattedServiceRequestId2
    * set bundle.entry[0].resource.id = serviceRequestId2
    * set bundle.entry[3].resource.basedOn[0].reference = formattedServiceRequestId2
    * set bundle.entry[0].resource.encounter.reference = formattedEncounterId2
    * set bundle.entry[1].request.url = formattedEncounterId2
    * set bundle.entry[1].resource.id = encounterId2
    * set bundle.entry[0].resource.encounter.reference = formattedEncounterId2
    * set bundle.entry[3].request.url = formattedAppointmentId2
    * set bundle.entry[3].resource.id = appointmentId2
    * set bundle.entry[2].resource.identifier[1].value = ssn2

    Given url bundleUrl
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And request bundle
    And method post
    Then status 201

    Given url patientSearchUrlByName
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And retry until response.total > 1
    And method get
    Then status 200
    * def newPatientTotal = response.total
    Then match newPatientTotal == 2

  Scenario: Different MRN, verify 2 created

    Given url bundleUrl
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And request bundle
    And method post
    Then status 201

    Given url patientSearchUrlByName
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And retry until response.total > 0
    And method get
    Then status 200


    * def mrn2 = dataGen.returnRandomNumericalString(8)
    * set bundle.entry[0].resource.subject.reference = formattedPatientId2
    * set bundle.entry[1].resource.subject.reference = formattedPatientId2
    * set bundle.entry[2].request.url = formattedPatientId2
    * set bundle.entry[2].resource.id = patientId2
    * set bundle.entry[3].resource.participant[2].actor.reference = formattedPatientId2
    * set bundle.entry[0].request.url = formattedServiceRequestId2
    * set bundle.entry[0].resource.id = serviceRequestId2
    * set bundle.entry[3].resource.basedOn[0].reference = formattedServiceRequestId2
    * set bundle.entry[0].resource.encounter.reference = formattedEncounterId2
    * set bundle.entry[1].request.url = formattedEncounterId2
    * set bundle.entry[1].resource.id = encounterId2
    * set bundle.entry[0].resource.encounter.reference = formattedEncounterId2
    * set bundle.entry[3].request.url = formattedAppointmentId2
    * set bundle.entry[3].resource.id = appointmentId2
    * set bundle.entry[2].resource.identifier[0].value = mrn2

    Given url bundleUrl
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And request bundle
    And method post
    Then status 201

    Given url patientSearchUrlByName
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And retry until response.total > 1
    And method get
    Then status 200
    * def newPatientTotal = response.total
    Then match newPatientTotal == 2

  Scenario: Different DOB, verify 2 created

    Given url bundleUrl
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And request bundle
    And method post
    Then status 201

    Given url patientSearchUrlByName
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And retry until response.total > 0
    And method get
    Then status 200

    * def dob2 = dataGen.dateOfBirth()
    * set bundle.entry[0].resource.subject.reference = formattedPatientId2
    * set bundle.entry[1].resource.subject.reference = formattedPatientId2
    * set bundle.entry[2].request.url = formattedPatientId2
    * set bundle.entry[2].resource.id = patientId2
    * set bundle.entry[3].resource.participant[2].actor.reference = formattedPatientId2
    * set bundle.entry[0].request.url = formattedServiceRequestId2
    * set bundle.entry[0].resource.id = serviceRequestId2
    * set bundle.entry[3].resource.basedOn[0].reference = formattedServiceRequestId2
    * set bundle.entry[0].resource.encounter.reference = formattedEncounterId2
    * set bundle.entry[1].request.url = formattedEncounterId2
    * set bundle.entry[1].resource.id = encounterId2
    * set bundle.entry[0].resource.encounter.reference = formattedEncounterId2
    * set bundle.entry[3].request.url = formattedAppointmentId2
    * set bundle.entry[3].resource.id = appointmentId2
    * set bundle.entry[2].resource.birthDate = dob2

    Given url bundleUrl
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And request bundle
    And method post
    Then status 201

    Given url patientSearchUrlByName
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And retry until response.total > 1
    And method get
    Then status 200
    * def newPatientTotal = response.total
    Then match newPatientTotal == 2

