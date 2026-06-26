;  gender
(male Chadler)
(female Monica)

(male John)
(female Pam)
(male Adam)
(female Jane)

(male Bob)
(male Tim)
(female Kim)
(female Eve)
(male Joey)

; parent relationships  child to parent
(parent John Chadler)
(parent John Monica)

(parent Pam Chadler)
(parent Pam Monica)

(parent Adam Chadler)
(parent Adam Monica)

(parent Jane Monica)
(parent Jane Chadler)


(parent Bob John)
(parent Tim Pam)
(parent Kim Pam)
(parent Eve Adam)
(parent Joey Jane)

; parents of John
!(match &self (parent John $p) $p)

(= (mother $c)
        (match &self 
            (, 
                (parent $c $p) 
                (female $p) 
            )
            $p
        )
)

!(mother Pam)

(= (sibling $person)
    (match &self 
        (, 
            (parent $person $p) 
            (parent $s $p)
        ) 
            (if (== $person $s) (empty) $s)
    )
)



!(sibling Pam)


(= (uncle $c)
    (match &self 
        (, 
            (parent $c $p) 
            (parent $p $gp) 
            (parent $u $gp)
            (male $u)
        ) 
        (if (== $u $p) (empty) $u)
    )
)

!(uncle Tim)


; nephew: male child of sibling
(= (nephew $person)
    (match &self 
        (, 
            (parent $person $gp) 
            (parent $sib $gp)
            (parent $n $sib)
            (male $n)
        ) 
        (if (== $sib $person) (empty) $n)
    )
)

!(nephew John)

; predecessor of a person

(= (predecessor $x)
    (match &self (parent $x $p) $p)
)

(= (predecessor $x)
    (match &self (parent $x $p) (predecessor $p))
)

!(predecessor Bob)