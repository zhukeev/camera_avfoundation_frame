// Copyright 2013 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:camera_platform_interface_frame/camera_platform_interface_frame.dart';

import 'messages.g.dart';

import 'dart:typed_data';

/// Converts method channel call [data] for `receivedImageStreamData` to a
/// [CameraImageData].
CameraImageData cameraImageFromPlatformData(PlatformCameraImageData data) {
  return CameraImageData(
    format: _cameraImageFormatFromPlatformImageFormat(data.formatCode),
    width: data.width,
    height: data.height,
    lensAperture: data.lensAperture,
    sensorExposureTime: data.sensorExposureTimeNanoseconds,
    sensorSensitivity: data.sensorSensitivity,
    planes: List<CameraImagePlane>.unmodifiable(
      data.planes.map<CameraImagePlane>(
        (PlatformCameraImagePlane planeData) =>
            _cameraImagePlaneFromPlatformData(planeData),
      ),
    ),
  );
}

CameraImageFormat _cameraImageFormatFromPlatformImageFormat(int data) {
  return CameraImageFormat(_imageFormatGroupFromPlatformImageFormat(data),
      raw: data);
}

ImageFormatGroup _imageFormatGroupFromPlatformImageFormat(int data) {
  switch (data) {
    case 875704438: // kCVPixelFormatType_420YpCbCr8BiPlanarVideoRange
      return ImageFormatGroup.yuv420;

    case 1111970369: // kCVPixelFormatType_32BGRA
      return ImageFormatGroup.bgra8888;
  }

  return ImageFormatGroup.unknown;
}

CameraImagePlane _cameraImagePlaneFromPlatformData(
    PlatformCameraImagePlane data) {
  return CameraImagePlane(
    bytes: data.bytes,
    bytesPerRow: data.bytesPerRow,
    width: data.width,
    height: data.height,
  );
}

/// Converts method channel call [data] for the frame APIs to a
/// [CameraImageData].
CameraImageData cameraImageFromPlatformMap(Map<dynamic, dynamic> data) {
  return CameraImageData(
      format: _cameraImageFormatFromPlatformData(data['format']),
      height: data['height'] as int,
      width: data['width'] as int,
      lensAperture: data['lensAperture'] as double?,
      sensorExposureTime: data['sensorExposureTime'] as int?,
      sensorSensitivity: data['sensorSensitivity'] as double?,
      planes: List<CameraImagePlane>.unmodifiable(
          (data['planes'] as List<dynamic>).map<CameraImagePlane>(
              (dynamic planeData) => _cameraImagePlaneFromPlatformMap(
                  planeData as Map<dynamic, dynamic>))));
}

/// Serializes [data] to the platform map form used by the frame APIs.
Map<String, Object?> cameraImageToPlatformData(CameraImageData data) {
  return <String, Object?>{
    'format': data.format.raw,
    'height': data.height,
    'width': data.width,
    'lensAperture': data.lensAperture,
    'sensorExposureTime': data.sensorExposureTime,
    'sensorSensitivity': data.sensorSensitivity,
    'planes': data.planes.map((CameraImagePlane plane) {
      return <String, Object?>{
        'bytes': plane.bytes,
        'bytesPerPixel': plane.bytesPerPixel,
        'bytesPerRow': plane.bytesPerRow,
        'height': plane.height,
        'width': plane.width,
      };
    }).toList(),
  };
}

CameraImageFormat _cameraImageFormatFromPlatformData(dynamic data) {
  return CameraImageFormat(_imageFormatGroupFromPlatformData(data), raw: data);
}

ImageFormatGroup _imageFormatGroupFromPlatformData(dynamic data) {
  switch (data) {
    case 875704438: // kCVPixelFormatType_420YpCbCr8BiPlanarVideoRange
      return ImageFormatGroup.yuv420;

    case 1111970369: // kCVPixelFormatType_32BGRA
      return ImageFormatGroup.bgra8888;
  }

  return ImageFormatGroup.unknown;
}

CameraImagePlane _cameraImagePlaneFromPlatformMap(Map<dynamic, dynamic> data) {
  return CameraImagePlane(
      bytes: data['bytes'] as Uint8List,
      bytesPerPixel: data['bytesPerPixel'] as int?,
      bytesPerRow: data['bytesPerRow'] as int,
      height: data['height'] as int?,
      width: data['width'] as int?);
}
