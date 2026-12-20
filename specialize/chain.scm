;; Scheme Specialization Lab two-input dialect.
;; s = (top A . columns), each column (q . need-q). x = (tree . env).
;; Tree = de Bruijn index | (body) | (lhs rhs). All inputs are closed.
(cond
  [(eq? (car s) 'probe)
   ;; (probe q . need-q)
   (later vector-ref (lift (cddr s))
     (loop (later cons (later caar x)
                        (later cons (lift (cadr s)) (later cdr x)))))]
  [(eq? (car s) 'binder)
   ;; (binder top . remaining-columns)
   (cond
     [(null? (cddr s)) (lift '1)]
     [(null? (cdr (cddr s))) (walk (cons 'probe (caddr s)))]
     [else
      (later join-labels (lift (cadr s))
        (walk (cons 'probe (caddr s)))
        (walk (cons 'binder (cons (cadr s) (cdr (cddr s))))))])]
  [else
   (later if (later number? (later car x))
     (later list-ref (later cdr x) (later car x))
     (later if (later null? (later cdar x))
       (walk (cons 'binder (cons (car s) (cddr s))))
       (later apply-table (lift (cadr s))
         (loop (later cons (later caar x) (later cdr x)))
         (loop (later cons (later cadar x) (later cdr x))))))])
