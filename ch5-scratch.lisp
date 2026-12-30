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

(defparameter *pets* '((rex dog 4) (tom cat 9) (kiwi parrot 2)))
(second (assoc 'tom *pets*))

(defparameter *strays* '((rex dog 4) (ghost)))

(assoc 'ghost *strays*)
(second (assoc 'ghost *strays*))
(second (assoc 'bella *strays*))
(defparameter *strays* '((rex dog 4) (ghost)))

(assoc 'dog *strays*)

(defun drink-price (drink menu)
  (let ((entry (assoc drink menu)))
    (cond ((null entry) 'NOT-SOLD)
          (t (second entry)))))


(drink-price 'tea   '((coffee 3) (tea 2)))   ; => 2
(drink-price 'cola  '((coffee 3) (tea 2)))   ; => NOT-SOLD
(drink-price 'water '((coffee 3) (water)))   ; => NIL, listed but no price yet

(defun pet-line (name pets)
  (let ((entry (assoc name pets)))
    `(,(first entry) IS ,(third entry) YEARS OLD)))

(pet-line 'tom '((rex dog 4) (tom cat 9)))  ; => (TOM IS 9 YEARS OLD)
(pet-line 'rex '((rex dog 4) (tom cat 9)))  ; => (REX IS 4 YEARS OLD)

(list 'a (+ 1 2))                             ; => (A 3)

(defun pet-line-2 (name pets) (let ((entry (assoc name pets)))
                                (list (first entry) 'IS (third entry) 'YEARS 'OLD )))
(pet-line-2 'tom '((rex dog 4) (tom cat 9)))  ; => (TOM IS 9 YEARS OLD)
(mapcar #'second '((rex dog 4) (ghost)))

(mapcar #'append '((a b) (c)))
(apply  #'append '((a b) (c)))

(defun raise-price (entry)
  (list (first entry) (+ (second entry) 1)))
(defun raise-prices (menu)
  (mapcar #'raise-price menu))
(first '(tea 2))
(raise-price '(tea 2))                ; => (TEA 3)
(raise-prices '((coffee 3) (tea 2)))  ; => ((COFFEE 4) (TEA 3))

(defun keep-over (limit nums)
  (labels ((over-limit-p (n)
             (> n limit)))
    (remove-if-not #'over-limit-p nums)))


(defun affordable (budget menu)
  (labels ((in-budget-p (item)
             (<= (second item) budget)))
    (remove-if-not #'in-budget-p menu)))

(affordable 3 '((coffee 3) (tea 2) (cake 6)))  ; => ((COFFEE 3) (TEA 2))
(affordable 1 '((coffee 3) (tea 2)))           ; => NIL

(find 'b '(a b c))  ; => B
(find 'z '(a b c))  ; => NIL

(find 3 '((a 1) (b 3)) :key #'second)  ; => (B 3)

(defparameter *pets* '((rex dog 4) (tom cat 9) (kiwi parrot 2)))

(find 'cat *pets* :key #'second)
(find 'tom *pets* :key #'first)

(defun who-lives-in (city people)
  (first (find city people :key #'third)))

(find 'rome '(ben 25 rome))

(who-lives-in 'rome '((ana 31 oslo) (ben 25 rome)))   ; => BEN
(who-lives-in 'paris '((ana 31 oslo) (ben 25 rome)))  ; => NIL
