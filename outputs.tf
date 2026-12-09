output "environments" {
  value = module.environments
}

output "repositories" {
  value = { for this_repo in github_repository.these : this_repo.name => this_repo.id }
}

output "repository_ids" {
  value = { for this_repo in github_repository.these : this_repo.name => this_repo.repo_id }
}

output "oidc_subject_claim_keys" {
  value = { for name, template in github_actions_repository_oidc_subject_claim_customization_template.these : name => template.include_claim_keys }
}
