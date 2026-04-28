// 상품 저장소 (key: 상품 id, value: 상품 정보 Map)
Map<String, Map<String, dynamic>> products = {};

// Create
// TODO: 상품을 추가하는 함수
void createProduct(String id, Map<String, dynamic> product) {
  products = {...products, id: product};
}

// READ
// TODO 상품 한개 조회 (없으면 null 반환)
Map<String, dynamic>? readProduct(String id) {
  return products[id];
}

// TODO 상품 전체 조회
List<Map<String, dynamic>>? readAll() {
  return products.values.toList();
}

// UPDATE(전개 연산자 사용)
// TODO: 기존 상품을 유지한 채, 변경된, 필드만 덮어쓴 새 Map 으로 교체
// 반드시 ... 전개 연산자를 사용할 것!
void updateProduct(String id, Map<String, dynamic> patch) {
  final old = products[id];
  if (old == null) return;

  products = {
    ...products,
    id: {...old, ...patch},
  };
}

// DELETE
// TODO: 상품 삭제
void deleteProduct(String id) {
  products = {...products}..remove(id);
}

void main() {
  createProduct('p1', {'name': '노트북', 'price': 1000000, 'stock': 10});
  createProduct('p2', {'name': '키보드', 'price': 122000, 'stock': 50});
  createProduct('p3', {'name': '마우스', 'price': 40000, 'stock': 100});

  // print(products['p1']);
  // print(products['p2']);
  // print(products['p3']);

  print(readProduct('p1'));
  print(readProduct('p4'));
  print(readAll());

  updateProduct('p1', {'name': '노트북2', 'price': 1000000, 'stock': 10});
  print(readAll());
}
