Feature: Get Token for Worklist APIs

  Background:
    Given url 'https://dev-irv2hdlgwsigxem7.us.auth0.com/oauth/token'

  Scenario: Create a new patient
    And request
            """
            {
                "client_id": "80yCy1zhlfTxDXhC4VTAFM8b3iiH4Rd6",
                "client_secret": "SH33x49n2PQkU5BARE23ReNVyTz9qd1upnCzz6MoD6M-rXc7X_wwv4oebn1EvKp7",
                "grant_type": "client_credentials"
            }
            """
    When method post
    Then status 200
#    * def token = response.access_token

#  AUTH0_CLIENT_ID='80yCy1zhlfTxDXhC4VTAFM8b3iiH4Rd6'
#  AUTH0_SECRET='09e6648fd686b0b0a32955bf7897e9e92511ae84de3891c19adc63b37b41347e'
#  AUTH0_CLIENT_SECRET='SH33x49n2PQkU5BARE23ReNVyTz9qd1upnCzz6MoD6M-rXc7X_wwv4oebn1EvKp7'