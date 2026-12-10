; Evil side-effect function
(defun render (statement
                y-enabled
                threshold
                position-x position-y 
                resolution-x resolution-y
                zoom-x zoom-y)
  (loop for y from 0 to resolution-y do
        (loop for x from 0 to resolution-x do
              (let* ((world-x (* zoom-x (+ position-x x)))
                    (world-y (- (* zoom-y (+ position-y y))))
                    (function-output (eval (subst world-y 'y (subst world-x 'x statement))))
                    (current-value-x (- (+ position-x x)))
                    (current-value-y (- (+ position-y y)))
                    (difference-x 
                      (if (not y-enabled)
                       (abs (round (- function-output current-value-x)))
                       (abs function-output)))
                    (difference-y
                      (if (not y-enabled)
                        (abs (round (- function-output current-value-y)))
                        (abs function-output))))
                
                  (if (or (and y-enabled (< difference-x threshold)) (< difference-y threshold))
                    (format t "x ")
                    (format t "  "))))
       (format t "~%")))



(let* ((statement
         '(- (sqrt (+ (expt x 2)
                      (expt (- y (sqrt (abs x))) 2))) 1)))

       (render statement t 15/100
                    -25 -15
                    50 30 
                    1/8 1/8))
