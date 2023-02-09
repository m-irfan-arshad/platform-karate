Feature: Test Patient Matching via a Bundle with Patient/Appointment/Encounter/ServiceReq Resources, Use to Te

  Background: Set up
    * def GetFhir = Java.type('helpers.GCPDropHL7GetFhir')
    * def token = GetFhir.getAccessToken()
    * def dataGen = Java.type('helpers.dataGen')
    * def bundle = read('classpath:helpers/bundle.json')
    * def lastName = dataGen.lastName()
    * def firstName = dataGen.lastName()

    * def patientId = dataGen.uuid()
    * def formattedPatientId = "Patient/" + patientId
    * def serviceRequestId = dataGen.uuid()
    * def formattedServiceRequestId = "ServiceRequest/" + serviceRequestId
    * def encounterId = dataGen.uuid()
    * def formattedEncounterId = "Encounter/" + encounterId
    * def appointmentId = dataGen.uuid()
    * def formattedAppointmentId = "Appointment/" + appointmentId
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

    Given url bundleUrl
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And request bundle
    And method post
    Then status 201
    Then karate.log("Second attempt")

    Given url patientSearchUrlByName
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And retry until response.total > 0
    And method get
    Then status 200
    * def newPatientTotal = response.total
    Then match newPatientTotal == 1


#  Work in Progress
#  Scenario: Different last name, verify 2 created
#
#    Given url patientUrl
#    And header Content-Type = 'application/json; charset=utf-8'
#    And header authorization = 'Bearer ' + token
#    And request patientFhir
#    And method post
#    Then status 201
#
#    Given url patientSearchUrlByLastName
#    And header Content-Type = 'application/json; charset=utf-8'
#    And header authorization = 'Bearer ' + token
#    And retry until response.total > 0
#    And method get
#    Then status 200
#
#
#    * def lastName2 = dataGen.lastName()
#    * set patientFhir.name[0].family = lastName2
#    * def lastNameQuery = '?family:exact=' + lastName2
#    * def patientSearchUrlByLastName2 = finalPatientUrl + lastNameQuery
#
#    Given url patientUrl
#    And header Content-Type = 'application/json; charset=utf-8'
#    And header authorization = 'Bearer ' + token
#    And request patientFhir
#    And method post
#    Then status 201
#
#    Given url patientSearchUrlByLastName2
#    And header Content-Type = 'application/json; charset=utf-8'
#    And header authorization = 'Bearer ' + token
#    And retry until response.total > 0
#    And method get
#    Then status 200
#
#  Scenario: Different first name, verify 2 created
#
#    Given url patientUrl
#    And header Content-Type = 'application/json; charset=utf-8'
#    And header authorization = 'Bearer ' + token
#    And request patientFhir
#    And method post
#    Then status 201
#
#    Given url patientSearchUrlByLastName
#    And header Content-Type = 'application/json; charset=utf-8'
#    And header authorization = 'Bearer ' + token
#    And retry until response.total > 0
#    And method get
#    Then status 200
#
#    * def firstName2 = dataGen.firstName()
#    * set patientFhir.name[0].given[0] = firstName2
#    Then karate.log(firstName2)
#    Given url patientUrl
#    And header Content-Type = 'application/json; charset=utf-8'
#    And header authorization = 'Bearer ' + token
#    And request patientFhir
#    And method post
#    Then status 201
#
#    Given url patientSearchUrlByLastName
#    And header Content-Type = 'application/json; charset=utf-8'
#    And header authorization = 'Bearer ' + token
#    And retry until response.total > 1
#    And method get
#    Then status 200
#    * def newPatientTotal = response.total
#    Then match newPatientTotal == 2
#
#  Scenario: Different SSN, verify 2 created
#    Given url patientUrl
#    And header Content-Type = 'application/json; charset=utf-8'
#    And header authorization = 'Bearer ' + token
#    And request patientFhir
#    And method post
#    Then status 201
#
#    Given url patientSearchUrlByLastName
#    And header Content-Type = 'application/json; charset=utf-8'
#    And header authorization = 'Bearer ' + token
#    And retry until response.total > 0
#    And method get
#    Then status 200
#
#
#    * def ssn2 = dataGen.ssn()
#    * set patientFhir.identifier[1].value = ssn2
#
#    Given url patientUrl
#    And header Content-Type = 'application/json; charset=utf-8'
#    And header authorization = 'Bearer ' + token
#    And request patientFhir
#    And method post
#    Then status 201
#
#    Given url patientSearchUrlByLastName
#    And header Content-Type = 'application/json; charset=utf-8'
#    And header authorization = 'Bearer ' + token
#    And retry until response.total > 1
#    And method get
#    Then status 200
#    * def newPatientTotal = response.total
#    Then match newPatientTotal == 2
#
#
#  Scenario: Different MRN, verify 2 created
#    Given url patientUrl
#    And header Content-Type = 'application/json; charset=utf-8'
#    And header authorization = 'Bearer ' + token
#    And request patientFhir
#    And method post
#    Then status 201
#
#    Given url patientSearchUrlByLastName
#    And header Content-Type = 'application/json; charset=utf-8'
#    And header authorization = 'Bearer ' + token
#    And retry until response.total > 0
#    And method get
#    Then status 200
#
#
#    * def mrn2 = dataGen.returnRandomNumericalString(8)
#    * set patientFhir.identifier[0].value = mrn2
#
#    Given url patientUrl
#    And header Content-Type = 'application/json; charset=utf-8'
#    And header authorization = 'Bearer ' + token
#    And request patientFhir
#    And method post
#    Then status 201
#
#    Given url patientSearchUrlByLastName
#    And header Content-Type = 'application/json; charset=utf-8'
#    And header authorization = 'Bearer ' + token
#    And retry until response.total > 1
#    And method get
#    Then status 200
#    * def newPatientTotal = response.total
#    Then match newPatientTotal == 2
#
#  Scenario: Different DOB, verify 2 created
#    Given url patientUrl
#    And header Content-Type = 'application/json; charset=utf-8'
#    And header authorization = 'Bearer ' + token
#    And request patientFhir
#    And method post
#    Then status 201
#
#    Given url patientSearchUrlByLastName
#    And header Content-Type = 'application/json; charset=utf-8'
#    And header authorization = 'Bearer ' + token
#    And retry until response.total > 0
#    And method get
#    Then status 200
#
#
#    * def dob2 = dataGen.dateOfBirth()
#    * set patientFhir.birthDate = dob2
#
#    Given url patientUrl
#    And header Content-Type = 'application/json; charset=utf-8'
#    And header authorization = 'Bearer ' + token
#    And request patientFhir
#    And method post
#    Then status 201
#
#    Given url patientSearchUrlByLastName
#    And header Content-Type = 'application/json; charset=utf-8'
#    And header authorization = 'Bearer ' + token
#    And retry until response.total > 1
#    And method get
#    Then status 200
#    * def newPatientTotal = response.total
#    Then match newPatientTotal == 2