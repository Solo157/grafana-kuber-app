.PHONY: all clean-minikube-docker clean-minikube

# clean-minikube-docker:
# 	eval $$(minikube docker-env) && \
# 	docker ps -a --filter ancestor=grafana-kuber-app:latest -q | xargs -r docker rm -f && \
# 	docker rmi grafana-kuber-app:latest --force && \
# 	eval $$(minikube docker-env -u)
#
# clean-minikube:
# 	helm uninstall nginx --namespace grafana-kuber-app-space || true && \
# 	helm uninstall grafana-kuber-app-space --namespace grafana-kuber-app-space --ignore-not-found || true
#
# all: clean-minikube-docker clean-minikube

minikube-delete:
	minikube delete