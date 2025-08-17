.PHONY: all

clean:
	mvn clean package -DskipTests

docker-build: clean
	docker build -t grafana-kuber-app:latest .

all: docker-build
