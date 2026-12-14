# 从源码构建

## 环境要求

- **JDK 21** —— Capacitor 7 要求 Java 21；用 JDK 17 会报 "invalid source release: 21"。
- **Android SDK** —— 需安装 `platform-tools`、`platforms;android-35`、`build-tools;35.0.0`。
- **Node.js + npm** —— 用于安装 Capacitor 依赖。
- Android Studio 可选；用命令行 Gradle 即可完成构建。

## 配置步骤

```bash
npm install
npx cap sync android
```

`cap sync` 会把 `src/` 复制到 `android/app/src/main/assets/public/`，并生成 Capacitor 配置文件。这些生成的文件按约定不提交到仓库。

新建 `android/local.properties`，写入本机 SDK 路径（该文件已被 gitignore 忽略）：

```
sdk.dir=/你的/Android/Sdk/路径
```

Windows 下用正斜杠或转义后的反斜杠，例如（路径按你本机实际情况填写）：

```
sdk.dir=D:/你的/Sdk/目录
```

## 构建

```bash
cd android
./gradlew assembleDebug      # macOS / Linux
gradlew.bat assembleDebug    # Windows
```

产物路径：`android/app/build/outputs/apk/debug/app-debug.apk`。

## 本仓库说明

- `gradle-wrapper.properties` 指向官方 Gradle 8.11.1 发行版。离线环境下可预先下载 zip，并把 `distributionUrl` 临时改为本地 `file:///` 地址。
- `gradle.properties` 中设置了 `android.overridePathCheck=true`，使工程在非 ASCII 路径（如中文目录）下也能构建。
- App 完全离线。`AndroidManifest.xml` 中的 `INTERNET` 权限是 Capacitor WebView 通过 `http://localhost` 加载本地资源所必需的，删除会导致白屏。
- 本仓库只提供 debug 签名 APK。上架应用商店需自行生成 release 签名并配置 `android/app/build.gradle` 的签名信息。

## 架构说明

整个 App 是单个 `src/index.html`，内联 CSS 与 JavaScript。状态保存在两个 `localStorage` 键中：

| 键 | 内容 |
| --- | --- |
| `jizhang_v1` | 账目记录、分类、备注到分类的学习映射 |
| `jizhang_draft_v1` | 未完成的录入草稿 |

`cap sync` 把该文件复制进 Android 工程作为 Web 资源，APK 只是一层轻量的原生外壳。
