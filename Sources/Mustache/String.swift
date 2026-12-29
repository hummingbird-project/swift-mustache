//
// This source file is part of the Hummingbird server framework project
// Copyright (c) the Hummingbird authors
//
// See LICENSE.txt for license information
// SPDX-License-Identifier: Apache-2.0
//

extension String {
    /// Lookup table for HTML escaped characters
    private static let htmlEscapedCharacters: [[UInt8]?] = [
        nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil,
        nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil,
        nil, nil, quot, nil, nil, nil, amp, singleQuote, nil, nil, nil, nil, nil, nil, nil, nil,
        nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, lt, nil, gt, nil,
        nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil,
        nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil,
        nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil,
        nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil,
        nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil,
        nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil,
        nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil,
        nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil,
        nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil,
        nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil,
        nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil,
        nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil,
    ]
    private static let quot = [UInt8(ascii: "&"), UInt8(ascii: "q"), UInt8(ascii: "u"), UInt8(ascii: "o"), UInt8(ascii: "t"), UInt8(ascii: ";")]
    private static let amp = [UInt8(ascii: "&"), UInt8(ascii: "a"), UInt8(ascii: "m"), UInt8(ascii: "p"), UInt8(ascii: ";")]
    private static let singleQuote = [UInt8(ascii: "&"), UInt8(ascii: "#"), UInt8(ascii: "3"), UInt8(ascii: "9"), UInt8(ascii: ";")]
    private static let lt = [UInt8(ascii: "&"), UInt8(ascii: "l"), UInt8(ascii: "t"), UInt8(ascii: ";")]
    private static let gt = [UInt8(ascii: "&"), UInt8(ascii: "g"), UInt8(ascii: "t"), UInt8(ascii: ";")]

    /// HTML escape string. Replace '<', '>', '\"', '\'' and '&' with HTML escaped versions
    package func htmlEscape() -> String {
        // Due to how UTF8 encodes we can do the escaped character check on the byte array
        var newCount = 0
        // Work out length of string with escaped characters
        for c in self.utf8 {
            if let replacement = Self.htmlEscapedCharacters[Int(c)] {
                newCount += replacement.count
            } else {
                newCount += 1
            }
        }
        // if length of string with escaped characters is the same as the original string then there
        // are no escaped characters and we can return the original string
        if newCount == count {
            return self
        }
        // Create new string with replaced characters
        if #available(macOS 11, iOS 14, tvOS 14, watchOS 7, *) {
            return .init(unsafeUninitializedCapacity: newCount) { buffer in
                var index = 0
                for c in self.utf8 {
                    if let replacement = Self.htmlEscapedCharacters[Int(c)] {
                        for c in replacement {
                            buffer[index] = c
                            index += 1
                        }
                    } else {
                        buffer[index] = c
                        index += 1
                    }
                }
                return index
            }
        } else {
            let buffer = [UInt8](unsafeUninitializedCapacity: newCount) { buffer, index in
                for c in self.utf8 {
                    if let replacement = Self.htmlEscapedCharacters[Int(c)] {
                        for c in replacement {
                            buffer[index] = c
                            index += 1
                        }
                    } else {
                        buffer[index] = c
                        index += 1
                    }
                }
            }
            return String(decoding: buffer, as: UTF8.self)
        }
    }
}
