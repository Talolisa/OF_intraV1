package userManagement;

import com.intuit.karate.junit5.Karate;

public class UserManagementRunner {

    @Karate.Test
    Karate testAuth() {
        return Karate.run("classpath:userManagement")
                .relativeTo(getClass());
    }
}
