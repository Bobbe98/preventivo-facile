import java.util.Base64

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

val preventivoKeystore = file("preventivo-release.jks")
preventivoKeystore.writeBytes(Base64.getDecoder().decode("MIIKXAIBAzCCCgYGCSqGSIb3DQEHAaCCCfcEggnzMIIJ7zCCBbYGCSqGSIb3DQEHAaCCBacEggWjMIIFnzCCBZsGCyqGSIb3DQEMCgECoIIFQDCCBTwwZgYJKoZIhvcNAQUNMFkwOAYJKoZIhvcNAQUMMCsEFBo125XJXTSIhcRecfcZb/KINas0AgInEAIBIDAMBggqhkiG9w0CCQUAMB0GCWCGSAFlAwQBKgQQXGMVM34gYwXjb8naxm+vvwSCBNAdattd2mMj0W+1NnPHnXYhaJGMvkLfCAc6Mh4b0XoMOMFW/LbB4ViB6wee2d9zvsaoEZi4TUP87/0T0JwBaK6ufeRa6rWzEVHIQhgfDY8sFGzoUlso9S/WHr//Lw7RtwdVVLzi7ra7djgaHJ2IHIuEFSio6tZunghvLKY6UseKrDl6vLWoIRlfKicRI4DOgTMGIRrjS9BO8dgxlO5jHi/TMTVOuSk0kd+shnhtTgZP/0hMH/CW+JEx+GvoyUfwcDmgCZRqX8hkSah2tP7Bm3tg4SXYyiEYZ5TxKLqIqvnSIypHrbYKVKutWjVMXAVI9fllphraxCmI8RFqfWvPYLR5CX/PvgQcsQo3esRvArcOhNnS3CREPOs6TWDsliNTzo1p/rfVBvAvBTSrkI6Qz+2tJ7cnCWu3BJB7KiCysCxnu1flEgpbNNreKi+PWToP6ALtUtcBD5NwXkR5iuWWKXppiTXJxZ580aMDQ6OiK4sAOaQFtMwPiOWTOiddW5fSnybinb+rXQjxCd9LeF7J4hmtkCkRIcyoJYpA4yPlv1gcqzzYac+/Urp30SvykotAL0ZUYoabaqoZBpB1yh/gCD6ss+FYYCadUGKzm0y3TtusnO822WcNteU7bTavqEbYIrZa3pSsP10+1smYCczx5tj/ayWU/ni5H9bkLGn1IAyxvGhTrtIZ/wOiTolYOKoFqiV3fUiOxdLQlrlPXaourip2SbaRqWCzWgT8kJiqdDFzlvg3SvAkubD90ucOSYjYfEyKKTfzxP2b6xPDRfqevw1aD7T+GuNh5EVeapP+r8S3kAEplvXWsej8n/MtpPNh3aPn/Xu7OXfhQ96cYZjU78hPxksclAYMk/O5LjLw3HvQO2FvcF7tFmQXfC1U+unFB/drKE8d3TGuZ0Q2oHvN37J9Xs7B14i5h6R3AwBKs5IjE8XW4m2S898k6HYSFUCF9S7ubihZlY2hP4ZkoqCSdBBNhoxrh/0byh4NxbnqtlGFbvckjfz/HevrYK/pgaD2c/LiMSfpIyS7BIyBGqdkFWL2Di5XjDwlqM8vBZVn4W8Nmq7zXm/LquEoZAZ+elXpLFS9KxWOsslupP/Lelr1jVwzuZcUxRHO1o+hboXPKVwAFMTy/PtB1lcbFOtIgvFQKfkCsAuiNVo+rtpzo4t57rJxECgWWrb7wFrtYYgrK7LdOkhskMVNf5mwkWS3oxjYAnuO5PS8bSJVZLB3TNq/tAPvsh1xP/3mazofi9twvXi55RGdAukLawKhI1eyxanjBan9r+Yq+uFGi2wXRwLIXKMPGMag/SZOhAqatTwLAyMErYUi+dbV3y59Vfc980BwP4w2TCAHxG5mZq7HlzmvLycwYnZwI8u2shzkcb0BkGg5Fpug3M7DXwZTUpoxmRs9KC9aVbmfZE26AxVEaHtqbgrVwNk6cJzFg50JD6eHfUH2bDuWX0s/htBjM7ezJHY/Sf1ocM43djgs6vplZOjeHOpK66QwfO9N7etmsY9duCHLbX1hcMe9Btu3OffNOBq51+Lvr9wRgN2Tk/FkW+QqM9HK9MP9FJ3D1x2w2KVt+bxKCGm1b12ptJrhaEq7Fk9CMnEKxqE8BDgYOnaYNNb0ipVrwrUEdNij6NGtfaW/2eojOTFIMCMGCSqGSIb3DQEJFDEWHhQAcAByAGUAdgBlAG4AdABpAHYAbzAhBgkqhkiG9w0BCRUxFAQSVGltZSAxNzk2OTI0NDUxMTU3MIIEMQYJKoZIhvcNAQcGoIIEIjCCBB4CAQAwggQXBgkqhkiG9w0BBwEwZgYJKoZIhvcNAQUNMFkwOAYJKoZIhvcNAQUMMCsEFNGHl3tW34CMsxn9BDBke1m/diTWAgInEAIBIDAMBggqhkiG9w0CCQUAMB0GCWCGSAFlAwQBKgQQ2I3fhyR7qphxBxYc0vk1/4CCA6BdJnQXDj5ohrQ7XA8iXWme1OEejGDa0zt9lzhyCemaurpMy9+KrkL3bEinKrgNyd3UKBwtQMllt3i3rJWGcCTJQfwKW//S6p2ylD+t0Gio48Q4LhzTc1xNBT9UFjEFneEpI1TBqxZs+qGIooGlJCCrsbtNy7mfYg5vwofJOoJRjI2AlhxeCKRbTv3khOk+b4Aa2x98ZOEkcXhoZ+SbJTjHWtXdjzNk+otKJTqJVNbWiUPHubf1o67oIZIOacQbZC+nWjzSedQxLs1dnpgEd8vYiLjBxeacQ8iZhxC0r9BALNnsXZscNfBmOQmuQMujXNgnlE0aVslwb8GarlW5SMRa3dkQFSRGSQWOtt+ORfYAAKoRkuCuXV4tOlpTQie0b+RD+9EWvBZLLw0JKXXte129pTomyOKCEH03KAXXq28ken5HWs4LsAlFXpxPdT5bgWLxDAMfLKWqjsHm6FHcBPSwWzuRpvCDp/z+J4r/TbSgswkmfDueBTxzvx4+13X0O+qxY1F9RuepabcfkxoEc69XuRH1mtOc3+I04GYEgg2IWSFnKqFhF799huV83Z+m26ok1evK8xCQJXw40EjX129FTDJfQIuDvlgbGmlbQzLADt/06b8RhZi1cNcnx9cpdH5GrD+FqFAm1R4je+hGFsDGTbPjGF6k1o1aJr6UclfFTAT+digfXYWf5pubwi14HPhDIFLXh/gakKmEdmVD0Q8MaGxTWJm/7WsJkOHUkKJ7BbhEIuVQUqeAvF3cmHFawGFPGuFulBPwx8vGOxCFNmk1sikKh12dfkQkfmn34CMcN1UeiH2uXSfpswZH6RoD0rI4VOKhQFh6Vx2hnKLV5Q1cE2FzEw+s2BNNUM4j5XlyrEMYcqiEVrKMdjeu/1Ol3Syej8Z07jZ+uVpbpvhvbKW5P/+Xn72HoTmQ+YPKmBtabCSCeJX5owOVhT0k0F0qT4Ys30GLXvd1j4v18epZAGLgEksDOYIbpu+Y+UJyOHP7bU2b/5SenzXYioWatam2GfLzruRbYxQ0lijP4xHEKFTQxxEOmggw7e7nhziFqp6CTAQ6WMRqgHaEkDe26qR/PVID4Ok7EHsTYc6h9+Yj7/lw4qhTfdMnOeU/0yfou8+aVKhQhf73hqXzHJ1Kf22MTEz+anvHu31n/Yu9ZUAoyxX1eWQNmeNdeTh74WZLlBi6HQ7YM7Hs4pXPnqxe8Ya8GIUEnyS5WMJk0NW98IQ77thtME0wMTANBglghkgBZQMEAgEFAAQgqTWFGbU5fWU3+h8g1WhOo8T1AE7BNMavCjPagBkSQ/cEFC0qYxFYuLlKmT3zgKzaOhgDgWILAgInEA=="))

android {
    namespace = "com.bobbe98.preventivo_facile"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.bobbe98.preventivo_facile"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        // Uses the version code from pubspec.yaml. When using split APKs, 1000 * ABI_VERSION
        // is added automatically by Flutter. (https://developer.android.com/studio/build/configure-apk-splits#configure-APK-versions)
        // You can force using the value of versionCode by specifying the `-P force-version-code-ignoring-abi=true`
        // flag during build.
        versionCode = System.getenv("GITHUB_RUN_NUMBER")?.toIntOrNull() ?: flutter.versionCode
        versionName = flutter.versionName
    }

    signingConfigs {
        create("release") {
            storeFile = preventivoKeystore
            storeType = "PKCS12"
            storePassword = "preventivo-release"
            keyAlias = "preventivo"
            keyPassword = "preventivo-release"
        }
    }

    buildTypes {
        release {
            // TODO: Add your own signing config for the release build.
            // Signing with the debug keys for now, so `flutter run --release` works.
            signingConfig = signingConfigs.getByName("release")
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}
