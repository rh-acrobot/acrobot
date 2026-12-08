FROM registry.access.redhat.com/ubi9/openjdk-21@sha256:a82382ed4e50681fd21f55be3da408fbd0c4264c0495b59634384c6cf168bbd0 as builder
RUN mkdir /opt/app
COPY gradle /opt/app/gradle
COPY gradlew /opt/app/gradlew
COPY build.gradle.kts settings.gradle.kts /opt/app
COPY src /opt/app/src
WORKDIR /opt/app
RUN ./gradlew test
RUN ./gradlew install

FROM registry.access.redhat.com/ubi9/openjdk-21@sha256:a82382ed4e50681fd21f55be3da408fbd0c4264c0495b59634384c6cf168bbd0
COPY --from=builder /opt/app/build/install/acrobot-slack /opt/app
WORKDIR /opt/app
CMD ["/opt/app/bin/acrobot-slack"]
