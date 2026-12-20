(lambda (term)
  (let loop ([x (cons term '())])
    (if (number? (car x))
        (list-ref (cdr x) (car x))
        (if (null? (cdar x))
            (let ([v (vector-ref
                       '#(1 1 3 3)
                       (loop (cons (caar x) (cons '2 (cdr x)))))])
              (if (= v '3)
                  v
                  (max v
                       (vector-ref
                         '#(1 2 3 3)
                         (loop (cons (caar x) (cons '1 (cdr x))))))))
            (let ([arg (lambda () (loop (cons (cadar x) (cdr x))))])
              (case (loop (cons (caar x) (cdr x)))
                [(0) 0]
                [(1) (vector-ref '#(0 0 1 3) (arg))]
                [(2) (vector-ref '#(1 1 1 3) (arg))]
                [(3) 3]))))))
