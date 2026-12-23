terraform {
  required_providers {
    docker = { source = "kreuzwerker/docker", version = "~> 3.0" }
  }
}
resource "docker_image" "py" {
  name = "python:3.12-slim"
}
resource "docker_container" "node" {
  count   = 2
  name    = "node${count.index + 1}"
  image   = docker_image.py.image_id
  command = ["sleep", "infinity"]
}
resource "local_file" "inventory" {
  filename = "inventory.ini"
  content  = join("\n", [for c in docker_container.node : "${c.name} ansible_connection=community.docker.docker ansible_python_interpreter=/usr/local/bin/python3"])
}
