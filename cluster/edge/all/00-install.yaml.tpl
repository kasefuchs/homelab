apiVersion: v1alpha1
kind: UnattendedInstallConfig
provisioning: {{ .Node.Data.systemDisk.provisioning | toRawJson }}
