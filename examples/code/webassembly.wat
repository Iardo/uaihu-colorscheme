;; comment
(; block
comment ;)
(module
  (import "env" "log" (func $log (param i32)))
  (memory $memory 1)
  (export "memory" (memory $memory))
  (data (i32.const 0) "Hello, \"World\"\n")
  (global $counter (mut i32) (i32.const 0))
  (global $ratio f64 (f64.const 3.14e-2))
  (table 2 funcref)
  (elem (i32.const 0) $square $factorial)

  (func $square (export "square") (param $value i32) (result i32)
    local.get $value
    local.get $value
    i32.mul)

  (func $factorial (export "factorial") (param $n i64) (result i64)
    (if (result i64) (i64.le_s (local.get $n) (i64.const 1))
      (then (i64.const 1))
      (else
        (i64.mul
          (local.get $n)
          (call $factorial (i64.sub (local.get $n) (i64.const 1)))))))

  (func $loop_example (param $limit i32) (result i32)
    (local $index i32)
    (local $total i32)
    (block $exit
      (loop $continue
        (br_if $exit (i32.ge_u (local.get $index) (local.get $limit)))
        (local.set $total
          (i32.add (local.get $total) (call $square (local.get $index))))
        (local.set $index (i32.add (local.get $index) (i32.const 0x01)))
        (call $log (local.get $total))
        (br $continue)))
    (global.set $counter (local.get $total))
    (local.get $total))

  (func $start (call_indirect (param i32) (result i32) (i32.const 3) (i32.const 0)) drop)
  (start $start)
)
