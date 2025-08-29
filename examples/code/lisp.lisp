; comment
#| block
comment |#
(defpackage :example
  (:use :cl)
  (:export #:greet #:square))

(in-package :example)

(defconstant +max-count+ 10)
(defvar *counter* 0)
(defparameter *name* "Ada")

(defstruct person
  (name "" :type string)
  (age 0 :type integer))

(defclass animal ()
  ((name :initarg :name :accessor animal-name)
   (age :initform 0 :reader animal-age)))

(defgeneric speak (object)
  (:documentation "Docstring for speak."))

(defmethod speak ((object animal))
  (format nil "~a says hello~%" (animal-name object)))

(defmacro unless-zero (value &body body)
  `(unless (zerop ,value) ,@body))

(defun square (value)
  "Squares a number."
  (* value value))

(defun process (items)
  (let* ((evens (remove-if-not #'evenp items))
         (total (reduce #'+ (mapcar #'square evens)))
         (letter #\a)
         (ratio 3.14d0)
         (fraction 1/3))
    (when (> total 10)
      (format t "Big: ~a ~s ~a~%" total :keyword letter))
    (cond ((null items) nil)
          ((= (length items) 1) '(single))
          (t (loop for item in items
                   when (> item 2) collect item
                   finally (return (list ratio fraction)))))))

(handler-case (error "bad")
  (error (condition) (format t "~a" condition)))
