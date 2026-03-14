resource "nexus_repository_maven_hosted" "maven_hosted_repositories" {
  for_each = { for maven_hosted_repository in local.maven_hosted_repositories : maven_hosted_repository.name => maven_hosted_repository }
  name     = each.value.name
  online   = true

  storage {
    blob_store_name                = "default"
    strict_content_type_validation = false
    write_policy                   = "ALLOW"
  }

  maven {
    version_policy      = each.value.version_policy
    layout_policy       = "STRICT"
    content_disposition = "INLINE"
  }
}
