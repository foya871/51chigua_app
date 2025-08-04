#!/bin/bash
###
 # @Author: wangdazhuang
 # @Date: 2024-11-04 16:10:59
 # @LastEditTime: 2025-06-12 15:58:28
 # @LastEditors: wdz
 # @Description: 
 # @FilePath: /51chigua_app/scripts/auto_assets.sh

### 
#==========该脚本只会遍历assets/images/和assets/common===============
#1: 将终端cd 到当前(scripts)路径，然后执行 3 步骤
#2: chmod +x auto_assets.sh  如果 3 步骤报错，先执行这个
#3: ./auto_assets.sh underscore

set -e

# 定义相对路径
PUBSPEC_FILE="../pubspec.yaml"

ASSETS_DIR="../assets/images"  
COMMON_DIR="../assets/common"   # 从 scripts 目录到 assets/common 目录的相对路径
PLAYER_DIR="../assets/player" 
ICON_DIR="../assets/icon"
ANN_DIR="../assets/ann"
HOME_DIR="../assets/home"   
SHI_PIN_DIR="../assets/shi_pin"
AI_DIR="../assets/ai"
COMMUNITY_DIR="../assets/community"
# shellcheck disable=SC2034
LIVE_DIR="../assets/live"

# 从 scripts 目录到 config 目录的相对路径
CONFIG_DIR="../lib/generate"
BUILD_CONFIG_FILE="../lib/app_build_config.dart"

 # 这里可以修改为 "camelcase" 以选择不同的命名风格 underscore：是下滑线方式  camelcase：小驼峰方式
USE_UNDERSCORE="underscore"
CONFIG_FILE="$CONFIG_DIR/app_image_path.dart"

# Flutter clean 和 flutter pub get
# flutter clean

# 创建配置目录
mkdir -p "$CONFIG_DIR"

# 创建配置文件
echo "// 自动生成的资源配置文件" > "$CONFIG_FILE"
echo "// ignore_for_file: constant_identifier_names" >> "$CONFIG_FILE"

echo "abstract class AppImagePath {" >> "$CONFIG_FILE"

# 处理资产图像的函数
function process_images {
  local dir="$1"
  local base_path="$2"  # 传入基础路径，用于生成常量

  echo ">>>>>>>>>>>>>>>>>开始处理目录: $dir>>>>>>>>>>>>>>>>>>>"

  # 遍历指定目录下的所有文件
  find "$dir" -type f \( -name "*.png" -o -name "*.jpg" -o -name "*.jpeg" -o -name "*.ico" -o -name "*.webp" -o -name "*.heif" -o -name "*.svg" -o -name "*.gif" \) -print0| sort -z | while IFS= read -r -d '' file; do
    # 计算相对路径
    relative_path="${file#${dir}/}"
    file_name_without_ext="${relative_path%.*}"

    # 生成常量名称
    if [[ $USE_UNDERSCORE == "underscore" ]]; then
      constant_name="${file_name_without_ext//\//_}"
    else
      constant_name="${file_name_without_ext//\//_}"
      constant_name="$(echo ${constant_name} | sed -r 's/(^|_)([a-z])/\U\2/g' | sed 's/^_//')"
    fi

    # 写入常量定义到配置文件
    echo "  static const String $constant_name = '$base_path/$relative_path';" >> "$CONFIG_FILE"
  done
}

# 处理 images 和 common 目录
process_images "$ASSETS_DIR" "assets/images"
process_images "$COMMON_DIR" "assets/common"
process_images "$ICON_DIR" "assets/icon"
process_images "$PLAYER_DIR" "assets/player"
process_images "$ANN_DIR" "assets/ann"
process_images "$HOME_DIR" "assets/home"
process_images "$SHI_PIN_DIR" "assets/shi_pin"
process_images "$AI_DIR" "assets/ai"
process_images "$COMMUNITY_DIR" "assets/community"
process_images "$LIVE_DIR" "assets/live"


echo "<<<<<<<<<<<<<<<<<<<文件生成结束<<<<<<<<<<<<<<<<<<<"
echo "}" >> "$CONFIG_FILE"

# 读取 pubspec.yaml 中的 name 和 version 字段
APP_NAME=$(grep '^name:' "$PUBSPEC_FILE" | awk '{print $2}')
FULL_VERSION=$(grep '^version:' "$PUBSPEC_FILE" | awk '{print $2}')
APP_VERSION=$(echo "$FULL_VERSION" | cut -d '+' -f 1)
APP_BUILD_NUMBER=$(echo "$FULL_VERSION" | cut -d '+' -f 2)

echo ">>>>>>>>>>>>>>>>>开始处理目录: $BUILD_CONFIG_FILE>>>>>>>>>>>>>>>>>>>"
# 创建 app_build_config.dart 文件
echo "// 自动生成的构建配置文件" > "$BUILD_CONFIG_FILE"
# shellcheck disable=SC2129
echo "// ignore_for_file: constant_identifier_names" >> "$BUILD_CONFIG_FILE"
echo "abstract class AppBuildConfig {" >> "$BUILD_CONFIG_FILE"
echo "  static const String appName = '$APP_NAME';" >> "$BUILD_CONFIG_FILE"
echo "  static const String appVersion = '$APP_VERSION';" >> "$BUILD_CONFIG_FILE"
echo "  static const String appBuildNumber = '$APP_BUILD_NUMBER';" >> "$BUILD_CONFIG_FILE"
echo "}" >> "$BUILD_CONFIG_FILE"

echo "<<<<<<<<<<<<<<<<<<<文件$BUILD_CONFIG_FILE 生成结束<<<<<<<<<<<<<<<<<<<"



# 最后再次执行 flutter pub get
flutter pub get

echo "配置文件生成完成: $CONFIG_FILE"
