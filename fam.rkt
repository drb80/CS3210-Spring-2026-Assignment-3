#lang racket

(displayln "Hello, world!")

(define parents
  (list
    '(dave steve) 
    '(dave mike)
    '(dave brenda)

    '(lynn steve)
    '(lynn mike)
    '(lynn brenda)

    '(steve laurel)
    '(steve tessa)

    '(paula laurel)
    '(paula tessa)

    '(mike matt)
    '(mike mark)

    '(maureen matt)
    '(maureen mark)
  )
)


(define females (list 'lynn 'brenda 'laurel 'tessa 'maureen))
(define (female? person) (member person females))
(define (male? person) (not (female? person)))

(define (parent? parent child) (list? (member (list parent child) parents)))

(displayln (parent? 'dave 'steve))
(displayln (parent? 'mark 'steve))

(define (parents-of child)
  (map car
    (filter (lambda (x) (equal? (car (cdr x)) child)) parents)
  )
)

(displayln (parents-of 'steve))
(displayln (parents-of 'laurel))

; Add all the following functions. Feel free to use your family tree
; instead of mine.

; sibling?, brother?, sister?, neice?, nephew?, aunt?, uncle?
; siblings_of, brothers_of, sisters_of, neices_of, nephews_of
; aunts_of, uncles_of
