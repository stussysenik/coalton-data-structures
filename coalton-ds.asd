;;;; coalton-ds.asd — ASDF system for the Coalton (persistent) track.
;;;;
;;;; The learner's twin implementations live under curriculum/units/*/coalton/
;;;; and curriculum/dp/*/coalton/. As each unit is built, add its source file
;;;; to COALTON-DS and its fiasco test to COALTON-DS/TEST.
;;;;
;;;; The _phase0 components are a toolchain smoke test; delete them once U01's
;;;; Coalton twin exists.

(defsystem "coalton-ds"
  :description "Twin-track DS&A mastery curriculum — Coalton (persistent) track."
  :depends-on ("coalton" "named-readtables")
  :pathname "curriculum"
  :serial t
  :components ((:file "_phase0/coalton/toolchain"))
  :in-order-to ((test-op (test-op "coalton-ds/test"))))

(defsystem "coalton-ds/test"
  :description "Fiasco test suite for the Coalton track."
  :depends-on ("coalton-ds" "coalton/testing" "fiasco")
  :pathname "curriculum"
  :serial t
  :components ((:file "_phase0/coalton/test-toolchain"))
  :perform (test-op (o s)
                    (symbol-call '#:coalton-ds/test '#:run-tests)))
