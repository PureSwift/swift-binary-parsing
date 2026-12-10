//===----------------------------------------------------------------------===//
//
// This source file is part of the Swift Binary Parsing open source project
//
// Copyright (c) 2025 Apple Inc. and the Swift project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See https://swift.org/LICENSE.txt for license information
//
//===----------------------------------------------------------------------===//

#if $Embedded && os(Linux)
// Embedded Swift's `SystemRandomNumberGenerator` calls `arc4random_buf`,
// which not every Linux C library has. This one fills the buffer from
// `getentropy`, which glibc and musl both have. A buffer left as it was
// makes the generator return the same value each time, and
// `next(upperBound:)` then never returns for a bound that isn't a power
// of two.
@_extern(c, "getentropy")
func getentropy(_ buffer: UnsafeMutableRawPointer, _ length: Int) -> Int32

// swift-format-ignore: AlwaysUseLowerCamelCase
@_cdecl("arc4random_buf")
func arc4random_buf(_ buf: UnsafeMutableRawPointer, _ nbytes: Int) {
  var done = 0
  while done < nbytes {
    // getentropy gives at most 256 bytes a call.
    let chunk = min(nbytes - done, 256)
    guard unsafe getentropy(unsafe buf + done, chunk) == 0 else { fatalError("getentropy failed") }
    done += chunk
  }
}
#endif
