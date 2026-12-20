(lambda (term)
  (let loop ([x (cons term '())])
    (if (number? (car x))
        (list-ref (cdr x) (car x))
        (if (null? (cdar x))
            (let ([v (vector-ref
                       '#(1 1 1 1 5 5)
                       (loop (cons (caar x) (cons '4 (cdr x)))))])
              (if (= v '5)
                  v
                  (max v
                       (let ([v (vector-ref
                                  '#(1 1 1 4 5 5)
                                  (loop
                                    (cons (caar x) (cons '3 (cdr x)))))])
                         (if (= v '5)
                             v
                             (max v
                                  (let ([v (vector-ref
                                             '#(1 1 3 4 5 5)
                                             (loop
                                               (cons
                                                 (caar x)
                                                 (cons '2 (cdr x)))))])
                                    (if (= v '5)
                                        v
                                        (max v
                                             (vector-ref
                                               '#(1 2 3 4 5 5)
                                               (loop
                                                 (cons
                                                   (caar x)
                                                   (cons
                                                     '1
                                                     (cdr x))))))))))))))
            (let ([arg (lambda () (loop (cons (cadar x) (cdr x))))])
              (case (loop (cons (caar x) (cdr x)))
                [(0) 0]
                [(1) (vector-ref '#(0 0 1 2 3 5) (arg))]
                [(2) (vector-ref '#(1 1 1 2 3 5) (arg))]
                [(3) (vector-ref '#(2 2 2 2 3 5) (arg))]
                [(4) (vector-ref '#(3 3 3 3 3 5) (arg))]
                [(5) 5]))))))
