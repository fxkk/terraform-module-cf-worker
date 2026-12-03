
output "worker_name" {
  description = "Full script name of the Worker, including the random suffix."
  value       = cloudflare_workers_script.this.script_name
}

output "worker_url" {
  description = "Public URL of the Worker."
  # trimsuffix tolerates workers_dev_subdomain being given as "foo" or "foo.workers.dev".
  value = "https://${cloudflare_workers_script.this.script_name}.${trimsuffix(var.workers_dev_subdomain, ".workers.dev")}.workers.dev"
}
