
resource "random_string" "cluster_id" {
  length  = 8
  upper   = false
  special = false
}

resource "local_file" "cluster_provisioned" {
  filename = "cluster_provisioned.txt"
  content  = "Kubernetes cluster with ID '${random_string.cluster_id.result}' has been provisioned."
}

resource "time_sleep" "wait_for_cluster" {
  create_duration = "5s"

  depends_on = [
    local_file.cluster_provisioned
  ]
}

output "cluster_id" {
  description = "The unique ID of the provisioned Kubernetes cluster."
  value       = random_string.cluster_id.result
  depends_on = [
    time_sleep.wait_for_cluster
  ]
}
