resource "aws_osis_pipeline_endpoint" "osis_pipeline_endpoints" {
  for_each = var.osis_pipeline_endpoints

  pipeline_arn = each.value.pipeline_arn
  region       = each.value.region

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
    }
  }

  dynamic "vpc_options" {
    for_each = each.value.vpc_options != null ? each.value.vpc_options : []
    content {
      security_group_ids = vpc_options.value.security_group_ids
      subnet_ids         = vpc_options.value.subnet_ids
    }
  }
}

