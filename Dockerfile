FROM registry.access.redhat.com/ubi9/openjdk-21@sha256:21ed6ad5742eea72852bc09bd859d7ce6207c5f4b868919acd0f48fc922442fd as builder
RUN mkdir /opt/app
COPY gradle /opt/app/gradle
COPY gradlew /opt/app/gradlew
COPY build.gradle.kts settings.gradle.kts /opt/app
COPY src /opt/app/src
WORKDIR /opt/app
RUN ./gradlew test
RUN ./gradlew install

FROM registry.access.redhat.com/ubi9/openjdk-21@sha256:21ed6ad5742eea72852bc09bd859d7ce6207c5f4b868919acd0f48fc922442fd
COPY --from=builder /opt/app/build/install/acrobot-slack /opt/app
WORKDIR /opt/app
CMD ["/opt/app/bin/acrobot-slack"]
