Feature: Send HL7 Message

    Background: Set up
        * def GetFhir = Java.type('helpers.GCPDropHL7GetFhir')
        * def token = GetFhir.getMLLPAccessToken()
        * def HL7 = read('classpath:helpers/hl7.json')

        * def lastNameQuery = '?family:exact=' + "COSTANZA"
        * def patientSearchUrlByLastName = patientUrl + lastNameQuery
        * def token2 = GetFhir.getAccessToken()

    Scenario: Create Patient Resource, Get Patient ID, Create Appointment Resource, Get Appointment ID
        Given url 'https://us-east4-mt-hp-s-dev-b7e1.cloudfunctions.net/mllp-feeder-function'
        And header Content-Type = 'application/json'
        And header authorization = 'bearer ' + token
        And request HL7
        And method post


        # Then karate.log("Second attempt")
        # Given url 'https://us-east4-mt-hp-s-dev-b7e1.cloudfunctions.net/mllp-feeder-function'
        # And header Content-Type = 'application/json'
        # And header authorization = 'bearer ' + token
        # And request HL7
        # And method post
        # And retry until status 200
        # Then status 200
        

        #  Given url patientSearchUrlByLastName
        # And header Content-Type = 'application/json; charset=utf-8'
        # And header authorization = 'Bearer ' + token2
        # And method get
        # Then status 200
        # * def patientInfo = response
        # * def patientId = response.entry[0].resource.id
        # Then karate.log("Patient ID:", patientId)
        # * def appointmentPatientId = "Patient/" + patientId
        # * set appointmentFhir.participant[2].actor.reference = appointmentPatientId