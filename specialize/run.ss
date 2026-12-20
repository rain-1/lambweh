(import (chezscheme))
(define lab (cadr (command-line)))
(define work (caddr (command-line)))
(define here (current-directory))
(current-directory lab)
(load "lab.ss")
(current-directory here)
(load "specialize/compiler.ss")
(define source (read-one "specialize/chain.scm"))
(define interpret-chain (eval (two-input source)))
(define (us)
  (let ([t (current-time 'time-process)])
    (+ (* 1000000 (time-second t)) (quotient (time-nanosecond t) 1000))))
(define start (us))
(define generator (mix mix-source mix-source))
(define generate (run generator))
(define compiler (generate source))
(define compile-chain (run compiler))
(printf "setup ~a~%" (- (us) start))
(assert (equal? (generate mix-source) generator))
(assert (equal? compiler (mix mix-source source)))
(define (file name) (string-append work "/" name))
(define (dump name term)
  (call-with-output-file (file name) (lambda (out) (pretty-print term out)) 'replace))

;; Check the cut on every monotone body, including ones no term may realize.
(define (monotone n low width)
  (if (= n 0) '(())
      (apply append
        (map (lambda (x)
               (map (lambda (tail) (cons x tail)) (monotone (- n 1) x width)))
             (list-tail (iota width) low)))))
(define (label cols b)
  (fold-left (lambda (v c) (max v (vector-ref (cdr c) (list-ref b (car c)))))
             1 cols))
(define (check-small n)
  (let* ([rows (monotone n 0 n)] [last (make-list n (- n 1))]
         [count 0] [witnesses 0])
    (define (check-table A)
      (let* ([full (cddr (plan A #f))] [cut (cddr (plan A #t))])
        (set! count (+ count 1))
        (for-each (lambda (b) (assert (= (label full b) (label cut b)))) rows)
        (for-each
          (lambda (c)
            (assert (exists (lambda (b) (< (label (remq c cut) b) (label full b))) rows))
            (set! witnesses (+ witnesses 1)))
          cut)))
    (define (extend acc k)
      (if (= k 0)
          (check-table (list->vector (map list->vector (reverse (cons last acc)))))
          (for-each (lambda (r)
                      (when (for-all <= (car acc) r) (extend (cons r acc) (- k 1))))
                    rows)))
    (extend (list (make-list n 0)) (- n 2))
    (printf "checked ~a ~a ~a ~a~%" n count (* count (length rows)) witnesses)))
(for-each check-small '(3 4))
(for-each
  (lambda (bad)
    (assert (guard (e [else #t]) (plan bad #t) #f)))
  '(#(#(0 0 0) #(1 0 2) #(2 2 2))
    #(#(0 0 0 0) #(1 2 3 3) #(0 2 3 3) #(3 3 3 3))
    #(#(0 0) #(0 1)) #(#(0 0) #(2 2))))
(assert (not (project-env '(loop (cons (car x) (car x))))))
(assert (not (project-env '(list-ref (cdr x) (car x)))))

(define inputs (read-one (file "terms")))
(define panel (list-head inputs (read-one (file "panel"))))
(define samples 5)
(define (bench f)
  (let ([runs
         (list-sort <
           (map (lambda (_)
                  (let ([t (us)])
                    (for-each f panel)
                    (- (us) t)))
                (iota samples)))])
    (list-ref runs (div samples 2))))
(define (size t)
  (if (pair? t) (+ 1 (size (car t)) (size (cdr t))) 0))
(define (experiment entry)
  (let* ([name (symbol->string (car entry))] [A (cadr entry)]
         [full (plan A #f)] [cut (plan A #t)]
         [raw (compile-chain full)] [code (compile-chain cut)]
         [program (standalone code)]
         [baseline (lambda (t) (interpret-chain full (cons t '())))]
         [plain (run raw)] [trim (run code)]
         [all-cols (lambda (t) (plain (cons t '())))]
         [few-cols (lambda (t) (trim (cons t '())))]
         [fast (eval program)])
    (assert (equal? raw (mix source full)))
    (assert (equal? code (mix source cut)))
    (dump (string-append name ".scm") program)
    (dump (string-append name ".raw") (standalone raw))
    (call-with-output-file (file (string-append name ".labels"))
      (lambda (out)
        (for-each
          (lambda (t)
            (let ([v (fast t)])
              (unless (= v (baseline t) (all-cols t) (few-cols t))
                (error 'mismatch name t))
              (display v out) (newline out)))
          inputs)) 'replace)
    (printf "model ~a ~a ~a ~a ~a" name (if (project-env code) 1 0)
            (size (one-input raw)) (size program)
            (apply string-append (map number->string (map car (cddr cut)))))
    (let ([t (us)])
      (do ([i 0 (+ i 1)]) ((= i 20))
        (eval (standalone (compile-chain (plan A #t)))))
      (printf " ~a" (div (- (us) t) 20)))
    (for-each (lambda (f) (printf " ~a" (bench f)))
              (list baseline all-cols few-cols fast))
    (newline) (flush-output-port (current-output-port))))
(for-each experiment (read-one (file "models")))

;; Exhaust *all* one-endpoint tables. Compare each zero to the predicted
;; counter bit, using the other language's search only after code generation.
(define masks (read-one (file "masks")))
(define minima (read-one (file "minimum")))
(define (sweep n)
  (let* ([top (- n 1)] [row (lambda (k) (make-vector n k))]
         [seen (make-vector (length inputs) #f)] [count 0] [hits 0])
    (define (test r q)
      (let* ([A (list->vector
                  (cons* (row 0)
                    (append
                      (map (lambda (v)
                             (list->vector (map (lambda (i) (if (<= i q) v top)) (iota n))))
                           r)
                      (list (row top)))))]
             [p (plan A #t)]
             [code (compile-chain p)]
             [f (eval (standalone code))]
             [dist (let loop ([v q] [d 0])
                     (cond [(zero? v) d] [(= d n) #f]
                           [else (loop (vector-ref (vector-ref A v) q) (+ d 1))]))])
        (assert (equal? (map car (cddr p)) (list q)))
        (assert (project-env code))
        (set! count (+ 1 count))
        (let loop ([ts inputs] [ms masks] [i 0])
          (unless (null? ts)
            (when (zero? (f (car ts)))
              (unless (and dist (> dist 0) (bitwise-bit-set? (car ms) (- dist 1)))
                (error 'sweep "missing counter" A (car ts)))
              (set! hits (+ hits 1))
              (vector-set! seen i #t))
            (loop (cdr ts) (cdr ms) (+ i 1))))))
    (for-each
      (lambda (r)
        (unless (= (car r) top) (for-each (lambda (q) (test r q)) (iota n))))
      (monotone (- n 2) 0 n))
    (for-each (lambda (k found) (assert (eq? found (<= 1 k n)))) minima (vector->list seen))
    (printf "sweep ~a ~a ~a ~a~%" n count hits
            (length (filter values (list-head (vector->list seen) (length panel)))))))
(for-each sweep '(3 4 5 6))
