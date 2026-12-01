// Math library implementation

///|
pub fn add(a : Int32, b : Int32) -> Int32 {
  a + b
}

///|
pub fn multiply(a : Int32, b : Int32) -> Int32 {
  a * b
}

///|
pub fn factorial(n : UInt32) -> UInt64 {
  fn fact(n : UInt64) -> UInt64 {
    if n <= 1UL {
      1UL
    } else {
      n * fact(n - 1UL)
    }
  }
  fact(n.to_uint64())
}
