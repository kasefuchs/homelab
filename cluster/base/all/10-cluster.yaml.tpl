machine:
  certSANs:
    - "127.0.0.1"
{{- range .Node.Data.addresses }}
    - "{{ splitList "/" . | first }}"
{{- end }}
    - '{{ .ClusterEndpoint.Host | splitList ":" | first }}'
---
apiVersion: v1alpha1
kind: KubeNetworkConfig
podSubnets: {{ .Data.podCidrs | toRawJSON }}
serviceSubnets: {{ .Data.serviceCidrs | toRawJSON }}
