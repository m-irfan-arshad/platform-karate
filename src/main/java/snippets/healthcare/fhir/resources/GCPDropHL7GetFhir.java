

package snippets.healthcare.fhir.resources;


import com.google.api.client.http.HttpRequestInitializer;
import com.google.api.client.http.javanet.NetHttpTransport;
import com.google.api.client.json.JsonFactory;
import com.google.api.client.json.gson.GsonFactory;
import com.google.api.services.healthcare.v1.CloudHealthcare;
import com.google.api.services.healthcare.v1.CloudHealthcareScopes;
import com.google.auth.http.HttpCredentialsAdapter;
import com.google.auth.oauth2.GoogleCredentials;
import org.apache.http.HttpEntity;
import org.apache.http.HttpResponse;
import org.apache.http.client.HttpClient;
import org.apache.http.client.methods.HttpUriRequest;
import org.apache.http.client.methods.RequestBuilder;
import org.apache.http.client.utils.URIBuilder;
import org.apache.http.entity.StringEntity;
import org.apache.http.impl.client.HttpClients;
import org.apache.http.util.EntityUtils;

import java.io.IOException;
import java.net.URISyntaxException;
import java.util.Collections;

public class GCPDropHL7GetFhir {

  private static final String API_ENDPOINT = "https://healthcare.googleapis.com";
  private static final JsonFactory JSON_FACTORY = GsonFactory.getDefaultInstance();
  private static final NetHttpTransport HTTP_TRANSPORT = new NetHttpTransport();

  public static void fhirResourceSearchGet(String resourceName)
      throws IOException, URISyntaxException {

    HttpClient httpClient = HttpClients.createDefault();
    String uri = String.format("%s/v1/%s", API_ENDPOINT, resourceName);
    URIBuilder uriBuilder = new URIBuilder(uri).setParameter("access_token", getAccessToken());


    HttpUriRequest request =
        RequestBuilder.get()
            .setUri(uriBuilder.build())
            .build();

    // Execute the request and process the results.
    HttpResponse response = httpClient.execute(request);
    HttpEntity entity = response.getEntity();

    if (entity != null) {
      String retSrc = EntityUtils.toString(entity);

        System.out.println(retSrc);
    }
  }


  private static String getAccessToken() throws IOException {
    GoogleCredentials credential =
        GoogleCredentials.getApplicationDefault()
            .createScoped(Collections.singleton(CloudHealthcareScopes.CLOUD_PLATFORM));

    return credential.refreshAccessToken().getTokenValue();
  }


    public static void dropFileToMLLPAdapter()throws IOException, URISyntaxException {

        HttpClient httpClient = HttpClients.createDefault();

        URIBuilder uriBuilder = new URIBuilder("https://us-east4-medtel-349114.cloudfunctions.net/mllp-feeder-function").setParameter("access_token", getAccessToken());

        StringEntity requestEntity = new StringEntity("{\"fileName\": \"hl7test.rtf\"}");

        HttpUriRequest request =
                RequestBuilder.post()
                        .setUri(uriBuilder.build())
                        .setEntity(requestEntity)
                        .addHeader("Content-Type", "application/fhir+json")
                        .addHeader("Accept-Charset", "utf-8")
                        .addHeader("Accept", "application/fhir+json; charset=utf-8")
                        .build();

        // Execute the request and process the results.
        HttpResponse response = httpClient.execute(request);
        HttpEntity entity = response.getEntity();

        if (entity != null) {
            String retSrc = EntityUtils.toString(entity);

            System.out.println(retSrc);
        }
    }
}
