locals {
  maven_hosted_repositories = [
    {
      name           = "talend-updates",
      version_policy = "RELEASE"
    },
    {
      name           = "talend-custom-libs-snapshot",
      version_policy = "SNAPSHOT"
    },
    {
      name           = "talend-custom-libs-release",
      version_policy = "RELEASE"
    },
    {
      name           = "ice-it2a-talend-jobs-snapshots-local",
      version_policy = "SNAPSHOT"
    },
    {
      name           = "ice-it2a-talend-jobs-release-local",
      version_policy = "RELEASE"
    }
  ]
}
