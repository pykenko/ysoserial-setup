# JDK 8 gives the widest gadget-chain compatibility (CommonsCollections1-7, etc.)
FROM eclipse-temurin:8-jdk

ARG YSOSERIAL_VERSION=0.0.6
ARG YSOSERIAL_URL=https://github.com/frohoff/ysoserial/releases/download/v${YSOSERIAL_VERSION}/ysoserial-all.jar

WORKDIR /opt/ysoserial

# Download the prebuilt fat jar
ADD ${YSOSERIAL_URL} /opt/ysoserial/ysoserial.jar

# Convenience wrapper so `ysoserial <payload> '<cmd>'` works
RUN printf '#!/bin/sh\nexec java -jar /opt/ysoserial/ysoserial.jar "$@"\n' > /usr/local/bin/ysoserial \
    && chmod +x /usr/local/bin/ysoserial

# Default: print usage / list available payload generators
ENTRYPOINT ["java", "-jar", "/opt/ysoserial/ysoserial.jar"]
CMD []
