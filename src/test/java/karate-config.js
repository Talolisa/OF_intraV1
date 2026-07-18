function fn () {

    var env = karate.env || 'int';


    var config = {
        baseUrl: 'http://217.182.66.33:8080',
        timeout: 30000,
        accessToken: "",
        refreshToken: ""

    };
    var loginExec = karate.callSingle(
        "classpath:authentification/01-login-admin.feature",
        { baseUrl: config.baseUrl, timeout: config.timeout }

    );
    config.accessToken = loginExec.accessToken;
    config.refreshToken = loginExec.refreshToken;

    return config;
}