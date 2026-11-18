# 构建步骤
1. 基础镜像
docker build -f Dockerfile.base -t readest-android-base:latest .

2. 运行镜像
docker build -f Dockerfile.build -t readest-android-builder:latest .

3. 手动运行镜像，启动打包容器
docker run --rm -v "E:\workSpace\pc\readest:/workspace" -v "E:\workSpace\pc\readest\deploy\output:/output" -e BUILD_TYPE=$BUILD_TYPE     -e ANDROID_ARGS="-t $ARCH" -e CI=true -it readest-android-builder:latest bash

---
# 容器内打包
cd /workspace/apps/readest-app

<!-- 打包 -->
pnpm tauri android build -t aarch64

<!-- 签名 -->
/workspace/deploy/sign-release.sh