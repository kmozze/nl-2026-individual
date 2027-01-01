(write-line "Сколько секунд ждать?")

(let ((path (second sb-ext:*posix-argv*))
      (seconds (parse-integer (read-line))))
  (sleep seconds)
  (write-line "Время вышло")
  (with-open-file (journal path
                           :direction :output
                           :if-exists :append
                           :if-does-not-exist :create)
    (format journal "finished=~d duration=~d s~%"
            (get-universal-time) seconds)))
