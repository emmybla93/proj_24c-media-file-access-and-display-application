// Top-level build file for the Media File Access Android application.
// Plugin versions are declared here using the version catalog (libs.versions.toml)
// and applied per-module in each module's build.gradle.kts.
plugins {
    alias(libs.plugins.android.application) apply false
    alias(libs.plugins.kotlin.android) apply false
    alias(libs.plugins.hilt) apply false
    alias(libs.plugins.kotlin.kapt) apply false
}

tasks.register<Delete>("clean") {
    delete(rootProject.buildDir)
}
