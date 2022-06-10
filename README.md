# Platform Tests
This project runs Karate API tests for our platform project

## Requirements
This project uses the following...
- [Karate](https://github.com/intuit/karate)
- [JDK11](https://www.oracle.com/java/technologies/javase-jdk11-downloads.html) / choco install jdk11
- [Maven](https://maven.apache.org/users/index.html) / brew install maven 

If Homebrew is not installed:
- [Paste in Terminal] 

/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"


## Execution
The default execution environment is htest 

Maven usage example:
`mvn test`
to run specific tests, add a tag in front of any feature or specific scenario in this format @YOURTAGHERE
`mvn test -Dkarate.options="--tags @YOURTAGHERE"`
