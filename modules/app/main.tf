resource "local_file" "app_deployed" {
  filename = "app_deployed.txt"
  content  = "Application deployed to cluster with ID: ${var.cluster_id}"
}
