terraform {
  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.31"
    }
  }
}

provider "kubernetes" {
  config_path = "~/.kube/config"
}

resource "kubernetes_deployment" "flask" {
  metadata {
    name = "flask-app"
    labels = {
      app = "flask-app"
    }
  }

  spec {
    replicas = 1
    selector {
      match_labels = {
        app = "flask-app"
      }
    }
    template {
      metadata {
        labels = {
          app = "flask-app"
        }
      }
      spec {
        container {
          name  = "flask-app"
          image = "jeffin143/flask-app:latest"
          image_pull_policy = "Always"
          port {
            container_port = 5000
          }
        }
      }
    }
  }
}
resource "kubernetes_service" "flask" {
  metadata {
    name = "flask-service"
  }

  spec {
    selector = {
      app = "flask-app"
    }
    type = "NodePort"
    port {
      protocol    = "TCP"
      port        = 5000
      target_port = 5000
      node_port   = 30001
    }
  }
}
