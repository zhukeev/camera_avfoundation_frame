// Copyright 2013 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import Flutter

/// Handles streaming of preview frame maps to Dart via a Flutter event channel.
final class FramesStreamHandler: NSObject, FlutterStreamHandler {
  /// The queue on which `eventSink` property should be accessed.
  let captureSessionQueue: DispatchQueue

  /// The event sink to stream frame maps to Dart.
  ///
  /// The property should only be accessed on `captureSessionQueue`.
  /// The sink itself should be invoked on the main queue.
  var eventSink: FlutterEventSink?

  /// Initialize a frames stream handler.
  /// captureSessionQueue - the queue on which the event sink should be accessed.
  init(captureSessionQueue: DispatchQueue) {
    self.captureSessionQueue = captureSessionQueue
  }

  func onListen(
    withArguments arguments: Any?, eventSink events: @escaping FlutterEventSink
  ) -> FlutterError? {
    captureSessionQueue.async { [weak self] in
      self?.eventSink = events
    }
    return nil
  }

  func onCancel(withArguments arguments: Any?) -> FlutterError? {
    captureSessionQueue.async { [weak self] in
      self?.eventSink = nil
    }
    return nil
  }
}
