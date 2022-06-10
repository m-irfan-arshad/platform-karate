package platform;


import com.intuit.karate.junit5.Karate;

class HamiltonTest {
    @Karate.Test
    Karate testAll() {
        return Karate.run().relativeTo(getClass());
    }

}
