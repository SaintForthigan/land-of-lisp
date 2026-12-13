(if '()
    'i-am-true
    'i-am-false)

(if '(1)
    'i-am-true
    'i-am-false)

(defun my-length (list)
  (if list
      (1+ (my-length (cdr list)))
      0))

(my-length '(list with four symbols))

(if (= (+ 1 2) 3)
    'yup
    'nope)

(if (= (+ 1 2) 4)
    'yup
    'nope)

(if '(1)
    'the-list-has-stuff
    'the-list-is-empty)

(if (oddp 5)
    'odd-number
    'even-number)

(defvar *number-was-odd* nil)

(if (oddp 5)
    (progn (setf *number-was-odd* t)
           'odd-number)
    'even-number)


(defvar *number-is-odd* nil)
(when (oddp 5)
  (setf *number-is-odd* t)
  'odd-number)

(unless (oddp 4)
  (setf *number-is-odd* nil)
  'even-number)

(defvar *arch-enemy* nil)
(defun pudding-eater (person)
  (cond ((eq person 'henry) (setf *arch-enemy* 'stupid-lisp-alien)
         '(curse you lisp alien you ate my pudding))
        ((eq person 'johnny) (setf *arch-enemy* 'useless-old-johnny) '(i hope you choke on my pudding johnny))
        (t '(why you eating my pudding stranger?))))

(defun pudding-eater (person)
  (case person
    ((henry) (setf *arch-enemy* 'stupid-lisp-alien) '(curse you alien))
    ((johnny) (setf *arch-enemy* 'useless-old-johnny) '(i hope you choke on my pudding johnnny))
    (otherwise '(why you eat my pudding stranger))))

(and (oddp 5) (oddp 7) (oddp 9))
(or (oddp 4) (oddp 7) (oddp 8))

(if (and *file-modified*
         (ask-user-about-saving))
    (save-file))

(if (member 1 '(3 4 1 5))
    'one-is-in-the-list
    'one-is-not-in-the-list)
(member 1 '(3 4 1 5))

(find-if #'oddp '(2 4 5 6))
(find-if)

(defparameter *fruit* 'apple)
(cond ((eq *fruit* 'apple) 'its-an-apple)
      ((eq *fruit* 'orange) 'its-an-orange))

(equal '(1 2 3) (cons 1 (cons 2 (cons 3 ()))))

(equalp)
