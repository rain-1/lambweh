;; First matching table in bench.json (one-based), or #f. Closed trees only.
(lambda (term)
  (cond
    [(zero? ((lambda (term)
               (let loop ([x (cons term '())])
                 (if (number? (car x))
                     (list-ref (cdr x) (car x))
                     (if (null? (cdar x))
                         (let ([v (vector-ref
                                    '#(1 2 3 3 3)
                                    (loop (cons (caar x) (cons '1 (cdr x)))))])
                           (if (= v '4)
                               v
                               (max v
                                    (vector-ref
                                      '#(1 4 4 4 4)
                                      (loop (cons (caar x) (cons '0 (cdr x))))))))
                         (let ([arg (lambda () (loop (cons (cadar x) (cdr x))))])
                           (case (loop (cons (caar x) (cdr x)))
                             [(0) 0]
                             [(1) (vector-ref '#(0 0 4 4 4) (arg))]
                             [(2) (vector-ref '#(0 1 4 4 4) (arg))]
                             [(3) (vector-ref '#(0 4 4 4 4) (arg))]
                             [(4) 4])))))) term)) 1]
    [(zero? ((lambda (term)
               (let loop ([x (cons term '())])
                 (if (number? (car x))
                     (list-ref (cdr x) (car x))
                     (if (null? (cdar x))
                         (let ([v (vector-ref
                                    '#(1 2 2 2 2)
                                    (loop (cons (caar x) (cons '4 (cdr x)))))])
                           (if (= v '4)
                               v
                               (max v
                                    (vector-ref
                                      '#(1 3 3 4 4)
                                      (loop (cons (caar x) (cons '2 (cdr x))))))))
                         (let ([arg (lambda () (loop (cons (cadar x) (cdr x))))])
                           (case (loop (cons (caar x) (cdr x)))
                             [(0 1) 0]
                             [(2) (vector-ref '#(0 0 0 4 4) (arg))]
                             [(3) (vector-ref '#(2 2 2 4 4) (arg))]
                             [(4) 4])))))) term)) 2]
    [(zero? ((lambda (term)
               (let loop ([x (cons term '())])
                 (if (number? (car x))
                     (list-ref (cdr x) (car x))
                     (if (null? (cdar x))
                         (let ([v (vector-ref
                                    '#(1 1 1 4 4)
                                    (loop (cons (caar x) (cons '2 (cdr x)))))])
                           (if (= v '4)
                               v
                               (max v
                                    (vector-ref
                                      '#(1 2 3 4 4)
                                      (loop (cons (caar x) (cons '1 (cdr x))))))))
                         (let ([arg (lambda () (loop (cons (cadar x) (cdr x))))])
                           (case (loop (cons (caar x) (cdr x)))
                             [(0) 0]
                             [(1) (vector-ref '#(0 0 2 4 4) (arg))]
                             [(2) (vector-ref '#(1 1 2 4 4) (arg))]
                             [(3) (vector-ref '#(2 2 2 4 4) (arg))]
                             [(4) 4])))))) term)) 3]
    [(zero? ((lambda (term)
               (let loop ([x (cons term '())])
                 (if (number? (car x))
                     (list-ref (cdr x) (car x))
                     (if (null? (cdar x))
                         (let ([v (vector-ref
                                    '#(1 2 2 4 4)
                                    (loop (cons (caar x) (cons '3 (cdr x)))))])
                           (if (= v '4)
                               v
                               (max v
                                    (vector-ref
                                      '#(1 3 3 4 4)
                                      (loop (cons (caar x) (cons '2 (cdr x))))))))
                         (let ([arg (lambda () (loop (cons (cadar x) (cdr x))))])
                           (case (loop (cons (caar x) (cdr x)))
                             [(0) 0]
                             [(1) (vector-ref '#(0 0 0 0 4) (arg))]
                             [(2) (vector-ref '#(0 0 0 2 4) (arg))]
                             [(3) (vector-ref '#(2 2 2 2 4) (arg))]
                             [(4) 4])))))) term)) 4]
    [(zero? ((lambda (term)
               (let loop ([x (cons term '())])
                 (if (number? (car x))
                     (list-ref (cdr x) (car x))
                     (if (null? (cdar x))
                         (let ([v (vector-ref
                                    '#(1 2 2 2 2)
                                    (loop (cons (caar x) (cons '3 (cdr x)))))])
                           (if (= v '4)
                               v
                               (max v
                                    (vector-ref
                                      '#(1 3 3 4 4)
                                      (loop (cons (caar x) (cons '2 (cdr x))))))))
                         (let ([arg (lambda () (loop (cons (cadar x) (cdr x))))])
                           (case (loop (cons (caar x) (cdr x)))
                             [(0) 0]
                             [(1) (vector-ref '#(0 0 0 0 4) (arg))]
                             [(2) (vector-ref '#(0 0 0 4 4) (arg))]
                             [(3) (vector-ref '#(2 2 2 4 4) (arg))]
                             [(4) 4])))))) term)) 5]
    [(zero? ((lambda (term)
               (let loop ([x (cons term '())])
                 (if (number? (car x))
                     (list-ref (cdr x) (car x))
                     (if (null? (cdar x))
                         (let ([v (vector-ref
                                    '#(1 2 4 4 4)
                                    (loop (cons (caar x) (cons '1 (cdr x)))))])
                           (if (= v '4)
                               v
                               (max v
                                    (vector-ref
                                      '#(1 3 4 4 4)
                                      (loop (cons (caar x) (cons '0 (cdr x))))))))
                         (let ([arg (lambda () (loop (cons (cadar x) (cdr x))))])
                           (case (loop (cons (caar x) (cdr x)))
                             [(0) 0]
                             [(1) (vector-ref '#(0 0 4 4 4) (arg))]
                             [(2) (vector-ref '#(0 1 4 4 4) (arg))]
                             [(3) (vector-ref '#(1 1 4 4 4) (arg))]
                             [(4) 4])))))) term)) 6]
    [else #f]))
