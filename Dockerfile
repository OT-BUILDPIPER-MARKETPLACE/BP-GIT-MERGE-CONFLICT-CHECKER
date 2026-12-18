
FROM alpine:3.24

# Upgrade existing packages and install required dependencies
RUN apk upgrade --no-cache && \
    apk add --no-cache bash jq

# Copy build script
COPY --chmod=755 build.sh ./build.sh

# Copy BuildPiper shell functions
COPY BP-BASE-SHELL-STEPS /opt/buildpiper/shell-functions/

ENV SLEEP_DURATION=5s
ENV ACTIVITY_SUB_TASK_CODE=REPLACE_IT
ENV VALIDATION_FAILURE_ACTION=WARNING

ENTRYPOINT ["./build.sh"]
