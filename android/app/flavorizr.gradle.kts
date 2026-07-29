import com.android.build.gradle.AppExtension

val android = project.extensions.getByType(AppExtension::class.java)

android.apply {
    flavorDimensions("flavor-type")

    productFlavors {
        create("staging") {
            dimension = "flavor-type"
            applicationId = "com.handy.project_boilerplates.staging"
            resValue(type = "string", name = "app_name", value = "Boilerplate Staging")
        }
        create("production") {
            dimension = "flavor-type"
            applicationId = "com.handy.project_boilerplates"
            resValue(type = "string", name = "app_name", value = "Boilerplate")
        }
    }

    buildFeatures.resValues = true
}