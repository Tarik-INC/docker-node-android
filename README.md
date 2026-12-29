![Docker Pulls](https://img.shields.io/docker/pulls/tkdps/node-android?style=for-the-badge)
![Docker image size](https://img.shields.io/docker/image-size/tkdps/node-android?arch=amd64&style=for-the-badge&color=green)
![Docker last version tag](https://img.shields.io/docker/v/tkdps/node-android/2.0.0?arch=amd64&style=for-the-badge&color=red)
![Repo License](https://img.shields.io/github/license/Tarik-INC/docker-node-android?style=for-the-badge&color=gold)


# docker-node-android
Build first for a personal Gitalb CI/CD solution, this docker image is capable of executing node based applications together with the possibility of building native Android mobile apps (Ionic and React Native based projects for example).

## Tools versions 
- Java **21** (OpenJDK)
- Android **API 37.2** (Android 17), build-tools **37.0.0** and **36.0.0**, command-line tools **24.0**
- Node **26** LTS (**26.15.1** in `2.0.0`) amd64, npm **11.21.3**, Yarn **1.22.22**
- Gradle **9.9.4**
- Debian **13** (Trixie)

## Upgrading from 1.0.0
Version 2.0.0 has breaking changes:
- Node 20 → 26 and Java 17 → 21.
- Only the API 37.2 platform is preinstalled. Projects targeting another `compileSdk` download it during the build (licenses are already accepted), or should stay on `1.0.0`.
- `gradle` on the `PATH` moved from 4.4 (Debian package) to 9.9.4.
- `corepack` is no longer available, as Node 26 does not ship it.


## Pull or run the image 

```bash

docker pull tkdps/node-android:2.0.0

docker run --rm --name node-android -it tkdps/node-android:2.0.0 

```

## Base image
- In a dockerfile:
```Dockerfile
FROM tkdps/node-android:2.0.0
```
- In a Gitlab CI yaml file:
```yaml
image: tkdps/node-android:2.0.0
```

## Misc
Docker hub link: https://hub.docker.com/r/tkdps/node-android
