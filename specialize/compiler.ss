;; Load lab.ss first. No dependency on Python, a ledger or a reference decider.
;; A is a vector of row vectors. Fail closed if either monotonicity check fails.
(define (plan A prune?)
  (let* ([n (vector-length A)] [top (- n 1)] [qs (iota n)]
         [at (lambda (f q) (vector-ref (vector-ref A f) q))])
    (define (endpoint? q)
      (exists (lambda (f)
                (and (< (at f q) top)
                     (or (= q top) (< (at f q) (at f (+ q 1))))))
              (cdr qs)))
    (define (column q)
      (cons q (list->vector
                (map (lambda (v) (find (lambda (f) (<= v (at f q))) (cdr qs))) qs))))
    (unless (and (>= n 2)
                 (for-all (lambda (r) (and (vector? r) (= n (vector-length r))))
                          (vector->list A))
                 (for-all
                  (lambda (f)
                    (for-all
                     (lambda (q)
                       (let ([v (at f q)])
                         (and (fixnum? v) (<= 0 v top)
                              (or (> f 0) (= v 0))
                              (or (< f top) (= v top))
                              (or (= f 0) (<= (at (- f 1) q) v))
                              (or (= q 0) (<= (at f (- q 1)) v)))))
                     qs)) qs))
      (error 'plan "invalid monotone chain" A))
    (let ([keys (reverse (if prune? (filter endpoint? qs) qs))])
      (cons* top A (map column keys)))))

;; Two lazy operations in the interpreter. On static tables, lower replaces
;; them by ordinary Scheme so the saved residual needs no runtime library.
(define-syntax join-labels
  (syntax-rules ()
    [(_ top a b) (let ([u a]) (if (= u top) u (max u b)))]))
(define-syntax apply-table
  (syntax-rules ()
    [(_ table a b)
     (let ([r (vector-ref table a)])
       (if (= (vector-ref r 0) (vector-ref r (- (vector-length r) 1)))
           (vector-ref r 0)
           (vector-ref r b)))]))

;; Emit a case on the operator. Absorbing rows skip the argument. Group
;; identical rows. A single shared argument thunk avoids copying its syntax.
(define (lower code)
  (case (car code)
    [(quote) code]
    [(apply-table)
     (let* ([rows (vector->list (cadadr code))]
            [lhs (lower (caddr code))] [rhs (lower (cadddr code))]
            [labels (iota (length rows))]
            [groups (fold-left (lambda (rs r) (if (member r rs) rs (cons r rs)))
                               '() (reverse rows))]
            [constant? (lambda (r) (for-all (lambda (x) (= x (vector-ref r 0)))
                                            (vector->list r)))]
            [shared? (> (length (remp constant? groups)) 1)]
            [dispatch
             `(case ,lhs
                ,@(map (lambda (r)
                         (list (filter (lambda (i) (equal? r (list-ref rows i))) labels)
                               (if (constant? r) (vector-ref r 0)
                                   `(vector-ref ',r ,(if shared? '(arg) rhs)))))
                       groups))])
       (if shared? `(let ([arg (lambda () ,rhs)]) ,dispatch) dispatch))]
    [(join-labels)
     `(let ([v ,(lower (caddr code))])
        (if (= v ,(cadr code)) v (max v ,(lower (cadddr code)))))]
    [else (map (lambda (x) (if (pair? x) (lower x) x)) code)]))

;; Abstract the residual environment by the set of values pushed on it.
;; Try projecting (tree . env) to tree. Decline on any unrecognized use.
;; The one external invariant is that list-ref is always in bounds.
(define (project-env code)
  (call/cc
   (lambda (escape)
     (define item #f)
     (define (decline) (escape #f))
     (define (scan expr)
       (cond
         [(eq? expr 'x) (decline)]
         [(or (not (pair? expr)) (eq? (car expr) 'quote)) expr]
         [(equal? expr '(list-ref (cdr x) (car x))) '(read-slot)]
         [(equal? expr '(car x)) 'x]
         [(equal? expr '(cdar x)) '(cdr x)]
         [(equal? expr '(caar x)) '(car x)]
         [(equal? expr '(cadar x)) '(cadr x)]
         [(eq? (car expr) 'loop)
          (let ([arg (cadr expr)])
            (unless (and (pair? arg) (eq? (car arg) 'cons) (= (length arg) 3))
              (decline))
            (let ([env (caddr arg)])
              (unless (equal? env '(cdr x))
                (unless (and (pair? env) (eq? (car env) 'cons)
                             (equal? (cddr env) '((cdr x)))
                             (pair? (cadr env)) (eq? (caadr env) 'quote)
                             (or (not item) (equal? item (cadr env))))
                  (decline))
                (set! item (cadr env))))
            (list 'loop (scan (cadr arg))))]
         [(memq (car expr) '(if number? null? vector-ref join-labels apply-table))
          (cons (car expr) (map scan (cdr expr)))]
         [else (decline)]))
     (define (replace expr)
       (cond [(or (not (pair? expr)) (eq? (car expr) 'quote)) expr]
             [(equal? expr '(read-slot)) item]
             [else (map replace expr)]))
     (let ([result (scan code)]) (and item (replace result))))))

(define (standalone code)
  (let ([plain (project-env code)])
    `(lambda (term)
       (let loop ([x ,(if plain 'term '(cons term '()))])
         ,(lower (or plain code))))))
