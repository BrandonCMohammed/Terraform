resource "aws_dlm_lifecycle_policy" "ebs_snapshot_cleanup" {
  description        = "Cleanup of unused EBS snapshots older than 3 months"
  execution_role_arn = aws_iam_role.dlm_lifecycle.arn
  state              = "ENABLED"

  policy_details {
    policy_type     = "EBS_SNAPSHOT_MANAGEMENT"
    resource_types  = ["VOLUME"]
    target_tags     = {
      Snapshot = "true"
    }

    schedule {
      name      = "delete-snapshots-3-months-plus"
      copy_tags = true

      create_rule {
        interval      = 24
        interval_unit = "HOURS"
      }

      retain_rule {
        interval      = 90
        interval_unit = "DAYS"
      }

      tags_to_add = {
        ManagedBy = "Satish"
      }
    }
  }
}
