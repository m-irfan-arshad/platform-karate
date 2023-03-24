Feature: Test Appointment Matching via a Bundle with Patient/Appointment/Encounter/ServiceReq/Part/Org/Location Resources

  Background: Set up
    * def GetFhir = Java.type('helpers.GCPDropHL7GetFhir')
    * def token = GetFhir.getAccessToken()
    * def dataGen = Java.type('helpers.dataGen')
    * def bundle = read('classpath:helpers/bundle.json')
    * def lastName = dataGen.lastName()
    * def firstName = dataGen.firstName()
    * configure retry = { count: 10, interval: 5000 }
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
    * def participantId = dataGen.uuid()
    * def participantId2 = dataGen.uuid()
    * def formattedParticipantId = "Practitioner/" + participantId
    * def formattedParticipantId2 = "Practitioner/" + participantId2
    * def locationId = dataGen.uuid()
    * def locationId2 = dataGen.uuid()
    * def formattedLocationId = "Location/" + locationId
    * def formattedLocationId2 = "Location/" + locationId2
    * def sleep = function(millis){ java.lang.Thread.sleep(millis) }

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
    * set bundle.entry[1].resource.participant[0].individual.reference = formattedParticipantId
    * set bundle.entry[3].resource.participant[0].actor.reference = formattedParticipantId
    * set bundle.entry[5].request.url = formattedParticipantId
    * set bundle.entry[5].resource.id = participantId
    * set bundle.entry[3].resource.participant[1].actor.reference = formattedLocationId
    * set bundle.entry[4].request.url = formattedLocationId
    * set bundle.entry[4].resource.id = locationId
    * set bundle.entry[2].resource.name[0].family = lastName
    * set bundle.entry[2].resource.name[0].given[0] = firstName
    * def patientSearchUrlByName = finalPatientUrl + '?family:exact=' + lastName + '&given=' + firstName
    * def appointmentSearchUrlByPatientId = finalAppointmentUrl + '?patient='

  Scenario: Match 1: Create 2 bundles, same resources, verify appointment resource matches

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
    * def retrievedPatientId = response.entry[0].resource.id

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
    * set bundle.entry[1].resource.participant[0].individual.reference = formattedParticipantId2
    * set bundle.entry[3].resource.participant[0].actor.reference = formattedParticipantId2
    * set bundle.entry[5].request.url = formattedParticipantId2
    * set bundle.entry[5].resource.id = participantId2
    * set bundle.entry[3].resource.participant[1].actor.reference = formattedLocationId2
    * set bundle.entry[4].request.url = formattedLocationId2
    * set bundle.entry[4].resource.id = locationId2

    Given url bundleUrl
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And request bundle
    And method post
    Then status 201

    * sleep(1000)
    Given url appointmentSearchUrlByPatientId + retrievedPatientId
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And method get
    Then status 200
    * def newAppointmentTotal = response.total
    Then match newAppointmentTotal == 1

  Scenario: Match 2: different start date, and Same Encounter Visit Number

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
    * def retrievedPatientId = response.entry[0].resource.id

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
    * set bundle.entry[3].resource.start = dataGen.daysFromDate(4)
    * set bundle.entry[1].resource.participant[0].individual.reference = formattedParticipantId2
    * set bundle.entry[3].resource.participant[0].actor.reference = formattedParticipantId2
    * set bundle.entry[5].request.url = formattedParticipantId2
    * set bundle.entry[5].resource.id = participantId2
    * set bundle.entry[3].resource.participant[1].actor.reference = formattedLocationId2
    * set bundle.entry[4].request.url = formattedLocationId2
    * set bundle.entry[4].resource.id = locationId2

    Given url bundleUrl
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And request bundle
    And method post
    Then status 201

    * sleep(1000)
    Given url appointmentSearchUrlByPatientId + retrievedPatientId
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And retry until response.total > 0
    And method get
    Then status 200
    * def newAppointmentTotal = response.total
    Then match newAppointmentTotal == 1

  Scenario: Match 3: same appointment, Different Encounter Visit Number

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
    * def retrievedPatientId = response.entry[0].resource.id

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
    * set bundle.entry[1].resource.participant[0].individual.reference = formattedParticipantId2
    * set bundle.entry[3].resource.participant[0].actor.reference = formattedParticipantId2
    * set bundle.entry[5].request.url = formattedParticipantId2
    * set bundle.entry[5].resource.id = participantId2
    * set bundle.entry[3].resource.participant[1].actor.reference = formattedLocationId2
    * set bundle.entry[4].request.url = formattedLocationId2
    * set bundle.entry[4].resource.id = locationId2
    * set bundle.entry[1].resource.identifier[0].value = "400000000"
    * set bundle.entry[1].resource.identifier[1].value = "400000000"


    Given url bundleUrl
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And request bundle
    And method post
    Then status 201
    * sleep(1000)

    Given url appointmentSearchUrlByPatientId + retrievedPatientId
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And retry until response.total > 0
    And method get
    Then status 200
    * def appointmentTotal = response.total
    Then match appointmentTotal == 1

  Scenario: No Match 1: Different Encounter Visit Number, and different start date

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
    * def retrievedPatientId = response.entry[0].resource.id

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
    * set bundle.entry[1].resource.participant[0].individual.reference = formattedParticipantId2
    * set bundle.entry[3].resource.participant[0].actor.reference = formattedParticipantId2
    * set bundle.entry[5].request.url = formattedParticipantId2
    * set bundle.entry[5].resource.id = participantId2
    * set bundle.entry[3].resource.participant[1].actor.reference = formattedLocationId2
    * set bundle.entry[4].request.url = formattedLocationId2
    * set bundle.entry[4].resource.id = locationId2
    * set bundle.entry[3].resource.start = dataGen.daysFromDate(4)
    * set bundle.entry[1].resource.identifier[0].value = "400000000"
    * set bundle.entry[1].resource.identifier[1].value = "400000000"


    Given url bundleUrl
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And request bundle
    And method post
    Then status 201

    Given url appointmentSearchUrlByPatientId + retrievedPatientId
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And retry until response.total > 1
    And method get
    Then status 200
    * def newAppointmentTotal = response.total
    Then match newAppointmentTotal == 2

  Scenario: No Match 2: Different Encounter Visit Number, and different practitioner info in appt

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
    * def retrievedPatientId = response.entry[0].resource.id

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
    * set bundle.entry[1].resource.participant[0].individual.reference = formattedParticipantId2
    * set bundle.entry[3].resource.participant[0].actor.reference = formattedParticipantId2
    * set bundle.entry[5].request.url = formattedParticipantId2
    * set bundle.entry[5].resource.id = participantId2
    * set bundle.entry[3].resource.participant[1].actor.reference = formattedLocationId2
    * set bundle.entry[4].request.url = formattedLocationId2
    * set bundle.entry[4].resource.id = locationId2
    * set bundle.entry[5].resource.identifier[0].value = "1205008001"
    * set bundle.entry[1].resource.identifier[0].value = "400000000"
    * set bundle.entry[1].resource.identifier[1].value = "400000000"


    Given url bundleUrl
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And request bundle
    And method post
    Then status 201

    Given url appointmentSearchUrlByPatientId + retrievedPatientId
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And retry until response.total > 1
    And method get
    Then status 200
    * def newAppointmentTotal = response.total
    Then match newAppointmentTotal == 2

  Scenario: No Match 3: Different Encounter Visit Number, and different location ID in appt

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
    * def retrievedPatientId = response.entry[0].resource.id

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
    * set bundle.entry[1].resource.participant[0].individual.reference = formattedParticipantId2
    * set bundle.entry[3].resource.participant[0].actor.reference = formattedParticipantId2
    * set bundle.entry[5].request.url = formattedParticipantId2
    * set bundle.entry[5].resource.id = participantId2
    * set bundle.entry[3].resource.participant[1].actor.reference = formattedLocationId2
    * set bundle.entry[4].request.url = formattedLocationId2
    * set bundle.entry[4].resource.id = locationId2
    * set bundle.entry[4].resource.name = "SCDHRT"
    * set bundle.entry[1].resource.identifier[0].value = "400000000"
    * set bundle.entry[1].resource.identifier[1].value = "400000000"

    Given url bundleUrl
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And request bundle
    And method post
    Then status 201

    Given url appointmentSearchUrlByPatientId + retrievedPatientId
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And retry until response.total > 1
    And method get
    Then status 200
    * def newAppointmentTotal = response.total
    Then match newAppointmentTotal == 2