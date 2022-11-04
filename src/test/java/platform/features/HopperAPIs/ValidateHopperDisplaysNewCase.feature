Feature: Create Case, Validate Hopper Displays

  Background: Set up
    * def GetFhir = Java.type('helpers.GCPDropHL7GetFhir')
    * def token = GetFhir.getAccessToken()
    * def dataGen = Java.type('helpers.dataGen')
    * def patientFhir = read('classpath:helpers/patientFhir.json')
    * def appointmentFhir = read('classpath:helpers/appointmentFhir.json')
    * def lastName = dataGen.lastName()
    * set patientFhir.name[0].family = lastName
    * def lastNameQuery = '?family:exact=' + lastName
    * def appointmentSearchUrlByPatientId = appointmentUrl + '?patient='
    * def patientSearchUrlByLastName = patientUrl + lastNameQuery
    * def appointmentSearchUrlByPatientId = appointmentUrl + '?patient='
    * configure retry = { count: 10, interval: 5000 }
    * def hopperStartDate = dataGen.daysFromDate(1)
    * def hopperEndDate = dataGen.daysFromDate(30)
    * def hopperDBURL = dataGen.createHopperAPIRequest(hopperStartDate, hopperEndDate)
    * def hopperSortMethod = "&orderBy=asc&page=1"

  Scenario: Create Patient Resource, Get Patient ID, Create Appointment Resource, Get Appointment ID
   # get a count of all current cases in inputted date range (hopperStartDate - hopperEndDate)
    Given url hopperDBURL + hopperSortMethod
    And header Content-Type = 'application/json; charset=utf-8'
    And method get
    Then status 200
    * def caseNumber = response.count
    Then karate.log(caseNumber)

    # First post a randomly created patient resource
    Given url patientUrl
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And request patientFhir
    And method post
    Then status 201

    # Now verify and GET this patient resource via generated last name. Save Patient ID, and set patient ID inside appointment resource template
    Given url patientSearchUrlByLastName
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And method get
    Then status 200
    * def patientInfo = response
    * def patientId = response.entry[0].resource.id
    * def appointmentPatientId = "Patient/" + patientId
    * set appointmentFhir.participant[2].actor.reference = appointmentPatientId

    # Post randomly created appointment resource using patient ID from prior step
    Given url appointmentUrl
    And header Content-Type = 'application/json; charset=utf-8'
    And header authorization = 'Bearer ' + token
    And request appointmentFhir
    And method post
    Then status 201

    # Verify that a new case was added to case list for your date range, then validate it has the correct ID, and then verify ALL cases have correct data structure
    Given url hopperDBURL + hopperSortMethod
    And header Content-Type = 'application/json; charset=utf-8'
    And retry until response.count > caseNumber
    And method get
    Then status 200
    Then match response.cases[*]patients.fhirResourceId contains patientId
    And match each response.cases[*] == read('classpath:schemas/hopperDbQuerySchema.json')
