FROM node:26.15.1-trixie

# https://developer.android.com/studio#command-line-tools-only
ARG CMDLINE_TOOLS_VERSION=17093898
ARG CMDLINE_TOOLS_SHA1=004febf4fc1c08a429c3a8bb9811ce5b48c69652
# https://gradle.org/releases
ARG GRADLE_VERSION=9.9.4
ARG ANDROID_PLATFORM=37.2
ARG ANDROID_BUILD_TOOLS=37.0.0
# Default build-tools of Android Gradle Plugin 9.5, preinstalled to avoid a download on every build
ARG AGP_BUILD_TOOLS=36.0.0
# Not bundled with the Node images anymore
ARG YARN_VERSION=1.22.22

ENV ANDROID_HOME=/opt/android-sdk
ENV ANDROID_SDK_ROOT=${ANDROID_HOME}
ENV JAVA_HOME=/usr/lib/jvm/java-21-openjdk-amd64
ENV PATH=${PATH}:${ANDROID_HOME}/cmdline-tools/latest/bin:${ANDROID_HOME}/platform-tools:/opt/gradle/bin


RUN apt-get update && apt-get upgrade -y && apt-get install -y --no-install-recommends \
  bash \
  curl \
  unzip \
  wget \
  openjdk-21-jdk-headless \
  && apt-get clean \
  && rm -rf /var/lib/apt/lists/*

RUN npm install -g yarn@${YARN_VERSION} && npm cache clean --force


RUN wget -q https://services.gradle.org/distributions/gradle-${GRADLE_VERSION}-bin.zip -O /tmp/gradle.zip \
  && echo "$(curl -fsSL https://services.gradle.org/distributions/gradle-${GRADLE_VERSION}-bin.zip.sha256)  /tmp/gradle.zip" | sha256sum -c - \
  && unzip -q /tmp/gradle.zip -d /opt \
  && mv /opt/gradle-${GRADLE_VERSION} /opt/gradle \
  && rm /tmp/gradle.zip


RUN mkdir -p ${ANDROID_HOME}/cmdline-tools \
  && wget -q https://dl.google.com/android/repository/commandlinetools-linux-${CMDLINE_TOOLS_VERSION}_latest.zip -O /tmp/cmdline-tools.zip \
  && echo "${CMDLINE_TOOLS_SHA1}  /tmp/cmdline-tools.zip" | sha1sum -c - \
  && unzip -q /tmp/cmdline-tools.zip -d ${ANDROID_HOME}/cmdline-tools \
  && mv ${ANDROID_HOME}/cmdline-tools/cmdline-tools ${ANDROID_HOME}/cmdline-tools/latest \
  && rm /tmp/cmdline-tools.zip

RUN yes | sdkmanager --licenses > /dev/null


RUN sdkmanager "platform-tools" "platforms;android-${ANDROID_PLATFORM}" "build-tools;${ANDROID_BUILD_TOOLS}" "build-tools;${AGP_BUILD_TOOLS}"

RUN node -v && npm -v && yarn -v && java -version && gradle -v && sdkmanager --list_installed

WORKDIR /workspace

CMD ["bash"]
