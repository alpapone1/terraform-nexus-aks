resource "nexus_security_role" "talend_updates_admin" {
  depends_on = [nexus_repository_maven_hosted.maven_hosted_repositories]
  roleid     = "talend-updates-admin"
  name       = "talend-updates-admin"
  privileges = [
    "nx-repository-view-maven2-talend-updates-add",
    "nx-repository-view-maven2-talend-updates-browse",
    "nx-repository-view-maven2-talend-updates-edit",
    "nx-repository-view-maven2-talend-updates-read",
    "nx-script-*-run"
  ]
}

resource "nexus_security_role" "talend_updates_read_only" {
  depends_on = [nexus_repository_maven_hosted.maven_hosted_repositories]
  roleid     = "talend-updates-read-only"
  name       = "talend-updates-read-only"
  privileges = [
    "nx-repository-view-maven2-talend-updates-read",
    "nx-repository-view-maven2-talend-updates-browse",
    "nx-script-*-run"
  ]
}

resource "nexus_security_role" "talend_custom_libs_admin" {
  depends_on = [nexus_repository_maven_hosted.maven_hosted_repositories]
  roleid     = "talend-custom-libs-admin"
  name       = "talend-custom-libs-admin"
  privileges = [
    "nx-repository-view-maven2-talend-custom-libs-release-*",
    "nx-repository-view-maven2-talend-custom-libs-snapshot-*",
    "nx-script-*-run"
  ]
}

resource "nexus_security_role" "talend_custom_libs_snapshot_read_only" {
  depends_on = [nexus_repository_maven_hosted.maven_hosted_repositories]
  roleid     = "talend-custom-libs-snapshot-read-only"
  name       = "talend-custom-libs-snapshot-read-only"
  privileges = [
    "nx-repository-view-maven2-talend-custom-libs-snapshot-browse",
    "nx-repository-view-maven2-talend-custom-libs-snapshot-read",
    "nx-script-*-run"
  ]
}

resource "nexus_security_role" "talend_custom_libs_release_read_only" {
  depends_on = [nexus_repository_maven_hosted.maven_hosted_repositories]
  roleid     = "talend-custom-libs-release-read-only"
  name       = "talend-custom-libs-release-read-only"
  privileges = [
    "nx-repository-view-maven2-talend-custom-libs-release-browse",
    "nx-repository-view-maven2-talend-custom-libs-release-read",
    "nx-script-*-run"
  ]
}

resource "nexus_security_role" "ice-it2a-talend-jobs_admin" {
  depends_on = [nexus_repository_maven_hosted.maven_hosted_repositories]
  roleid     = "ice-it2a-talend-jobs-admin"
  name       = "ice-it2a-talend-jobs-admin"
  privileges = [
    "nx-repository-view-maven2-ice-it2a-talend-jobs-release-local-*",
    "nx-repository-view-maven2-ice-it2a-talend-jobs-snapshots-local-*",
    "nx-script-*-run"
  ]
}

resource "nexus_security_role" "ice_it2a_talend_jobs_snapshots_local" {
  depends_on = [nexus_repository_maven_hosted.maven_hosted_repositories]
  roleid     = "ice-it2a-talend-jobs-snapshots-local-read-only"
  name       = "ice-it2a-talend-jobs-snapshots-local-read-only"
  privileges = [
    "nx-repository-view-maven2-ice-it2a-talend-jobs-snapshots-local-browse",
    "nx-repository-view-maven2-ice-it2a-talend-jobs-snapshots-local-read",
    "nx-script-*-run"
  ]
}

resource "nexus_security_role" "ice_it2a_talend_jobs_release_local" {
  depends_on = [nexus_repository_maven_hosted.maven_hosted_repositories]
  roleid     = "ice-it2a-talend-jobs-release-local-read-only"
  name       = "ice-it2a-talend-jobs-release-local-read-only"
  privileges = [
    "nx-repository-view-maven2-ice-it2a-talend-jobs-release-local-browse",
    "nx-repository-view-maven2-ice-it2a-talend-jobs-release-local-read",
    "nx-script-*-run"
  ]
}
