(lambda (term)
  (let loop ([x term])
    (if (number? x)
        '1
        (if (null? (cdr x))
            (vector-ref '#(1 2 2) (loop (car x)))
            (case (loop (car x))
              [(0) 0]
              [(1) (vector-ref '#(0 0 2) (loop (cadr x)))]
              [(2) 2])))))
