import Byte
import File_System
import JSON
import Testing

enum Fixture {
    static let folder = #filePath.split(omittingEmptySubsequences: false, whereSeparator: { $0 == "/" || $0 == "\\" }).dropLast(2).joined(separator: "/") + "/Fixtures"

    static func text(_ name: Swift.String) throws -> Swift.String {
        let bytes = try #require(try File(File.Path("\(folder)/\(name)")).read.existing())
        return Swift::String(decoding: bytes.map(\.underlying), as: UTF8.self)
    }

    static func json(_ text: Swift.String) throws -> JSON {
        let bytes = text.utf8.map(Byte.init(bitPattern:))
        return try JSON.coder.parse(bytes.span)
    }

    static func string(_ json: JSON) throws -> Swift.String {
        try Swift.String.coder.parse(json: json)
    }

    static func members(_ json: JSON) -> [Swift.String: JSON] {
        Dictionary(uniqueKeysWithValues: (json.object ?? []).filter { !$0.value.isNull }.map { ($0.key, $0.value) })
    }

    static func same(_ one: JSON, _ other: JSON) -> Swift.Bool {
        if one.object != nil, other.object != nil {
            let (one, other) = (members(one), members(other))
            return one.count == other.count && one.allSatisfy { key, value in other[key].map { same(value, $0) } ?? false }
        }
        if let one = one.array, let other = other.array {
            return one.count == other.count && zip(one, other).allSatisfy(same)
        }
        return one == other
    }
}
