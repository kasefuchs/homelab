{{- range .Node.Data.userVolumes }}
---
apiVersion: v1alpha1
kind: UserVolumeConfig
name: {{ .name }}
volumeType: {{ .type }}
{{- if ne .type "directory" }}
provisioning: {{ .provisioning | toRawJson }}
{{- end }}
{{- if index . "encrypt" }}
encryption:
  provider: luks2
  keys:
    - slot: 0
      tpm: {}
{{- end }}
{{- end }}
