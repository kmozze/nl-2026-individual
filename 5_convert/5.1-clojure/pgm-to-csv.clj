(require '[clojure.string :as str])

(defn csv-row [pixels]
  (str/join "," pixels))

(let [[input output] *command-line-args*
      text (slurp input)
      without-comments (str/replace text #"#.*" "")
      fields (re-seq #"\S+" without-comments)
      width (parse-long (second fields))
      pixels (drop 4 fields)
      rows (partition width pixels)
      lines (map csv-row rows)
      csv (str/join "\n" lines)]
  (spit output (str csv "\n")))
