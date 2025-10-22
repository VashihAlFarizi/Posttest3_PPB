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
/**
 * Removed forced evaluation of ':app' to avoid premature configuration that triggers NDK validation
 * during root project configuration. Let AGP/Gradle configure subprojects as needed.
 *
 * If you need to ensure ':app' is configured before a specific task, declare proper task dependencies
 * instead of forcing global evaluation order.
 */

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
