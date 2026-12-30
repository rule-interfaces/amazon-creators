import JSON
import Testing

@Suite struct `Amazon.Creators.Description Tests` {}

extension `Amazon.Creators.Description Tests` {
    static let sdk = "creatorsapi-python-sdk/creatorsapi_python_sdk"

    static func quoted(_ text: Swift.Substring) -> [Swift.String] {
        text.split(omittingEmptySubsequences: false, whereSeparator: { $0 == "\"" || $0 == "'" })
            .enumerated()
            .filter { $0.offset % 2 == 1 }
            .map { Swift.String($0.element) }
    }

    static func lines(_ name: Swift.String) throws -> [Swift.Substring] {
        try Fixture.text("\(sdk)/\(name)").split(separator: "\n")
    }

    static func members(_ json: JSON, _ name: Swift.String) -> [(key: Swift.String, value: JSON)] {
        (json[name].object ?? []).map { ($0.key, $0.value) }
    }

    static func description() throws -> JSON {
        try Fixture.json(try Fixture.text("openapi.json"))
    }

    static func modules() throws -> [Swift.String] {
        try lines("models/__init__.py").compactMap { line in
            guard line.hasPrefix("from creatorsapi_python_sdk.models.") else { return nil }
            return line.dropFirst("from creatorsapi_python_sdk.models.".count).split(separator: " ").first.map(Swift.String.init)
        }
    }

    @Test
    func `every operation of the SDK is in the description and no other`() throws {
        let called = try Self.lines("api/default_api.py")
            .filter { $0.contains("resource_path=") }
            .flatMap { Self.quoted($0[...]) }
        let described = Self.members(try Self.description(), "paths").map(\.key)

        #expect(Set(called).count == 8)
        #expect(Set(called) == Set(described))
    }

    @Test
    func `every model of the SDK is a schema with the same field names and values`() throws {
        let schemas = Dictionary(uniqueKeysWithValues: Self.members(try Self.description()["components"], "schemas").map { ($0.key, $0.value) })
        let modules = try Self.modules()
        var names: Set<Swift.String> = []

        for module in modules {
            let lines = try Self.lines("models/\(module).py")
            let declaration = try #require(lines.first { $0.hasPrefix("class ") })
            let name = Swift.String(try #require(declaration.dropFirst("class ".count).split(separator: "(").first))
            let schema = try #require(schemas[name], "the model \(name) is no schema")
            names.insert(name)

            if declaration.contains("Enum") {
                let values = lines.filter { $0.hasPrefix("    ") && $0.contains(" = '") }.flatMap { Self.quoted($0[...]) }
                let stated = try (schema["enum"].array ?? []).map(Fixture.string)
                #expect(values == stated, "\(name)")
            } else {
                let declared = try #require(lines.first { $0.contains("__properties: ClassVar") })
                let fields = Self.quoted(declared[...].drop { $0 != "=" })
                #expect(Set(fields) == Set(Self.members(schema, "properties").map(\.key)), "\(name)")
            }
        }

        #expect(modules.count == 92)
        #expect(names == Set(schemas.keys))
    }
}
