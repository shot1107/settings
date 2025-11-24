File Edit Options Buffers Tools Emacs-Lisp Help                                                                                                              
;;; パッケージ設定                                                                                                                                           
(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(package-initialize)

(unless package-archive-contents
  (package-refresh-contents))

;; 必要なパッケージをまとめてインストール                                                                                                                    
(dolist (pkg '(company company-irony company-jedi flycheck jedi-core))
  (unless (package-installed-p pkg)
    (package-install pkg)))

;;; Company 設定                                                                                                                                             
(require 'company)
(global-company-mode)
(setq company-idle-delay 0
      company-minimum-prefix-length 2
      company-selection-wrap-around t)

;;; Flycheck 設定                                                                                                                                            
(require 'flycheck)
(global-flycheck-mode)
(setq flycheck-python-ruff-executable "ruff")

;;; Jedi 設定                                                                                                                                                
(require 'jedi-core)
(setq jedi:environment-virtualenv
      (let ((py (or (executable-find "python")
                    (executable-find "python3"))))
        (list py "-m" "venv"))
      jedi:complete-on-dot t
      jedi:use-shortcuts t)


(add-hook 'python-mode-hook #'jedi:setup)
(add-to-list 'company-backends 'company-jedi)

(setq select-enable-clipboard t)   ;; クリップボードと連携                                                                                                   
(setq select-enable-primary t)     ;; PRIMARY セレクションも利用（中クリック貼り付け） 
