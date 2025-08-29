#lang racket
; comment
#| block
comment |#
#;(commented-out expression)
(require racket/list racket/string)
(provide square greet)

(define MAX-COUNT 10)
(define name "Ada")

(struct animal (name age) #:transparent #:mutable)

(define-syntax-rule (unless-zero value body ...)
  (unless (zero? value) body ...))

(define (square value)
  (* value value))

(define (greet [who "World"] #:punctuation [mark "!"])
  (string-append "Hello, " who mark))

(define (process items)
  (define evens (filter even? items))
  (define total (foldl + 0 (map square evens)))
  (let loop ([i 0])
    (when (< i 3)
      (printf "~a ~s\n" i #\a)
      (loop (add1 i))))
  (cond
    [(null? items) '()]
    [(> total 10) `(big ,total ,@evens)]
    [else (list total 3.14 1/3 #t #f 'symbol #:keyword #rx"^[a-z]+$")]))

(define pet (animal "Rex" 3))
(match pet
  [(animal n a) #:when (> a 2) (displayln n)]
  [_ (displayln "unknown")])

(with-handlers ([exn:fail? (lambda (e) (exn-message e))])
  (raise-user-error "bad"))

(for ([item (in-list '(1 2 3))] #:when (> item 1))
  (displayln (format "~a" item)))
