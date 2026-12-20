(lambda (term)
  (let loop ([x term])
    (if (number? x)
        '0
        (if (null? (cdr x))
            (vector-ref '#(1 2 3 3) (loop (car x)))
            (let ([arg (lambda () (loop (cadr x)))])
              (case (loop (car x))
                [(0) 0]
                [(1) (vector-ref '#(0 3 3 3) (arg))]
                [(2) (vector-ref '#(1 3 3 3) (arg))]
                [(3) 3]))))))
