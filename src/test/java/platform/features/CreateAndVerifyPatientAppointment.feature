Feature: Create Patient/Appointment Resource, Verify Creation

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

    Scenario: Create Patient Resource, Get Patient ID, Create Appointment Resource, Get Appointment ID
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
# verify and GET this appointment resource via Patient ID
        Given url appointmentSearchUrlByPatientId + patientId
        And header Content-Type = 'application/json; charset=utf-8'
        And header authorization = 'Bearer ' + token
        And method get
        Then status 200
        * def appointmentInfo = response
        * def appointmentId = response.entry[0].resource.id

        Then karate.log("Patient ID:", patientId)
        Then karate.log("Appointment ID:", appointmentId)
