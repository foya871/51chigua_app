/*
 * @Author: wangdazhuang
 * @Date: 2024-08-08 20:57:43
 * @LastEditTime: 2024-11-28 19:38:13
 * @LastEditors: ziqi jhzq12345678
 * @Description: 
 * @FilePath: /51chigua_app/lib/common/components/image_view.dart
 */

import 'package:cached_network_image/cached_network_image.dart';
// ignore: depend_on_referenced_packages
import 'package:cached_network_image_platform_interface/cached_network_image_platform_interface.dart';
import 'package:chigua_app/common/assets/assets.dart';
import 'package:chigua_app/common/components/custom_image_cache_manager.dart';
import 'package:chigua_app/app/model/axis_cover.dart';
import 'package:chigua_app/app/services/storage_service.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

// ignore: depend_on_referenced_packages
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:get/get.dart';

const _key = 'customCacheKey';

final _defaultCustomCacheManager = DefaultCustomCacheManager(Config(
  _key,
  stalePeriod: const Duration(days: 30),
  maxNrOfCacheObjects: 100,
  repo: GetPlatform.isWeb
      ? NonStoringObjectProvider()
      : JsonCacheInfoRepository(databaseName: _key),
  fileSystem: GetPlatform.isWeb ? MemoryCacheSystem() : IOFileSystem(_key),
  fileService: HttpFileService(),
));

final storageService = Get.find<StorageService>();
var domain = storageService.imgDomain ?? '';
String _imageSrc(String src, [int? clipW]) {
  bool hasHeader = src.startsWith("http");
  if (hasHeader) return src;

  if (domain.endsWith("/") == false) {
    domain = '$domain/';
  }
  final isGif = src.endsWith(".gif") || src.endsWith(".webp");

  //默认480
  final clip = isGif
      ? ''
      : clipW == null
          ? '_480'
          : '';
  return '$domain$src$clip';
}

class ImageView extends StatefulWidget {
  final String src;
  final double? height;
  final double? width;
  final BoxFit? fit;
  final BorderRadius? borderRadius;
  final String? defaultPlace;
  final double? minHeight;
  final bool? vertical;

  ///裁剪参数 一般是 320  ｜ 480
  final int? clipWidth;

  const ImageView(
    this.src, {
    super.key,
    this.height,
    this.width,
    this.minHeight,
    this.fit = BoxFit.cover,
    this.borderRadius,
    this.clipWidth,
    this.defaultPlace,
    bool? vertical, // //和axis 不同时传入
    CoverImgAxis? axis, // 和vertical 不同时传入
  }) : vertical =
            axis != null ? axis == CoverImgAxis.vertical : (vertical ?? false);

  @override
  createState() => _ImageViewState();
}

class _ImageViewState extends State<ImageView> {
  ///默认图
  Widget placeDefaultImage() {
    return ClipRRect(
      borderRadius: widget.borderRadius ?? BorderRadius.zero,
      child: Image.asset(
        widget.defaultPlace ??
            (widget.vertical == true ? Assets.placeholerV : Assets.placeholer),
        width: widget.width,
        height: widget.height,
        fit: widget.fit ?? BoxFit.fill,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.src.isEmpty) {
      return placeDefaultImage();
    }
    //本地图片
    if (widget.src.startsWith("assets")) {
      return ClipRRect(
        borderRadius: widget.borderRadius ?? BorderRadius.zero,
        child: Image.asset(
          widget.src,
          width: widget.width,
          height: widget.height,
          fit: widget.fit,
        ),
      );
    }

    final src = _imageSrc(widget.src, widget.clipWidth);
    final image = CachedNetworkImage(
      fit: widget.fit,
      width: widget.width,
      height: widget.height,
      imageUrl: src,
      cacheKey: src,
      imageRenderMethodForWeb: kIsWeb
          ? ImageRenderMethodForWeb.HttpGet
          : ImageRenderMethodForWeb.HtmlImage,
      cacheManager: _defaultCustomCacheManager,
      placeholder: (context, url) {
        return placeDefaultImage();
      },
      errorWidget: (context, url, error) {
        return placeDefaultImage();
      },
    );
    if (widget.borderRadius != null) {
      return ClipRRect(
        borderRadius: widget.borderRadius ?? BorderRadius.zero,
        child: image,
      );
    }
    return Container(
      constraints: BoxConstraints(minHeight: widget.minHeight ?? 0),
      child: image,
    );
  }
}

class ImageViewProvider extends CachedNetworkImageProvider {
  ImageViewProvider(
    String src, {
    super.maxHeight,
    super.maxWidth,
    super.scale,
  }) : super(
          _imageSrc(src),
          cacheKey: _imageSrc(src),
          cacheManager: _defaultCustomCacheManager,
          imageRenderMethodForWeb: kIsWeb
              ? ImageRenderMethodForWeb.HttpGet
              : ImageRenderMethodForWeb.HtmlImage,
        );
}
