# These resources already existed in the AWS account (from an earlier deployment
# whose Terraform state is not in the current S3 backend). Import blocks adopt
# them into state instead of failing with "already exists". Once imported they
# are no-ops and can be left in place.

import {
  to = aws_iam_role.cluster_role
  id = "eks-cluster-role"
}

import {
  to = aws_iam_role.worker_role
  id = "eks-worker-role"
}

import {
  to = aws_iam_role.ebs_csi_role
  id = "AmazonEKS_EBS_CSI_DriverRole"
}

import {
  to = aws_db_subnet_group.sub-grp
  id = "main"
}
