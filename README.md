Должен быть предустановленный minikube и kubectl.

Приложение имеет несколько простых ендпоинтов, которые с вероятностью 10% генерируют исключение, в остальных 90%
отдают случайное число. Приложение запускается как сервис кубернетеса, оно доступно по nginx-ingress-controller и
через ноды напрямую. В grafana собираются метрики, демонстрирующие разницу в запросах для запросов напрямую через ноду и
для запросов через nginx-ingress, используя файл spam.sh для автогенерации запросов. 

Узнать IP кубера (будет IP по котором достучимся до nginx по 80 порту):
kubectl get nodes -o wide
Изменить hosts:
sudo nano /etc/hosts
меняем на {IP_minikube} arch.homework
Для проверки работоспособности выполняем curl:
curl -H "Host: arch.homework" http://{IP_minikube}/health

Стартуем миникуб.
minikube start

Создание приложения. Сбилдить образ.
make -f build.mk all

Подготавливаем миникуб (пулим образ), запускаем чарт с помощью Helm.
make -f install.mk install-test

Установка nginx-ingress-controller через Helm.
make -f install-nginx-ingress.mk all

Поднимаем дашборд кубернетеса.
minikube dashboard

Установка дополнительных чартов.
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo update

Установка prometheus.
helm install stack prometheus-community/kube-prometheus-stack -f prometheus/prometheus.yaml

Применить манифесты кубернетеса. (без Helm). 
kubectl apply -f prometheus/rs.yaml -f prometheus/service-monitor.yaml -f prometheus/ingress-controller-monitor.yaml

Поднимаем сервис для доступа из вне. Из этого шага можно получить IP:PORT для файла spam.sh
minikube service grafana-kuber-app 

Поднимаем prometheus и grafana.
kubectl port-forward service/prometheus-operated 9090
kubectl port-forward service/stack-grafana  9000:80
доступ в grafana: admin / prom-operator

Удалить/очистить кубернетес.
[clean.mk](clean.mk)

Для генерирования метрик использовать файл:
[spam.sh](spam.sh)