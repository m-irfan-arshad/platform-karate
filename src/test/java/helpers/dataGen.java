package helpers;

public class dataGen {
    

    public static String firstName() {
        Faker faker = new Faker();
        return faker.name().firstName();
    }

}
