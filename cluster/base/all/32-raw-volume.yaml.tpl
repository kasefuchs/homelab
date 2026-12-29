{{- range .Node.Data.rawVolumes }}
---
apiVersion: v1alpha1
kind: RawVolumeConfig
name: {{ .name }}
provisioning: {{ .provisioning | toRawJSON }}
{{- end }}
