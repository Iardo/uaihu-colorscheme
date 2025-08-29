;; comment
(local fennel (require :fennel))
(local {: view} (require :fennel))

(global MAX-COUNT 10)
(var counter 0)
(local name "Ada")

(fn square [value]
  "Docstring: squares a number."
  (* value value))

(fn greet [who ?punctuation]
  (.. "Hello, " who (or ?punctuation "!")))

(lambda process [items ...]
  (let [evens (icollect [_ n (ipairs items)] (when (= 0 (% n 2)) (square n)))
        total (accumulate [sum 0 _ v (ipairs evens)] (+ sum v))
        lookup {:key "value" :other 2.5 :nested {:a true}}
        letter "a"
        ratio 3.14e-2
        hex 0xFF]
    (when (> total 10)
      (print (string.format "Big: %d %s" total :keyword)))
    (if (= (length items) 0) nil
        (> total 100) :large
        (do (set counter (+ counter 1))
            [total letter ratio hex lookup.key]))))

(macro unless-zero [value ...]
  `(when (not= ,value 0) ,...))

(each [key value (pairs {:a 1 :b 2})]
  (if (and (> value 1) (not= key :c))
      (print key value)
      (or (= value 0) (not value))
      nil))

(for [i 1 MAX-COUNT 2]
  (set counter (+ counter i)))

(while (> counter 0)
  (set counter (- counter 50)))

(case (process [1 2 3 4])
  [total & rest] (print total)
  _ (print "unknown"))

(match (pcall error "bad")
  (false message) (print message)
  true (print "ok"))

(let [{: name : age} {:name "Ada" :age 36}
      (ok? result) (pcall greet name)]
  (print ok? result age #[1 2 3] ?missing))

{: square : greet :version "1.0.0"}
