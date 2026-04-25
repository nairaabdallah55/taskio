plugins {
    id("com.google.gms.google-services") version "4.4.4" apply false
}

allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

rootProject.buildDir = File("../build")

subprojects {
    project.buildDir = File(rootProject.buildDir, project.name)
    project.evaluationDependsOn(":app")
}

/* 👇 مهم جدًا لو عندك مشاكل Firebase */
buildscript {
    dependencies {
        classpath("com.google.gms:google-services:4.4.4")
    }
}

tasks.register<Delete>("clean") {
    delete(rootProject.buildDir)
}