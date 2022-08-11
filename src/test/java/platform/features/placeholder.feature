Feature: Obtain login credential for htest

@debug
    Scenario: Request token
* def dataGenerator = Java.type('helpers.DataGenerator')    
        Given url 'https://htest-identity.medtel.com/connect/v2/token'
        And header Content-Type = 'application/x-www-form-urlencoded'
        And request "grant_type=password&username=Kim.Humerick%40gfclinic.com&password=Passw0rd%21&scope=surgiscriptapi%20profile%20openid%20tenantId&client_id=surgiscript.react&client_secret=secret"
        When method post
        Then status 200
        * def token = response.access_token
        Then print token