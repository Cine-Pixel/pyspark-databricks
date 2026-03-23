up: docker-compose.yml
	docker compose up --scale spark-worker=2 -d

down: docker-compose.yml
	docker compose down

up-build: docker-compose.yml
	docker compose up -d --build

down-v: docker-compose.yml
	docker compose down -v

push-hdfs: ./data/numbers.csv
	docker cp ./data/numbers.csv namenode:/numbers.csv
	docker exec -it namenode bash -c "hdfs dfs -mkdir -p /data; hdfs dfs -chmod 777 /data; hdfs dfs -put /numbers.csv /data/numbers.csv"
