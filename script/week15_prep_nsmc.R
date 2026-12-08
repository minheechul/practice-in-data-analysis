# 네이버 영화 리뷰 말뭉치(NSMC)에서 수업용 표본 1만 건 만들기
# 출처: Lucy Park (2016), Naver Sentiment Movie Corpus, https://github.com/e9t/nsmc (CC0)
# - 원 자료의 감성 표시는 별점에서 온 것: 부정(0) = 별점 1-4, 긍정(1) = 별점 9-10
#   별점 5-8점 리뷰는 원 자료에 들어 있지 않음
# - 평가용 파일(ratings_test.txt, 5만 건)에서 긍정·부정 각 5천 건을 뽑음

library(tidyverse)

url <- "https://raw.githubusercontent.com/e9t/nsmc/master/ratings_test.txt"

# 탭으로 구분된 파일. 리뷰 안의 따옴표 때문에 행이 어긋나지 않도록 quote = ""
nsmc <- read_tsv(url, quote = "", col_types = "cci")

nrow(nsmc)
count(nsmc, label)

# 빈 리뷰와 중복 리뷰 제거
nsmc_clean <- nsmc |>
  filter(!is.na(document), str_trim(document) != "") |>
  distinct(document, .keep_all = TRUE)

nrow(nsmc_clean)

# 긍정·부정 각 5천 건 무작위 추출
set.seed(2026)
nsmc_10k <- nsmc_clean |>
  group_by(label) |>
  slice_sample(n = 5000) |>
  ungroup() |>
  arrange(id)

count(nsmc_10k, label)

write_csv(nsmc_10k, "data/nsmc_10k.csv")
