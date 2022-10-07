Feature: Send HL7 Message

    Background: Set up
        * def GetFhir = Java.type('helpers.GCPDropHL7GetFhir')
        * def token = GetFhir.getMLLPAccessToken()
        * def HL7 = read('classpath:helpers/hl7.json')

    Scenario: Create Patient Resource, Get Patient ID, Create Appointment Resource, Get Appointment ID
#First post a randomly created patient resource
        Given url 'https://us-east4-mt-hp-s-dev-b7e1.cloudfunctions.net/mllp-feeder-function'
        And header Content-Type = 'application/json'
        Then karate.log("MLLP Token:", token)
        And header authorization = 'bearer ' + token
        And request HL7
        And method post
        Then status 200
        