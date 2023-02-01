package helpers;

import com.github.javafaker.Faker;

import java.net.URISyntaxException;
import java.text.ParseException;
import java.util.Base64;
import java.util.UUID;
import java.time.Instant;
import java.util.Date;
import java.text.DateFormat;
import java.text.SimpleDateFormat;
import org.apache.commons.lang3.time.DateUtils;
import org.apache.http.client.utils.URIBuilder;

public class dataGen {

    public static String firstName() {
        Faker faker = new Faker();
        return faker.name().firstName();
    }

    public static String base64(String test)  {
        String originalInput = String.valueOf(test);
        String encodedString = Base64.getEncoder().encodeToString(originalInput.getBytes());
        return encodedString;

    }

    public static String uuid() {
        String uuid = UUID.randomUUID().toString();
        return uuid;
    }

    public static String fhirUuid() {
        String fhirUuid = UUID.randomUUID().toString();
        return fhirUuid;
    }

    public static String lastName() {
        Faker faker = new Faker();
      //  long now = Instant.now().toEpochMilli();
      //   String add = String.valueOf(now);
        return faker.name().lastName();
    }

    public static String dateOfBirth() {
        Faker faker = new Faker();
        DateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd");
        Date randomDob = faker.date().birthday(60, 100);
        return dateFormat.format(randomDob);
    }

    public static String daysAgoDate(int minusDays) {
        DateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss'Z'");
        Date daysAgoDate = DateUtils.addDays(new Date(), -minusDays);
        String formattedDate = dateFormat.format(daysAgoDate);
        return formattedDate;
    }

    public static String daysFromDate(int addDays) {
        DateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss'Z'");
        Date daysFromDate = DateUtils.addDays(new Date(), +addDays);
        String formattedDate = dateFormat.format(daysFromDate);
        return formattedDate;
    }

    public static String ssn() {
        Faker faker = new Faker();
        return faker.idNumber().ssnValid();
    }

    public static String processDateDiffFormat() {
        Date todaysDate = new Date();
        DateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss'00.000000+00:00'");
        return dateFormat.format(todaysDate);
    }

    public static String processDate() {
        Date todaysDate = new Date();
        DateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss'Z'");
        return dateFormat.format(todaysDate);
    }

    public static String returnRandomNumericalString(int desiredLength) {
        Faker faker = new Faker();
        long randomLong = faker.number().randomNumber(desiredLength, true);
        return String.valueOf(randomLong);
    }

    public static String apptUuid() {
        String apptUuid = UUID.randomUUID().toString();
        return "ServiceRequest/" + apptUuid;
    }

    
   public static String createHopperAPIRequest(String startDate, String endDate) throws URISyntaxException, ParseException {
       SimpleDateFormat DateFor =new SimpleDateFormat("yyyy-MM-dd");
       Date date = DateFor.parse(startDate);
       Date date2 = DateFor.parse(endDate);
       String startDateFormatted = DateFor.format(date);
       String endDateFormatted = DateFor.format(date2);
        URIBuilder builder = new URIBuilder()
                .setScheme("http")
                .setHost("hopper-frontend-6teqjq4trq-uk.a.run.app")
                .setPath("/api/getCases")
                .addParameter("dateRangeStart", startDateFormatted)
                .addParameter("dateRangeEnd", endDateFormatted);
        String url = builder.toString();

        return url;
    }

}
