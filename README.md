# Shariah Screen

A Claude skill that screens a stock, a fund or another investment for Shariah compliance, against
the standard you or your scholar actually follow, and shows every number it used.

Most halal screeners give you a green or a red badge. That is fine until two of them disagree on the
same stock, which happens often, because the standards use different limits and divide by different
things. This skill names the standard, the limit, the denominator and the filing behind every ratio,
so you can see why a stock passed and take a precise question to your scholar when it is close.

**A screening aid, not a fatwa.** Every verdict ends by naming the scholar or board you told it has
the final word.

## Install

In Claude Code, as a plugin:

```
/plugin marketplace add jainulabudeenm/shariah-screen
/plugin install shariah-screen
```

From npm, which also covers Claude.ai and anywhere outside Claude Code:

```
npx shariah-screen
```

## Use

```
> is Example Software Ltd halal?
> screen this fund for me, here is the factsheet
> check my holdings, here is the list
```

First run asks five short questions: the markets you invest in, the standard you follow, its exact
limits if your scholar gave you any, your own rules on top of it, and who has the final word.

## How it screens

1. **The business.** If the core business is interest-based banking or insurance, alcohol, tobacco,
   pork, gambling or adult entertainment, or breaks one of your own rules, it stops there.
2. **The ratios.** Debt, cash and interest-bearing securities, and non-compliant income, each taken
   from the latest filing with the source and period written next to it. A number it cannot find is
   marked "not found", and the verdict cannot be green.
3. **Purification.** The share of each dividend to give away when a small part of the income is not
   compliant.
4. **The verdict.** Green, yellow or red, with one line on why. Yellow means a ratio is close to its
   limit, a number is missing, or the standards disagree, and it tells you what to ask your scholar.

## The standards

It knows AAOIFI, S&P Shariah, Dow Jones Islamic Market and MSCI Islamic, checked against their
published methodologies in November 2026. They differ: AAOIFI caps debt at 30% of market cap, while
S&P and Dow Jones use 33% of an average market cap taken over 36 and 24 months, and S&P added a
stricter 30% test in August 2026. The table and the source links are in the skill. If your scholar
uses other numbers, give it those.

## The profile

`~/.claude/shariah-screen/profile.md`, in your home directory. It holds your standard, your rules and
a log of what you have screened, so a stock you checked last quarter shows its old verdict and gets
re-checked. See `profile.example.md` for the shape. Run `/shariah-screen-init` to change it.

## Not for

Buy or sell calls, zakat calculations, or a live daily feed. Dedicated screening apps track ratios
every day. Use this to understand a verdict, check one, or screen something they do not cover.

## License

MIT
