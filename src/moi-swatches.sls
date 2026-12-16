(library (moi-swatches)
  (export ramp hex-color swatch-button)
  (import (chezscheme)
          (moi-spectrum)
          (prefix (moi container) container/)
          (prefix (moi canvas) canvas/)
          (prefix (moi layout) layout/))
  (define (ramp hue)
    (map (lambda (s v) (hsv->rgb hue s v))
         '(15 38 62 76 84) '(99 97 91 70 42)))
  (define (hex-color rgb)
    (unless (and (fixnum? rgb) (<= 0 rgb #xffffff))
      (error 'hex-color "expected packed RGB" rgb))
    (string-upcase (format "#~6,'0x" rgb)))
  (define (swatch-button key rgb selected? event)
    (container/size 48 64
      (container/selected selected?
        (container/paint-local [tree node width height]
            (container/button key (hex-color rgb) event)
          (let* ([box (layout/bounds 0 0 width height)]
                 [state (container/interaction tree node)]
                 [edge (cond [(eq? state 'pressed) 6]
                             [(eq? state 'focus) 5]
                             [selected? 4]
                             [(eq? state 'hover) 2]
                             [else 0])])
            (when (> edge 0)
              (canvas/rounded-rect box 15 (if (eq? state 'focus) #xffaa45 #xffffff))
              (canvas/rounded-rect (layout/inset box 2) 13 #x162322))
            (canvas/rounded-rect (layout/inset box edge) (- 15 edge) rgb)))))))
