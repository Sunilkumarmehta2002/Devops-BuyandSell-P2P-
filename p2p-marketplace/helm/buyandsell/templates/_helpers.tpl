{{- define "buyandsell.name" -}}
{{- .Chart.Name | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{- define "buyandsell.fullname" -}}
{{- printf "%s-%s" .Release.Name (include "buyandsell.name" .) | trunc 63 | trimSuffix "-" -}}
{{- end -}}
