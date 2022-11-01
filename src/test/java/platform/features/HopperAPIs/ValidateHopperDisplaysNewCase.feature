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

        Scenario: Create Patient Resource, Get Patient ID, Create Appointment Resource, Get Appointment ID

                Given url 'https://hopper-frontend-6teqjq4trq-uk.a.run.app/api/getCases?dateRangeStart=Tue+Nov+01+2022+00%3A00%3A00+GMT%2B0000&dateRangeEnd=Wed+Nov+30+2022+23%3A59%3A59+GMT%2B0000&orderBy=asc&searchValue='
                And header Content-Type = 'application/json; charset=utf-8'
                And method get
                Then status 200
                * def caseNumber = response.length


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


                Given url 'https://hopper-frontend-6teqjq4trq-uk.a.run.app/api/getCases?dateRangeStart=Tue+Nov+01+2022+00%3A00%3A00+GMT%2B0000&dateRangeEnd=Wed+Nov+30+2022+23%3A59%3A59+GMT%2B0000&orderBy=asc&searchValue='
                And header Content-Type = 'application/json; charset=utf-8'
                And retry until response.length > caseNumber
                And method get
                Then status 200
                Then match response[*]patients.fhirResourceId contains patientId
                And match each response == read('classpath:schemas/hopperDbQuerySchema.json')
