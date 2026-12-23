;; an object of one passive element segment and the function `first`, which
;; drops it by its index
(module
  (type (func))
  (import "env" "__linear_memory" (memory 0))
  (func (type 0) elem.drop 0)
  (elem func 0)
  (@custom "linking" (after code) "\02\08\0a\01\00\00\00\05first")
)
