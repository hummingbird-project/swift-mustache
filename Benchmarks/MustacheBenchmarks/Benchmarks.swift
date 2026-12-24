//
// This source file is part of the Hummingbird server framework project
// Copyright (c) the Hummingbird authors
//
// See LICENSE.txt for license information
// SPDX-License-Identifier: Apache-2.0
//

import Benchmark
import Foundation
import Mustache

let benchmarks: @Sendable () -> Void = {
    Benchmark.defaultConfiguration = .init(
        metrics: ProcessInfo.processInfo.environment["CI"] != nil
            ? [
                .instructions,
                .mallocCountTotal,
            ]
            : [
                .cpuTotal,
                .instructions,
                .mallocCountTotal,
            ],
        warmupIterations: 10
    )

    Benchmark("htmlEscape", configuration: .init(scalingFactor: .kilo)) { benchmark in
        benchmark.startMeasurement()
        for _ in benchmark.scaledIterations {
            blackHole("<\"this\">This is some text</\"this\">".htmlEscape())
        }
    }

    Benchmark("htmlNoEscape", configuration: .init(scalingFactor: .kilo)) { benchmark in
        benchmark.startMeasurement()
        for _ in benchmark.scaledIterations {
            blackHole(
                "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua"
                    .htmlEscape()
            )
        }
    }

    Benchmark("Parser", configuration: .init(scalingFactor: .kilo)) { benchmark in
        let input = """
            {{>partial}}
            {{test}}{{#this}}out{{/this}}
            {{{unescaped}}}
            """
        benchmark.startMeasurement()
        for _ in benchmark.scaledIterations {
            try blackHole(MustacheTemplate.parse(input))
        }
    }

    Benchmark("Render", configuration: .init(scalingFactor: .kilo)) { benchmark in
        let input = """
            {{test}}{{#this}}out{{/this}}
            {{{unescaped}}}
            """
        let template = try MustacheTemplate.parse(input)
        let context: [String: Any] = [
            "test": ["this": "works"],
            "unescaped": "Text without escaping",
        ]
        benchmark.startMeasurement()
        for _ in benchmark.scaledIterations {
            blackHole(template.render(context))
        }
    }
}
