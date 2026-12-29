{{- range .Node.Data.kernelModules }}
---
apiVersion: v1alpha1
kind: KernelModuleConfig
name: {{ .name }}
{{- if index . "parameters" }}
parameters: {{ .parameters | toRawJSON }}
{{- end }}
{{- end }}
