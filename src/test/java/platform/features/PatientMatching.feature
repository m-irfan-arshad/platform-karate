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

    Scenario: Identical Patients, verify no duplicate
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

        Given url patientUrl
        And header Content-Type = 'application/json; charset=utf-8'
        And header authorization = 'Bearer ' + token
        And request patientFhir
        And method post
        Then status 201
        Then karate.log("Second attempt")

        Given url patientSearchUrlByLastName
        And header Content-Type = 'application/json; charset=utf-8'
        And header authorization = 'Bearer ' + token
        And retry until response.total > 0
        And method get
        Then status 200
        * def newPatientTotal = response.total
        Then match newPatientTotal == 1

    Scenario: Different last name, verify 2 created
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


        * def lastName2 = dataGen.lastName()
        * set patientFhir.name[0].family = lastName2
        * def lastNameQuery = '?family:exact=' + lastName2
        * def patientSearchUrlByLastName2 = finalPatientUrl + lastNameQuery

        Given url patientUrl
        And header Content-Type = 'application/json; charset=utf-8'
        And header authorization = 'Bearer ' + token
        And request patientFhir
        And method post
        Then status 201

        Given url patientSearchUrlByLastName2
        And header Content-Type = 'application/json; charset=utf-8'
        And header authorization = 'Bearer ' + token
        And retry until response.total > 0
        And method get
        Then status 200

    Scenario: Different first name, verify 2 created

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

        * def firstName2 = dataGen.firstName()
        * set patientFhir.name[0].given[0] = firstName2
        Then karate.log(firstName2)
        Given url patientUrl
        And header Content-Type = 'application/json; charset=utf-8'
        And header authorization = 'Bearer ' + token
        And request patientFhir
        And method post
        Then status 201

        Given url patientSearchUrlByLastName
        And header Content-Type = 'application/json; charset=utf-8'
        And header authorization = 'Bearer ' + token
        And retry until response.total > 1
        And method get
        Then status 200
        * def newPatientTotal = response.total
        Then match newPatientTotal == 2

    Scenario: Different SSN, verify 2 created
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


        * def ssn2 = dataGen.ssn()
        * set patientFhir.identifier[1].value = ssn2

        Given url patientUrl
        And header Content-Type = 'application/json; charset=utf-8'
        And header authorization = 'Bearer ' + token
        And request patientFhir
        And method post
        Then status 201

        Given url patientSearchUrlByLastName
        And header Content-Type = 'application/json; charset=utf-8'
        And header authorization = 'Bearer ' + token
        And retry until response.total > 1
        And method get
        Then status 200
        * def newPatientTotal = response.total
        Then match newPatientTotal == 2


    Scenario: Different MRN, verify 2 created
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


        * def mrn2 = dataGen.returnRandomNumericalString(8)
        * set patientFhir.identifier[0].value = mrn2

        Given url patientUrl
        And header Content-Type = 'application/json; charset=utf-8'
        And header authorization = 'Bearer ' + token
        And request patientFhir
        And method post
        Then status 201

        Given url patientSearchUrlByLastName
        And header Content-Type = 'application/json; charset=utf-8'
        And header authorization = 'Bearer ' + token
        And retry until response.total > 1
        And method get
        Then status 200
        * def newPatientTotal = response.total
        Then match newPatientTotal == 2

    Scenario: Different DOB, verify 2 created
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


        * def dob2 = dataGen.dateOfBirth()
        * set patientFhir.birthDate = dob2

        Given url patientUrl
        And header Content-Type = 'application/json; charset=utf-8'
        And header authorization = 'Bearer ' + token
        And request patientFhir
        And method post
        Then status 201

        Given url patientSearchUrlByLastName
        And header Content-Type = 'application/json; charset=utf-8'
        And header authorization = 'Bearer ' + token
        And retry until response.total > 1
        And method get
        Then status 200
        * def newPatientTotal = response.total
        Then match newPatientTotal == 2