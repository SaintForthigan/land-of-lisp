(look)

(describe-objects 'living-room *objects* *object-locations*)

(objects-at 'living-room *objects* *object-locations*)

(describe-path '(garden west door))
(describe-location 'living-room *nodes*)
(assoc 'garden *nodes*)

(mapcar #'sqrt '(1 2 3 4 5))
(mapcar #'car '((foo bar) (baz qux)))
(let ((car "Honda Civic"))
  (mapcar #'car '((foo bar) (baz qux))))

(append '(mary had) '(a) '(little lamb))
(apply #'append '((there is a door going west from here.) (There is a latter going upstairs from here.)))
