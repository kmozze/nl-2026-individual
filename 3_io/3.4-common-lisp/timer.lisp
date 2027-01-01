(write-line "Сколько секунд ждать?")

(let ((path (second sb-ext:*posix-argv*))
      (duration (parse-integer (read-line))))
  (sleep duration)
  (write-line "Время вышло")
  (with-open-file (journal path
                           :direction :output
                           :if-exists :append
                           :if-does-not-exist :create)
    (multiple-value-bind (sec minute hour day month year)
        (get-decoded-time)
      (format journal "~2,'0d.~2,'0d.~d " day month year)
      (format journal "~2,'0d:~2,'0d:~2,'0d" hour minute sec)
      (format journal " — таймер на ~d с~%" duration))))
