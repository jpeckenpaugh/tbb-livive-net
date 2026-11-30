;;;; Run with: sbcl --script weighted-maze.lisp
;;;; A state is a prefix string. Space is a token; completing a row rings the bell.
(defparameter *replies* '(("HI   " 45) ("HELLO" 45) ("WHAT?" 10)))

(defun ledger-for (hearing)
  (ecase hearing
    (:unclassified *replies*)
    (:clear '(("HI   " 1) ("HELLO" 1)))
    (:doubtful '(("WHAT?" 1)))))

(defun children (prefix words)
  (let ((depth (length prefix)))
    (remove-duplicates
     (loop for (word weight) in words
           when (and (< depth (length word))
                     (string= prefix word :end2 depth))
             collect (subseq word 0 (1+ depth)))
     :test #'equal)))

(defun backward (words)
  ;; Seed terminal rewards, then visit one depth per synchronous round.
  (let ((mass (make-hash-table :test #'equal))
        (width (length (caar words))))
    (dolist (row words)
      (destructuring-bind (word weight) row
        (assert (and (= (length word) width) (plusp weight) (rationalp weight)))
        (incf (gethash word mass 0) weight)))
    (loop for depth from (1- width) downto 0 do
      (dolist (prefix (remove-duplicates
                       (loop for (word weight) in words collect (subseq word 0 depth))
                       :test #'equal))
        (setf (gethash prefix mass)
              (loop for child in (children prefix words) sum (gethash child mass)))))
    mass))

(defun transitions (prefix words mass)
  (loop for child in (children prefix words)
        collect (cons child (/ (gethash child mass) (gethash prefix mass)))))

(defun forward (words mass)
  (let ((layer '(("" . 1))))
    (loop for depth from 1 to (length (caar words))
          do (setf layer
                   (loop for (prefix . probability) in layer append
                     (loop for (child . conditional) in (transitions prefix words mass)
                           collect (cons child (* probability conditional)))))
             (assert (= 1 (reduce #'+ layer :key #'cdr)))
             (format t "~&Round ~D: ~S~%" depth layer))
    layer))

(defun draw-reply (words mass)
  ;; Terminal weights in these ledgers are integers, so integer tickets are exact.
  (loop with prefix = ""
        for exits = (children prefix words)
        while exits do
          (let ((ticket (random (gethash prefix mass))))
            (setf prefix (loop for child in exits
                               when (minusp (decf ticket (gethash child mass)))
                                 return child)))
        finally (return prefix)))

(dolist (mode '(:unclassified :clear :doubtful))
  (let* ((words (ledger-for mode))
         (mass (backward words))
         (total (reduce #'+ words :key #'second)))
    (format t "~&~%Hearing ~A, root weight ~D~%" mode (gethash "" mass))
    (assert (= total (gethash "" mass)))
    (let ((final (forward words mass)))
      (dolist (entry final)
        (assert (= (cdr entry)
                   (/ (loop for (word weight) in words
                            when (equal word (car entry)) sum weight)
                      total)))))
    (format t "One draw: ~S~%" (draw-reply words mass))))
