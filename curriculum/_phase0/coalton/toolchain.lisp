;;;; Phase 0 Coalton toolchain smoke source.
;;;;
;;;; Exists only to give COALTON-DS a component so the ASDF system + fiasco
;;;; harness can be verified green before any real twin is written.
;;;; Delete once U01's Coalton twin exists.

(defpackage #:coalton-ds/phase0
  (:use #:coalton #:coalton-prelude)
  (:export #:toolchain-ok))
(in-package #:coalton-ds/phase0)

(named-readtables:in-readtable coalton:coalton)

(coalton-toplevel
  (declare toolchain-ok (Unit -> Boolean))
  (define (toolchain-ok _) True))
