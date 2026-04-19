(require 'eshell) ;; Forzamos a que Emacs sepa qué es Eshell
;; 
(defun my-insert-mode-eshell ()
  (interactive)
  (message "INSERT mode") 
  	(setq my-toggle-var 0)
   (messages-mode my-toggle-var))
;; 
(defun tab-simbol ()
  (interactive)
      (cond  
	((= my-toggle-var 0)
	  (setq my-toggle-var 4)
	) 
	((= my-toggle-var 4)
	  (forward-char)
	  (setq my-toggle-var 0)
	)
      )
)

(with-eval-after-load 'esh-mode ;; Nota: el nombre interno suele ser 'esh-mode'
  (define-key eshell-mode-map (kbd "<tab>") #'tab-simbol)
    (define-key eshell-mode-map (kbd "-") #'my-insert-mode-eshell))
