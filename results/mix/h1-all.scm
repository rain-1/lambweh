(lambda (term)
  (let loop ([x (cons term '())])
    (if (number? (car x))
        (list-ref (cdr x) (car x))
        (if (null? (cdar x))
            (let ([v (vector-ref
                       '#(1 1 1)
                       (loop (cons (caar x) (cons '2 (cdr x)))))])
              (if (= v '2)
                  v
                  (max v
                       (let ([v (vector-ref
                                  '#(1 2 2)
                                  (loop
                                    (cons (caar x) (cons '1 (cdr x)))))])
                         (if (= v '2)
                             v
                             (max v
                                  (vector-ref
                                    '#(1 2 2)
                                    (loop
                                      (cons
                                        (caar x)
                                        (cons '0 (cdr x)))))))))))
            (case (loop (cons (caar x) (cdr x)))
              [(0) 0]
              [(1) (vector-ref '#(0 0 2) (loop (cons (cadar x) (cdr x))))]
              [(2) 2])))))
