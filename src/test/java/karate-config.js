function fn() {
  var env = karate.env; // get system property 'karate.env'

  karate.log('karate.env system property was:', env);
  if (!env) {
    env = 'dev';
  }
  var config = {
    env: env,
    patientUrl: 'https://healthcare.googleapis.com/v1/projects/mt-hp-s-dev-b7e1/locations/us-east4/datasets/datastore/fhirStores/fhirstore/fhir/Patient',
    finalPatientUrl: 'https://healthcare.googleapis.com/v1/projects/mt-hp-s-dev-b7e1/locations/us-east4/datasets/datastore/fhirStores/finalFhirStore/fhir/Patient',
    appointmentUrl: 'https://healthcare.googleapis.com/v1/projects/mt-hp-s-dev-b7e1/locations/us-east4/datasets/datastore/fhirStores/fhirstore/fhir/Appointment',
    finalAppointmentUrl: 'https://healthcare.googleapis.com/v1/projects/mt-hp-s-dev-b7e1/locations/us-east4/datasets/datastore/fhirStores/finalFhirStore/fhir/Appointment',
    encounterUrl: 'https://healthcare.googleapis.com/v1/projects/mt-hp-s-dev-b7e1/locations/us-east4/datasets/datastore/fhirStores/fhirstore/fhir/Encounter',
    serviceRequestUrl: 'https://healthcare.googleapis.com/v1/projects/mt-hp-s-dev-b7e1/locations/us-east4/datasets/datastore/fhirStores/fhirstore/fhir/ServiceRequest',
    bundleUrl: 'https://healthcare.googleapis.com/v1/projects/mt-hp-s-dev-b7e1/locations/us-east4/datasets/datastore/fhirStores/fhirstore/fhir/Bundle'


  }
  if (env == 'dev') {
    // customize
    // e.g. config.foo = 'bar';
  } else if (env == 'e2e') {
    // customize
  }
  return config;
}