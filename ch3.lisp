(defun square (n)
  (* n n))

(eq 'fooo 'FoOo)

(expt 53 53)

'(expt 2 3)

(cons 'chicken nil)
(cons 'chicken ())
(cons 'pork '(beef chicken))
(cons 'beef (cons 'chicken ()))
(car '(pork beef chicken))
(list 'pork 'beef 'chicken)
'(cat (duck bat) ant)

(if '()
    'i-am-true
    'i-am-false)

(if '(1)
    'i-am-true
    'i-am-false)
