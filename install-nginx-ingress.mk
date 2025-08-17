# Устанавливаем внешний (не встроенный) ingress-nginx контроллер для внешних запросов.
all:
# 	kubectl create namespace grafana-kuber-app-space || true
	helm repo add ingress-nginx https://kubernetes.github.io/ingress-nginx || true
	helm repo update
# 	helm upgrade ingress-nginx ingress-nginx \
#     --repo https://kubernetes.github.io/ingress-nginx \
#     --namespace ingress-nginx \
#     --set controller.metrics.enabled=true \
#     --set-string controller.podAnnotations."prometheus\.io/scrape"="true" \
#     --set-string controller.podAnnotations."prometheus\.io/port"="10254"
#
#     helm upgrade --install ingress-nginx ingress-nginx/ingress-nginx --namespace grafana-kuber-app-space -f manifests/nginx-ingress.yaml

	helm install nginx ingress-nginx/ingress-nginx -f manifests/nginx-ingress.yaml
