#pragma once

#include <cstddef>
#include <cstdint>
#include <map>
#include <string>
#include <variant>
#include <vector>

namespace openplayx {

// The part of Flutter's StandardMessageCodec that the runner's channels use:
// null, bool, integers, doubles, strings and maps with string keys.
struct Value {
  using Map = std::map<std::string, Value>;
  std::variant<std::monostate, bool, int64_t, double, std::string, Map> data;

  Value() = default;
  template <typename T>
  Value(T value) : data(std::move(value)) {}

  // The entry of a map, or null.
  const Value& operator[](const std::string& key) const;
  // A string or an integer as a number; Dart sends both.
  int64_t Integer() const;
  bool Bool() const;
};

struct MethodCall {
  std::string method;
  Value arguments;
};

// Throws std::runtime_error for a message this codec cannot read.
MethodCall DecodeMethodCall(const uint8_t* data, size_t size);
std::vector<uint8_t> EncodeMethodCall(const std::string& method,
                                      const Value& arguments);
std::vector<uint8_t> EncodeSuccess(const Value& result);
std::vector<uint8_t> EncodeError(const std::string& code,
                                 const std::string& message);

}  // namespace openplayx
