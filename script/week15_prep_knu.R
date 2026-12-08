# KNU 한국어 감성사전을 CSV로 만들기 (강사용)
# 출처: 군산대학교 소프트웨어융합공학과 Data Intelligence Lab (2018)
#       https://github.com/park1200656/KnuSentiLex
# RmecabKo::lexicon_knu()는 저장소의 잘못된 주소를 가리켜 내려받기에 실패하므로
# 올바른 주소(data/ 폴더)에서 직접 받아 같은 형태로 정리한다.

library(jsonlite)

url <- "https://raw.githubusercontent.com/park1200656/KnuSentiLex/master/data/SentiWord_info.json"
tmp <- tempfile(fileext = ".json")
download.file(url, tmp, mode = "wb")

raw <- fromJSON(tmp)

knu <- data.frame(
  word     = trimws(raw$word),
  polarity = as.integer(raw$polarity),
  stringsAsFactors = FALSE
)
knu$n_words <- lengths(strsplit(knu$word, "\\s+"))
knu <- knu[!is.na(knu$polarity) & nzchar(knu$word), ]
knu <- knu[!duplicated(knu$word), ]

nrow(knu)
table(knu$polarity)
table(knu$n_words)

write.csv(knu, "data/knu_lexicon.csv", row.names = FALSE, fileEncoding = "UTF-8")
