# clrmame Docker container
# Based on jlesage/baseimage-gui v4 (Ubuntu 24.04)
# Wine is used to run the Windows binary on Linux

FROM jlesage/baseimage-gui:ubuntu-24.04-v4

# Enable 32-bit architecture support and install Wine + dependencies
RUN printf 'root:x:0:0:root:/root:/bin/sh\n' > /tmp/.passwd && \
    printf 'root:x:0:\nstaff:x:50:\n' > /tmp/.group && \
    dpkg --add-architecture i386 && \
    apt-get update && \
    apt-get install -y --no-install-recommends \
        ca-certificates \
        curl \
        p7zip-full \
        unzip \
        wine \
        wine32 \
        wine64 \
        zip \
    && \
    # Find and install the latest clrmame binary
    CLRMAME_LATEST=$( \
        curl -fsSL https://mamedev.emulab.it/clrmamepro/ | \
        grep -o 'href="binaries/clrmame_v[0-9][0-9][0-9]\.zip"' | \
        grep -o 'binaries/clrmame_v[0-9][0-9][0-9]\.zip' | \
        sort -r | \
        head -1 \
    ) && \
    echo "Installing clrmame: $CLRMAME_LATEST" && \
    # Document version
    echo "$(basename --suffix=.zip "$CLRMAME_LATEST" | sed 's/clrmame_v//')" > /VERSIONS && \
    cat /VERSIONS && \
    # Install clrmame
    mkdir -p /opt/clrmame && \
    curl -fsSL -o /tmp/clrmame.zip "https://mamedev.emulab.it/clrmamepro/$CLRMAME_LATEST" && \
    unzip /tmp/clrmame.zip -d /opt/clrmame/ && \
    # Make wrapper.sh executable
    { [ -f /opt/clrmame/wrapper.sh ] && chmod +x /opt/clrmame/wrapper.sh || true; } && \
    # Set correct ownership and permissions
    chown -R 1000:1000 /opt/clrmame && \
    chmod -R 755 /opt/clrmame && \
    # Clean up
    apt-get remove -y ca-certificates curl && \
    apt-get autoremove -y && \
    apt-get clean -y && \
    rm -rf /var/lib/apt/lists/* /tmp/* /tmp/.passwd /tmp/.group

# Copy startup script
COPY startapp.sh /startapp.sh
RUN chmod +x /startapp.sh

# Set application name (v4 baseimage API)
RUN set-cont-env APP_NAME "clrmame"

# Default window size
RUN set-cont-env DISPLAY_WIDTH 1280
RUN set-cont-env DISPLAY_HEIGHT 768
