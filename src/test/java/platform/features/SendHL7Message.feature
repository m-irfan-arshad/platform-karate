Feature: Send HL7 Message
# NOT READY YET DO NOT RUN
    Background: Set up
        * def GetFhir = Java.type('helpers.GCPDropHL7GetFhir')
        * def token = GetFhir.getAccessToken()
        * def dataGen = Java.type('helpers.dataGen')
        * def garbage = "this is garbage"
        * def HL7 = read('classpath:helpers/hl7.txt')
        * def encodedHL7 = dataGen.base64(HL7)
        * def HL7Request = read('classpath:helpers/brokenHL7.json')
#        * set HL7Request.message.data = encodedHL7

    Scenario: Create Patient Resource, Get Patient ID, Create Appointment Resource, Get Appointment ID
        Given url 'https://healthcare.googleapis.com/v1/projects/mt-hp-s-dev-b7e1/locations/us-east4/datasets/datastore/hl7V2Stores/hl7v2store/messages:ingest'
        And header Content-Type = 'application/json; charset=utf-8'
        And header authorization = 'Bearer ' + token
        And request HL7Request
        And karate.log(HL7Request)
        And method post




