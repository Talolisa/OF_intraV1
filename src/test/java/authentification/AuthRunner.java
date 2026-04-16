package authentification;

import com.intuit.karate.junit5.Karate;

public class AuthRunner {

    @Karate.Test
    Karate testAuth() {
        return Karate.run("classpath:authentification")
                .relativeTo(getClass());
    }
}