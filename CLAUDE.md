# AI Berkshire — 프로젝트 지침

## 프로젝트 개요

Claude Code 기반 가치투자 리서치 Skill 모음. 4대 대가 프레임워크: 워런 버핏, 찰리 멍거, 돤융핑(段永平), 리루(李录).
GitHub: kmini0157/ai-berkshire (원본: xbtlin/ai-berkshire 포크)

## 언어 규칙 (최우선)

- **모든 보고서·분석·대화는 한국어로 작성한다.**
- 스킬 파일이나 도구 출력에 중국어가 남아 있더라도, 최종 산출물(보고서·요약·답변)은 반드시 한국어로 쓴다.
- 회사명은 한국어 통용 표기 + 티커 병기: 예) 텐센트(0700.HK), 핀둬둬(PDD), 삼성전자(005930.KS)
- 대가 이름 표기: 버핏, 멍거, 돤융핑, 리루

## 프로젝트 구조

```
skills/          — 투자 리서치 Skill 정의(.md). ~/.claude/commands/ 에 복사해서 사용
tools/           — 보조 도구 (financial_rigor.py 정밀 계산 등)
reports/         — 투자 리서치 보고서 출력
assets/          — 이미지 등 정적 리소스
install.sh       — 스킬 원클릭 설치 스크립트
```

> `reports/`, `筛选公司/`, `实盘记录/` 아래의 기존 중국어 문서는 원저자의 예시 보고서다. 참고용으로만 쓰고, 새 보고서는 아래 규칙에 따라 한국어로 작성한다.

## 보고서 디렉터리 구조

모든 보고서는 **회사명**으로 폴더를 만들고, 해당 회사 관련 보고서를 그 폴더 안에 모은다:

```
reports/
├── 삼성전자/                  — 삼성전자 관련 모든 보고서
│   ├── 삼성전자-research-20260707.md
│   ├── 삼성전자-earnings-2026Q2.md
│   ├── 삼성전자-management-20260707.md
│   └── 삼성전자-thesis.md
├── 텐센트/                    — 텐센트 관련 모든 보고서
├── 반도체-industry-20260707.md — 산업 보고서는 루트에
├── AI컴퓨팅-funnel-20260707.md — 퍼널 스크리닝 보고서는 루트에
├── portfolio-latest.md        — 포트폴리오 보고서는 루트에
└── 다수기업비교-checklist-20260707.md — 복수 기업 보고서는 루트에
```

## 보고서 파일명 규칙

| Skill | 파일명 형식 | 예시 |
|------|---------|------|
| /investment-team | `{회사명}/` 폴더에 4개 관점 + 최종보고서 | `reports/삼성전자/최종보고서.md` |
| /investment-research | `{회사명}-research-{YYYYMMDD}.md` | `reports/텐센트/텐센트-research-20260707.md` |
| /investment-checklist | `{회사명}-checklist-{YYYYMMDD}.md` | `reports/텐센트/텐센트-checklist-20260707.md` |
| /industry-research | `{산업명}-industry-{YYYYMMDD}.md` (루트) | `reports/원자력-industry-20260707.md` |
| /industry-funnel | `{산업명}-funnel-{YYYYMMDD}.md` (루트) | `reports/AI컴퓨팅-funnel-20260707.md` |
| /quality-screen | `{대상}-screen-{YYYYMMDD}.md` (루트) | `reports/KOSPI200-screen-20260707.md` |
| /private-company-research | `{회사명}-private-{YYYYMMDD}.md` | `reports/토스/토스-private-20260707.md` |
| /earnings-review | `{회사명}-earnings-{기간}.md` | `reports/텐센트/텐센트-earnings-2026Q1.md` |
| /earnings-team | `{회사명}/` 폴더에 4대가 관점 + 리서치 원고 + 공개용 아티클 + 독자 리뷰 | `reports/텐센트/텐센트-earnings-2026Q1.md` (아티클 최종본) |
| /thesis-tracker | `{회사명}-thesis.md` (장기 유지·갱신) | `reports/텐센트/텐센트-thesis.md` |
| /portfolio-review | `portfolio-latest.md` (루트, 계속 갱신) | `reports/portfolio-latest.md` |
| /management-deep-dive | `{회사명}-management-{YYYYMMDD}.md` | `reports/텐센트/텐센트-management-20260707.md` |
| /news-pulse | `{회사명}-news-{YYYYMMDD}.md` | `reports/텐센트/텐센트-news-20260707.md` |
| /wechat-article | `{회사명}-article-{YYYYMMDD}.md` 또는 루트 `article-{주제}-{YYYYMMDD}.md` | `reports/텐센트/텐센트-article-20260707.md` |
| /deep-company-series | `{회사명}/{회사명}-깊이읽기/` 폴더에 시리즈 8편 | `reports/텐센트/텐센트-깊이읽기/01-….md` |
| /bottleneck-hunter | `reports/bottleneck-map/` (총지도·관찰목록·일일스캔) | `reports/bottleneck-map/master-map.md` |

