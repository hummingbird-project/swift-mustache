//
// This source file is part of the Hummingbird server framework project
// Copyright (c) the Hummingbird authors
//
// See LICENSE.txt for license information
// SPDX-License-Identifier: Apache-2.0
//

import Mustache
import Testing

@Suite("String extension tests")
struct StringTests {
    @Test(arguments: [
        ("abc123:", "abc123:"),
        ("Test<>", "Test&lt;&gt;"),
        ("T&st", "T&amp;st"),
        ("T\"this\"&st", "T&quot;this&quot;&amp;st"),
        ("'singlequote'", "&#39;singlequote&#39;"),
        ("😼🤢", "😼🤢"),
        ("\"\u{301}", "&quot;\u{301}"),
        ("<\u{600}>", "&lt;\u{600}&gt;"),
        ("\u{ffff}", "\u{ffff}"),
    ])
    func htmlEscape(source: String, escaped: String) {
        #expect(source.htmlEscape() == escaped)
    }
}
