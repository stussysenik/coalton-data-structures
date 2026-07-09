;;;; Phase 0 Coalton test smoke. Proves fiasco + coalton/testing run green.
;;;; Delete alongside toolchain.lisp once U01's Coalton twin exists.

(defpackage #:coalton-ds/test
  (:use #:coalton #:coalton-prelude #:coalton-testing)
  (:local-nicknames (#:phase0 #:coalton-ds/phase0))
  (:export #:run-tests))
(in-package #:coalton-ds/test)

(named-readtables:in-readtable coalton:coalton)

(fiasco:define-test-package #:coalton-ds/fiasco-test-package)

(coalton-fiasco-init #:coalton-ds/fiasco-test-package)

(cl:defun run-tests ()
  "Run the Coalton track's fiasco suite. Returns T iff all tests passed."
  (fiasco:run-package-tests
   :packages '(#:coalton-ds/fiasco-test-package)
   :interactive cl:nil))

(define-test toolchain-smoke ()
  (is (phase0:toolchain-ok Unit)))
