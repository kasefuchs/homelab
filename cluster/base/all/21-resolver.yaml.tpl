apiVersion: v1alpha1
kind: ResolverConfig
nameservers: {{ .Data.dnsServers | toRawJSON }}
searchDomains:
  disableDefault: true
