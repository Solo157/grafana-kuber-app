.PHONY: all prepare-docker-minikube install-test install-prod

prepare-docker-minikube:
# 	-kubectl create namespace grafana-kuber-app-space || true
	eval $$(minikube docker-env) && \
	docker build -t grafana-kuber-app:latest . && \
	eval $$(minikube docker-env -u)

install-test: prepare-docker-minikube
	helm install --generate-name ./mychart -f ./mychart/test-values.yaml

# install-prod: prepare-docker-minikube
# 	helm install grafana-kuber-app-space ./mychart -f ./mychart/prod-values.yaml -n grafana-kuber-app-space
#
# upgrade-test: prepare-docker-minikube
# 	helm uninstall grafana-kuber-app-space -n grafana-kuber-app-space || true
# 	helm install grafana-kuber-app-space ./mychart -f ./mychart/test-values.yaml -n grafana-kuber-app-space
#
# upgrade-prod: prepare-docker-minikube
# 	helm uninstall grafana-kuber-app-space -n grafana-kuber-app-space || true
# 	helm install grafana-kuber-app-space ./mychart -f ./mychart/prod-values.yaml -n grafana-kuber-app-space

