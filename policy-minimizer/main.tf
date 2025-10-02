
data "external" "env_setup" {
  program = ["bash", "${path.module}/env-setup.sh"]
}

data "external" "policy_minimizer" {
  depends_on = [data.external.env_setup]
  program    = ["/tmp/venv/bin/python3.12", "${path.module}/minimizer.py"]

  query = {
    "policy" = var.input_policy
  }
}

output "policy" {
  value = data.external.policy_minimizer.result.policy
}
