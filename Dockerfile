FROM gradle:9.9.3-jdk21@sha256:6ff88c00498d0330eb2b2c23087cbcff90b12a2c5ac07c80ad55c1fe4de0d36a as builder
USER root
COPY . .
RUN gradle --no-daemon build

FROM gcr.io/distroless/java21:latest@sha256:e5ddc8b22604bf842e43e0e3cc6694da4c3440714749121f024e2ee1d1808539
ENV JAVA_TOOL_OPTIONS -XX:+ExitOnOutOfMemoryError
COPY --from=builder /home/gradle/build/libs/fint-kontroll-resource-gateway-*.jar /data/app.jar
CMD ["/data/app.jar"]
