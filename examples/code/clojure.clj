; comment
(ns example.core
  (:require [clojure.string :as str]
            [clojure.set :refer [union]])
  (:import (java.util Date)))

(def MAX-COUNT 10)
(def ^:private greeting "Hello, \"world\"")

(defprotocol Greeter
  (greet [this name]))

(defrecord Person [name age]
  Greeter
  (greet [this other] (str "Hi " other ", I am " (:name this))))

(defmacro unless [test & body]
  `(if (not ~test) (do ~@body)))

(defn square
  "Docstring: squares a number."
  [value]
  (* value value))

(defn process [items]
  (let [evens (filter even? items)
        total (reduce + 0 evens)
        pattern #"^[a-z]+$"]
    (when (> total 10)
      (println (str/upper-case "big") :keyword ::local-keyword \a 3.14 22/7))
    (cond
      (nil? items) nil
      (empty? items) []
      :else (map #(* % 2) evens))))

(let [{:keys [name age]} {:name "Ada" :age 36}
      numbers [1 2 3]
      lookup {:a 1 "b" 2}]
  (loop [i 0]
    (if (< i 3) (recur (inc i)) i)))
