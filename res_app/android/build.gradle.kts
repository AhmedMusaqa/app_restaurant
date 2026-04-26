allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)

    configurations.all {
        resolutionStrategy {
            force("org.jetbrains.kotlin:kotlin-stdlib:2.1.0")
            force("org.jetbrains.kotlin:kotlin-stdlib-jdk7:2.1.0")
            force("org.jetbrains.kotlin:kotlin-stdlib-jdk8:2.1.0")
            // Force older androidx versions compatible with AGP 8.5.0
            force("androidx.core:core:1.13.1")
            force("androidx.core:core-ktx:1.13.1")
            force("androidx.activity:activity:1.9.0")
            force("androidx.activity:activity-ktx:1.9.0")
            force("androidx.fragment:fragment:1.8.0")
            force("androidx.fragment:fragment-ktx:1.8.0")
            force("androidx.lifecycle:lifecycle-common:2.8.2")
            force("androidx.lifecycle:lifecycle-runtime:2.8.2")
            force("androidx.lifecycle:lifecycle-process:2.8.2")
            force("androidx.window:window:1.3.0")
            force("androidx.window:window-java:1.3.0")
            force("androidx.navigationevent:navigationevent-android:1.0.0-alpha01")
        }
    }
}
subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
