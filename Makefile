component = orders

.PHONY: build run docker-build clean

build:
	mvn clean package -DskipTests

run:
	MONGO_URL=mongodb://localhost:27017/orders AMQP_HOST=localhost mvn spring-boot:run

docker-build:
	docker build -t 241227969816.dkr.ecr.us-east-1.amazonaws.com/$(component) .
	docker push 241227969816.dkr.ecr.us-east-1.amazonaws.com/$(component):latest

clean:
	mvn clean

helm-install:
	helm repo add roboshop s3://rdbh3-helm/ --force-update
	helm repo update
	helm upgrade -i $(component) roboshop/roboshop -f helm/$(env).yaml