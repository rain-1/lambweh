(lambda (term)
  (let loop ([x term])
    (if (number? x)
        '3
        (if (null? (cdr x))
            (vector-ref '#(1 2 3 4 5 5) (loop (car x)))
            (let ([arg (lambda () (loop (cadr x)))])
              (case (loop (car x))
                [(0) 0]
                [(1) (vector-ref '#(0 0 0 0 5 5) (arg))]
                [(2) (vector-ref '#(1 1 1 1 5 5) (arg))]
                [(3) (vector-ref '#(2 2 2 2 5 5) (arg))]
                [(4) (vector-ref '#(3 3 3 3 5 5) (arg))]
                [(5) 5]))))))
