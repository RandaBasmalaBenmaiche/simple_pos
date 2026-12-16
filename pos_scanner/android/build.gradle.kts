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
}
subprojects {
    project.evaluationDependsOn(":app")
}

// universal_ble 3.5 is written for AGP 9, which compiles Kotlin itself: its
// build script uses `kotlin { }` without applying the Kotlin plugin. This app
// is on AGP 8, so apply the plugin to such Android library modules as soon
// as they apply com.android.library (before their `kotlin { }` block runs).
// Remove this once the app moves to AGP 9.
val modulesWithoutKotlinPlugin = setOf("universal_ble")
subprojects {
    if (name in modulesWithoutKotlinPlugin) {
        pluginManager.withPlugin("com.android.library") {
            if (!pluginManager.hasPlugin("org.jetbrains.kotlin.android")) {
                pluginManager.apply("org.jetbrains.kotlin.android")
            }
        }
    }
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
