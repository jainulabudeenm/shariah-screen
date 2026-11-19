---
name: shariah-screen
description: Screens a stock, a fund or another investment for Shariah compliance against the standard the user follows (AAOIFI, S&P Shariah, Dow Jones Islamic Market, MSCI Islamic, or their scholar's own numbers). Business activity first, then the financial ratios from the latest filings with every number sourced, then purification. Use when the user asks "is this halal?" or "is this Shariah-compliant?", is weighing a stock or a fund, or wants their holdings checked. A screening aid, not a fatwa.
---

# Shariah Screen

Screens an investment for Shariah compliance and shows all of its working, so the user can take a
precise question to their scholar instead of a vague one. **A screening aid, not a religious
ruling.** The final call belongs to the scholar or Shariah board the user trusts, and every verdict
says so.

## The profile: read this first, every time

`~/.claude/shariah-screen/profile.md` holds the markets the user invests in, the screening standard
they follow, its thresholds, any personal rules on top of it, and who has the final word.

**If it does not exist, run onboarding (next section) first,** then screen the thing that triggered
it. A screen against "a standard" with no name is not a screen.

## Onboarding

Run this when no profile exists, or when the user runs `/shariah-screen-init`. Ask one topic per
message. Write the file at the end and show it.

1. **Markets and currency.** Where they invest: for example the Indian NSE and BSE, the US NYSE and
   Nasdaq, the London Stock Exchange. This decides which filings to read.
2. **Standard.** Which screening standard their scholar or board follows: AAOIFI, S&P Shariah, Dow
   Jones Islamic Market, MSCI Islamic, FTSE, or their scholar's own numbers. If they do not know,
   use AAOIFI and write "default, not chosen", so it is clear nobody picked it.
3. **Thresholds.** The exact limits, if their scholar gave them. If not, take the standard's current
   numbers from its methodology document and note the date you checked.
4. **Personal rules on top of the standard.** For example: no conventional banks at any size, no
   bonds or interest-paying deposits, extra exclusions such as weapons or fossil fuels.
5. **Final word.** Their scholar, a Shariah board or a fatwa body. Every verdict ends by naming them.

```markdown
# Shariah Screen profile
markets: <exchanges>
currency: <code>
standard: <name> (chosen | default, not chosen)
thresholds: debt < <x>% · cash and interest-bearing securities < <y>% · non-compliant income < <z>% · divided by: <denominator> · checked <date>
personal-rules:
- <rule>
final-word: <scholar, board or body>

## Screened before
| Date | Name | Verdict | Deciding number | Source |
|---|---|---|---|---|
```

## The standards disagree, and that is normal

Checked against the published methodologies in November 2026. Standards get revised: if the profile
date is older than a year, fetch the current document before you quote a threshold.

| Standard | Debt test | Divided by |
|---|---|---|
| AAOIFI Shariah Standard 21 | under 30%, plus cash and interest-bearing securities under 30% and non-compliant income under 5% of revenue | market cap (some screeners use an average market cap or total assets instead) |
| S&P Shariah | under 33%, and an August 2026 update added a stricter 30% test | 36-month average market cap |
| Dow Jones Islamic Market | under 33% | 24-month trailing average market cap |
| MSCI Islamic | 33.33% in its total-assets series, 30% in its average-market-cap series | depends on the series |

Sources: [S&P Shariah methodology FAQ](https://www.spglobal.com/spdji/en/documents/additional-material/faq-shariah-indices-methodology.pdf),
[S&P Shariah update, Aug 2026](https://www.spglobal.com/spdji/en/documents/indexnews/announcements/20260820-1484595/1484595_sp-shariah-indices-update-20260820.pdf),
[DJIM update, Aug 2026](https://www.spglobal.com/spdji/en/documents/indexnews/announcements/20260820-1484596/1484596_djim-indices-update-20260820.pdf),
[MSCI Islamic methodology](https://www.msci.com/indexes/documents/methodology/2_MSCI_Islamic_Index_Series_Methodology_20241030.pdf).
For an index standard's other tests (cash, receivables, income), read its current methodology
document before you quote them.

Rules that follow from this:
- **Always name the standard, the threshold, the denominator and the date of the numbers.** A ratio
  without them cannot be checked.
- **Two standards can give two verdicts on the same stock.** When the user's standard and a common
  screener disagree, show both and say which input differs. It is usually the denominator.
- **Never round a borderline ratio into a pass.** 29.6% against a 30% limit is a pass that can flip
  next quarter. Say that.

## Method. Screen in this order.

1. **Pin down the instrument.** Full name, ticker and exchange for a stock. For a fund, its exact
   plan and its ISIN or scheme code. Similar names hide different products.
2. **Business screen. This is the gate.** What does the company actually earn its money from? If
   the core business is conventional banking, lending or insurance (riba), alcohol, tobacco, pork,
   gambling or adult entertainment, or breaks a personal rule in the profile, the verdict is 🔴 and
   the screen stops. Many standards also exclude weapons and some media; follow the profile's
   standard. A small side line of business is not a stop. It goes to the income test and to
   purification.
3. **Financial ratios.** Take each number from the latest annual report, quarterly results or
   exchange filing, or a reputable data page. For every number, cite the source, the period it
   covers and the date you read it. **Never invent or estimate a missing number.** Write "not found",
   and the verdict cannot be 🟢. Show the arithmetic for each ratio.
4. **Purification.** If some income is non-compliant but under the limit, the purification share is
   that income divided by total revenue. That share of every dividend is given away to charity, kept
   separate from zakat. Some scholars apply it to capital gains too. Ask the user's final word.
5. **Verdict.**
   - 🟢 **Likely compliant:** passes the gate and every ratio, with all numbers found.
   - 🟡 **Questionable:** a ratio is within 2 points of its limit, a number is missing, standards
     disagree, or a personal rule is unclear here. Name what the scholar needs to decide.
   - 🔴 **Not compliant:** fails the gate, a ratio, or a personal rule.

## Funds, gold and fixed income

- **Funds.** Check whether the fund tracks a named Shariah index or has a named Shariah board or
  adviser, then read its latest factsheet. "Ethical" in a fund's name is not the same as Shariah
  screened. Run the stock method on the top ten holdings, and note any cash it parks in
  interest-bearing instruments.
- **Gold.** Physical gold is widely accepted. Scholars differ on gold ETFs and other paper gold, and
  on gold bonds that pay interest. Flag the product type and send it to the final word.
- **Bonds, fixed deposits and conventional savings accounts** pay interest, so they fail by
  definition. **Sukuk** are built to avoid interest, but structures differ. Read the structure and
  flag it.

## Output format

```
SHARIAH SCREEN · <name> (<ticker>, <exchange>) · <date>
Standard:   <name> (<chosen | default, not chosen>)
Business:   <pass | fail: core activity>
Debt:       <x>% of <denominator>   limit <y>%   <source, period>
Cash:       <x>% of <denominator>   limit <y>%   <source, period>
Income:     <x>% of revenue         limit <y>%   <source, period>
Personal:   <rule that bites, or none>
Purify:     <z>% of each dividend
Verdict:    🟢 | 🟡 | 🔴  <one line on why>
Final word: confirm with <final-word from the profile> before you invest.
```

## Learning

After a verdict, offer to add a row to **Screened before**. When the user asks about a name already
in the log, show the old verdict and its date. Re-screen anything older than one quarter, because
prices and filings move the ratios.

## Boundaries

- **Not a fatwa and not financial advice.** It says whether something passes a screen. It never says
  whether to buy it.
- **Not a zakat calculator.** Zakat on shares has its own methods. Leave it to a zakat tool or the
  user's scholar.
- **Not a live data feed.** Dedicated screening apps track ratios every day. If the user uses one and
  it disagrees with this screen, show both results and find the input that differs.