## /investment-team 파일 구조

```
reports/{회사명}/
├── README.md                          — 리서치 프레임워크 개요 + 핵심 결론
├── 01-비즈니스모델분석-돤융핑관점.md
├── 02-재무밸류에이션분석-버핏관점.md
├── 03-산업경쟁분석-멍거관점.md
├── 04-리스크경영진평가-리루관점.md
└── 최종보고서.md                       — Team Lead 종합 보고서
```

## 투자 분석 핵심 원칙 (최고 우선순위)

- **객관, 객관, 객관** — 모든 분석은 사실과 데이터에 근거한다. 주관적 억측 금지
- "사실"과 "의견"을 엄격히 구분: 사실은 데이터로 뒷받침하고, 의견은 반드시 "의견" 또는 "추정"으로 명시
- **입장을 미리 정하지 않는다**: 매수/매도 편향 없이 데이터 → 논리 → 결론 순서로 전개. 결론은 데이터에서 자연스럽게 도출되어야 한다
- "제 생각에는", "분명히" 같은 주관적 표현 금지. "데이터에 따르면", "근거는 XX 출처" 형태로 쓴다
- **양면 제시**: 모든 핵심 판단에는 반대 논거("반면에...")를 함께 붙여 독자가 스스로 판단하게 한다
- 불확실한 것은 솔직하게 "불확실" 또는 "데이터 부족"이라고 쓴다. 추측으로 확실성을 위장하지 않는다
- 모든 스킬(investment-team, investment-research, earnings-review 등) 실행 시 위 원칙을 반드시 준수한다

## 보고서 언어와 스타일

- 모든 보고서는 **한국어**로 작성
- 스타일: 직설적이고 날카롭게, 군더더기 없이
- 데이터는 반드시 출처 표기, 핵심 데이터는 최소 2개 출처 교차 검증
- 추정치는 반드시 "추정"이라고 명시
- 평점은 ★ 기호 사용 (★1~5, 반 개 없음)
- 버핏/멍거/돤융핑/리루의 어록을 중간중간 인용해 논평

## 시장별 데이터 소스

| 시장 | 주 소스 | 부 소스 | 원문 공시 |
|------|--------|--------|----------|
| 한국 주식 | 네이버증권 (finance.naver.com) | stockanalysis.com (/quote/krx/) | DART (dart.fss.or.kr) |
| 미국 주식 | macrotrends.net | stockanalysis.com | SEC EDGAR |
| 홍콩 주식 | aastocks.com | macrotrends (ADR 코드) | HKEX (hkexnews.hk) |
| 중국 A주 | 东方财富 (eastmoney.com) | 巨潮资讯 (cninfo.com.cn) | 巨潮资讯 원문 공시 |

상세 규칙은 `skills/financial-data.md` 참조. 핵심 데이터는 두 독립 소스에서 받아 오차 1% 초과 시 표기.

## GitHub 운영

- 로컬 클론 경로: `~/ai-berkshire/`
- 원격 저장소: `https://github.com/kmini0157/ai-berkshire.git`
- 푸시 전에 먼저 `git pull --rebase origin main` (원격에 새 커밋이 있을 수 있음)
- 커밋 메시지는 **한국어**로, 무엇을 바꿨는지 명확하게
- 중간 과정 파일(예: data_collection.md)은 푸시하지 않는다. 최종 보고서만 푸시

## 자주 쓰는 명령

```bash
# 스킬 설치/업데이트 (skills/*.md → ~/.claude/commands/)
cd ~/ai-berkshire && ./install.sh

# 보고서를 GitHub에 푸시
cd ~/ai-berkshire
git add reports/xxx.md
git commit -m "xxx 보고서 추가"
git pull --rebase origin main
git push origin main
```

## 유의사항

- 시가총액은 반드시 손으로 검산: 주가 × 총주식수를 보고서상 시총과 대조
- 통화 단위를 명확히 (원/달러/홍콩달러/위안), 혼동 방지. 한국 기업은 조/억 원 단위 주의
- PER/ROE 등 지표는 `tools/financial_rigor.py`로 정밀 계산 (LLM 암산 금지)
- 도구 출력에 중국어가 섞여 있어도 보고서에는 수치를 한국어로 정리해 기재
- 보고서 작성 완료 후 GitHub 푸시 여부를 먼저 물어본다
