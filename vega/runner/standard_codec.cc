#include "standard_codec.h"

#include <cstdlib>
#include <cstring>
#include <stdexcept>

namespace openplayx {

namespace {

enum Type : uint8_t {
  kNull = 0,
  kTrue = 1,
  kFalse = 2,
  kInt32 = 3,
  kInt64 = 4,
  kDouble = 6,
  kString = 7,
  kMap = 13,
};

class Reader {
 public:
  Reader(const uint8_t* data, size_t size) : data_(data), size_(size) {}

  Value Read() {
    switch (Take<uint8_t>()) {
      case kNull:
        return {};
      case kTrue:
        return Value(true);
      case kFalse:
        return Value(false);
      case kInt32:
        return Value(static_cast<int64_t>(Take<int32_t>()));
      case kInt64:
        return Value(Take<int64_t>());
      case kDouble:
        position_ = (position_ + 7) / 8 * 8;
        return Value(Take<double>());
      case kString: {
        size_t const length = Size();
        Require(length);
        std::string text(reinterpret_cast<const char*>(data_ + position_),
                         length);
        position_ += length;
        return Value(std::move(text));
      }
      case kMap: {
        Value::Map map;
        for (size_t count = Size(); count > 0; --count) {
          Value const key = Read();
          auto const* name = std::get_if<std::string>(&key.data);
          if (!name) throw std::runtime_error("map key is not a string");
          map[*name] = Read();
        }
        return Value(std::move(map));
      }
      default:
        throw std::runtime_error("unsupported value type");
    }
  }

 private:
  void Require(size_t length) const {
    if (length > size_ - position_) throw std::runtime_error("truncated");
  }

  template <typename T>
  T Take() {
    if (position_ > size_) throw std::runtime_error("truncated");
    Require(sizeof(T));
    T value;
    std::memcpy(&value, data_ + position_, sizeof(T));
    position_ += sizeof(T);
    return value;
  }

  size_t Size() {
    uint8_t const first = Take<uint8_t>();
    if (first < 254) return first;
    return first == 254 ? Take<uint16_t>() : Take<uint32_t>();
  }

  const uint8_t* data_;
  size_t size_;
  size_t position_ = 0;
};

class Writer {
 public:
  template <typename T>
  void Put(T value) {
    auto const* bytes = reinterpret_cast<const uint8_t*>(&value);
    out.insert(out.end(), bytes, bytes + sizeof(T));
  }

  void Put(const std::string& text) {
    Put(uint8_t{kString});
    Size(text.size());
    out.insert(out.end(), text.begin(), text.end());
  }

  void Size(size_t size) {
    if (size < 254) {
      Put(static_cast<uint8_t>(size));
    } else if (size <= 0xffff) {
      Put(uint8_t{254});
      Put(static_cast<uint16_t>(size));
    } else {
      Put(uint8_t{255});
      Put(static_cast<uint32_t>(size));
    }
  }

  void Write(const Value& value) {
    if (auto const* flag = std::get_if<bool>(&value.data)) {
      Put(uint8_t{*flag ? kTrue : kFalse});
    } else if (auto const* integer = std::get_if<int64_t>(&value.data)) {
      Put(uint8_t{kInt64});
      Put(*integer);
    } else if (auto const* number = std::get_if<double>(&value.data)) {
      Put(uint8_t{kDouble});
      while (out.size() % 8 != 0) Put(uint8_t{0});
      Put(*number);
    } else if (auto const* text = std::get_if<std::string>(&value.data)) {
      Put(*text);
    } else if (auto const* map = std::get_if<Value::Map>(&value.data)) {
      Put(uint8_t{kMap});
      Size(map->size());
      for (auto const& [key, entry] : *map) {
        Put(key);
        Write(entry);
      }
    } else {
      Put(uint8_t{kNull});
    }
  }

  std::vector<uint8_t> out;
};

}  // namespace

const Value& Value::operator[](const std::string& key) const {
  static const Value null;
  auto const* map = std::get_if<Map>(&data);
  if (!map) return null;
  auto const entry = map->find(key);
  return entry == map->end() ? null : entry->second;
}

int64_t Value::Integer() const {
  if (auto const* integer = std::get_if<int64_t>(&data)) return *integer;
  if (auto const* text = std::get_if<std::string>(&data)) {
    return std::strtoll(text->c_str(), nullptr, 10);
  }
  return 0;
}

bool Value::Bool() const {
  auto const* flag = std::get_if<bool>(&data);
  return flag && *flag;
}

MethodCall DecodeMethodCall(const uint8_t* data, size_t size) {
  Reader reader(data, size);
  Value const method = reader.Read();
  auto const* name = std::get_if<std::string>(&method.data);
  if (!name) throw std::runtime_error("no method name");
  return {*name, reader.Read()};
}

std::vector<uint8_t> EncodeMethodCall(const std::string& method,
                                      const Value& arguments) {
  Writer writer;
  writer.Put(method);
  writer.Write(arguments);
  return std::move(writer.out);
}

std::vector<uint8_t> EncodeSuccess(const Value& result) {
  Writer writer;
  writer.Put(uint8_t{0});
  writer.Write(result);
  return std::move(writer.out);
}

std::vector<uint8_t> EncodeError(const std::string& code,
                                 const std::string& message) {
  Writer writer;
  writer.Put(uint8_t{1});
  writer.Put(code);
  writer.Put(message);
  writer.Put(uint8_t{kNull});
  return std::move(writer.out);
}

}  // namespace openplayx
