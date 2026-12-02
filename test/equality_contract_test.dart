import "package:flutter_architecture/domain/shared/model/domain_object.dart";
import "package:test/test.dart";

final class _UserId extends SingleKey<int> {
  const _UserId(super.key);
}

final class _OrderId extends SingleKey<int> {
  const _OrderId(super.key);
}

void main() {
  test("identifiers of different types with the same key are not equal", () {
    expect(const _UserId(1) == const _OrderId(1), isFalse);
  });

  test("identifier keeps its readable toString", () {
    expect(const _UserId(1).toString(), "_UserId(1)");
  });
}
