; comment
#| block
comment |#
#;(commented-out expression)
(define-library (example math)
  (export square factorial)
  (import (scheme base) (scheme write)))

(define max-count 10)
(define name "Ada")

(define (square value)
  (* value value))

(define (factorial n)
  (if (<= n 1)
      1
      (* n (factorial (- n 1)))))

(define-syntax swap!
  (syntax-rules ()
    ((_ a b)
     (let ((tmp a))
       (set! a b)
       (set! b tmp)))))

(define-record-type person
  (make-person name age)
  person?
  (name person-name)
  (age person-age set-person-age!))

(define (process items)
  (let* ((evens (filter even? items))
         (total (fold-left + 0 (map square evens)))
         (letter #\a)
         (ratio 3.14e-2)
         (fraction 1/3))
    (cond ((null? items) '())
          ((> total 10) `(big ,total ,@evens))
          (else (list total letter ratio fraction #t #f 'symbol "text\n")))))

(define (loop-example)
  (do ((i 0 (+ i 1)))
      ((= i max-count))
    (display i)
    (newline)))

(let loop ((i 0))
  (when (< i 3)
    (display i)
    (loop (+ i 1))))

(call-with-current-continuation
  (lambda (k)
    (with-exception-handler
      (lambda (e) (k (display "error")))
      (lambda () (raise 'bad)))))

(case (square 3)
  ((9) (display "nine"))
  (else (display "other")))
