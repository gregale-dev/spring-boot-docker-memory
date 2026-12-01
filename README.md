# Spring Boot Java 21 Docker memory test

A stateless Spring Boot 4.2.0 JSON API with Actuator readiness. The sample
uses a slimmed Java runtime and a 96 MiB maximum heap.

```bash
docker build --platform linux/amd64 -t spring-docker-guide .
docker run --rm --memory=256m -p 8080:8080 -e PORT=8080 spring-docker-guide
```

In another terminal check `/actuator/health/readiness` for `{"status":"UP"}`
and `/greet/world` for `{"message":"Hello, world!"}`.

For Gregale, use a fresh name in an account that permits the requested memory
size:

```bash
gregale deploy --path . --name YOUR_TEST_APP --create-only
gregale app scale YOUR_TEST_APP --ram 256 --cpu-millicores 1000
gregale deploy --path . --name YOUR_TEST_APP
gregale release verify DEPLOYMENT_UUID --app YOUR_TEST_APP --path /greet/world
```

Check the configured memory after deploy. Repeat in a second test app for a
different memory cap. The heap cap is not a total memory measurement or a sizing
recommendation for other workloads.
