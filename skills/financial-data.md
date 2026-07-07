# 재무 데이터 획득 및 교차 검증 규범

본 규범은 기업 재무 데이터를 다루는 모든 리서치에 적용한다. **모든 핵심 데이터는 두 개의 독립 소스에서 받아야 하며, 오차 >1%는 반드시 표기한다.**

---

## 데이터 소스 우선순위

### 미국 주식 (핀둬둬(PDD), 텐센트 ADR, 넷이즈 ADR 등)

| 우선순위 | 소스 | URL | 접근 방법 |
|--------|------|-----|---------|
| 1(주) | **macrotrends** | macrotrends.net/stocks/charts/{ticker} | 직접 접속, 가입 불필요 |
| 2(부) | **stockanalysis** | stockanalysis.com/stocks/{ticker}/financials | 직접 접속, 가입 불필요 |
| 원문 공시 | SEC EDGAR | sec.gov/cgi-bin/browse-edgar | 10-K / 10-Q 원문 |

### 홍콩 주식 (텐센트 0700, 넷이즈 9999, 메이퇀 3690 등)

| 우선순위 | 소스 | URL | 접근 방법 |
|--------|------|-----|---------|
| 1(주) | **aastocks** | aastocks.com/tc/stocks/analysis/company-fundamental | 직접 접속 |
| 2(부) | **macrotrends**(ADR 코드) | 텐센트는 TCEHY, 넷이즈는 NTES | 직접 접속 |
| 원문 공시 | HKEX 공시(披露易) | hkexnews.hk | 연차보고서 PDF |

### 중국 A주 (싼치후위(三七互娱), 지비트(吉比特) 등)

| 우선순위 | 소스 | URL | 접근 방법 |
|--------|------|-----|---------|
| 1(주) | **东方财富** | eastmoney.com → 종목코드 검색 → 재무제표 | 직접 접속 |
| 2(부) | **巨潮资讯** | cninfo.com.cn | 연차/분기 보고서 원문 PDF |

### 한국 주식 (삼성전자 005930, SK하이닉스 000660, NAVER, 카카오 등)

| 우선순위 | 소스 | URL | 접근 방법 |
|--------|------|-----|---------|
| 1(주) | **네이버증권** | finance.naver.com | 직접 접속, 가입 불필요 |
| 2(부) | **stockanalysis** | stockanalysis.com/quote/krx/{티커} | 직접 접속 |
| 원문 공시 | DART 전자공시 | dart.fss.or.kr | 사업보고서/분기보고서 원문 |

---

## 실행 규범

### 1단계: 데이터 획득

각 재무 지표(매출, 순이익, 매출총이익률, 영업현금흐름, 부채비율 등)마다 **소스 1**과 **소스 2**에서 각각 수치를 받는다.

### 2단계: 오차 계산과 표기

```
오차율 = |소스1 수치 - 소스2 수치| / 소스1 수치 × 100%
```

| 오차 | 처리 방식 |
|------|---------|
| ≤ 1% | ✅ 일치. 소스 1의 수치를 채택하고 두 소스를 모두 표기 |
| 1% ~ 5% | ⚠️ "데이터 차이 있음"으로 표기. 두 수치를 병기하고 가능한 원인(환율/회계 기준)을 설명 |
| > 5% | ❌ "데이터 중대 차이"로 표기. 반드시 원문 실적 보고서로 검증하며, 검증 전에는 사용 금지 |

### 3단계: 데이터 표기 형식

모든 핵심 데이터는 다음 형식으로 표기한다:

```
매출: 1,239억 위안 ✅
  - macrotrends: 1,241억 위안
  - stockanalysis: 1,237억 위안
  - 오차: 0.3%
```

차이가 있는 경우의 예시:
```
순이익: 245억 위안 ⚠️ 데이터 차이 있음
  - macrotrends: 245억 위안 (GAAP)
  - stockanalysis: 278억 위안 (Non-GAAP)
  - 오차: 13.5% — 원인: 회계 기준 차이 (GAAP vs Non-GAAP)
```

---

## 흔한 차이 원인 (데이터 오류가 아닐 수 있음)

| 원인 | 설명 |
|------|------|
| GAAP vs Non-GAAP | 가장 흔한 원인. 특히 이익 계열 데이터 |
| 환율 환산 | 홍콩달러/위안/달러/원(KRW) 환산 시점이 서로 다름 |
| 회계연도 정의 | 역년(자연년) vs 회계연도 (예: 애플의 회계연도는 10월 종료) |
| 연결 기준 | 비지배지분(소수주주지분) 포함 여부 |
| 데이터 갱신 지연 | 일부 플랫폼이 최신 실적 보고서를 아직 반영하지 않음 |

---

## 특별 규칙

1. **비상장 회사** (미호요, 릴리스게임즈 등): 데이터 소스가 하나뿐인 경우 수치 앞에 `[추정]`을 표기하고, 교차 검증은 수행하지 않는다
2. **분기 데이터 vs 연간 데이터**: 교차 검증에는 연간 데이터를 우선 사용한다. 분기 데이터는 일부 소스에서 갱신이 늦을 수 있다
3. **원문 공시 우선**: 두 소스 모두 원문 실적 보고서(10-K/사업보고서/연차보고서 PDF)와 불일치하면 원문 공시를 기준으로 삼고, 해당 소스의 오류를 표기한다

---

## 빠른 색인

| 대상 | 주 소스 | 부 소스 |
|------|---------|---------|
| 핀둬둬(PDD) | macrotrends.net/stocks/charts/PDD | stockanalysis.com/stocks/pdd |
| 텐센트 | macrotrends.net/stocks/charts/TCEHY | aastocks (0700.HK) |
| 넷이즈 | macrotrends.net/stocks/charts/NTES | aastocks (9999.HK) |
| 싼치후위(三七互娱) | eastmoney.com (002555) | cninfo.com.cn |
| 지비트(吉比特) | eastmoney.com (603444) | cninfo.com.cn |
| 삼성전자 | finance.naver.com (005930) | stockanalysis.com/quote/krx/005930 |
| SK하이닉스 | finance.naver.com (000660) | stockanalysis.com/quote/krx/000660 |
| Nintendo | macrotrends.net/stocks/charts/NTDOY | stockanalysis.com/stocks/ntdoy |
| Capcom | macrotrends (CCOEY) | stockanalysis (CCOEY) |
