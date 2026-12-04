{{/*
Expand the name of the chart.
*/}}
{{- define "vprofile.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
*/}}
{{- define "vprofile.fullname" -}}
{{- if .Values.fullnameOverride }}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- $name := default .Chart.Name .Values.nameOverride }}
{{- if contains $name .Release.Name }}
{{- .Release.Name | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" }}
{{- end }}
{{- end }}
{{- end }}

{{/*
Create chart name and version as used by the chart label.
*/}}
{{- define "vprofile.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Common labels shared across all resources.
*/}}
{{- define "vprofile.labels" -}}
helm.sh/chart: {{ include "vprofile.chart" . }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
app.kubernetes.io/part-of: {{ include "vprofile.name" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
{{- end }}

{{/*
Component-specific labels: expects dict "root" . "component" "mysql" "app" "vprodb" "tier" "database"
*/}}
{{- define "vprofile.componentLabels" -}}
{{ include "vprofile.labels" .root }}
app: {{ .app }}
tier: {{ .tier }}
app.kubernetes.io/name: {{ .app }}
app.kubernetes.io/instance: {{ .root.Release.Name }}
app.kubernetes.io/component: {{ .component }}
{{- end }}

{{/*
Component selector labels: expects dict "root" . "app" "vprodb"
*/}}
{{- define "vprofile.selectorLabels" -}}
app: {{ .app }}
app.kubernetes.io/instance: {{ .root.Release.Name }}
{{- end }}

{{/*
ServiceAccount name to use.
*/}}
{{- define "vprofile.serviceAccountName" -}}
{{- if .Values.serviceAccount.create }}
{{- default (include "vprofile.fullname" .) .Values.serviceAccount.name }}
{{- else }}
{{- default "default" .Values.serviceAccount.name }}
{{- end }}
{{- end }}

{{/*
Secret name containing MySQL and RabbitMQ credentials.
*/}}
{{- define "vprofile.secretName" -}}
{{- if .Values.secrets.existingSecret }}
{{- .Values.secrets.existingSecret }}
{{- else }}
{{- default (printf "%s-secrets" (include "vprofile.fullname" .)) .Values.secrets.nameOverride }}
{{- end }}
{{- end }}

{{/*
Component resource/service names (defaulting to vprofile app hostnames unless overridden).
*/}}
{{- define "vprofile.mysql.name" -}}
{{- default (printf "%s-mysql" (include "vprofile.fullname" .)) .Values.mysql.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{- define "vprofile.mysql.pvcName" -}}
{{- if .Values.mysql.persistence.existingClaim }}
{{- .Values.mysql.persistence.existingClaim }}
{{- else }}
{{- printf "%s-pvc" (include "vprofile.mysql.name" .) | trunc 63 | trimSuffix "-" }}
{{- end }}
{{- end }}

{{- define "vprofile.memcached.name" -}}
{{- default (printf "%s-memcached" (include "vprofile.fullname" .)) .Values.memcached.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{- define "vprofile.rabbitmq.name" -}}
{{- default (printf "%s-rabbitmq" (include "vprofile.fullname" .)) .Values.rabbitmq.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{- define "vprofile.tomcat.name" -}}
{{- default (printf "%s-tomcat" (include "vprofile.fullname" .)) .Values.tomcat.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{- define "vprofile.tomcat.serviceName" -}}
{{- default (include "vprofile.tomcat.name" .) .Values.tomcat.service.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}
