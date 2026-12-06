{{- with index .Data "vipAddress" }}
apiVersion: v1alpha1
kind: Layer2VIPConfig
link: bond0
name: "{{ . }}"
{{- end }}
