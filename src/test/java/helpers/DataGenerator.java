package helpers;
import com.github.javafaker.Faker;
// import org.apache.commons.lang3.time.DateUtils;
import java.util.UUID;
// import java.util.Date;
// import java.text.DateFormat;
// import java.text.SimpleDateFormat;
// import java.util.Random;
import java.time.Instant;

 public class DataGenerator {
    
    public static String firstName() {
        Faker faker = new Faker();
        return faker.name().firstName();
    }
    public static String uuid() {
        String uuid = UUID.randomUUID().toString();
        return uuid;
    }

    public static String lastName() {
        Faker faker = new Faker();
        long now = Instant.now().toEpochMilli();
        String add = String.valueOf(now);
        return faker.name().lastName()+add;
    }
}
