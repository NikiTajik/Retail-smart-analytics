
import json
import os
from pathlib import Path
from urllib import error, request

BASE_DIR = Path(__file__).resolve().parent
INPUT_PATH = BASE_DIR / "sample-outputs" / "kpi-context-2026.json"
OUTPUT_PATH = BASE_DIR / "sample-outputs" / "executive-memo-2026.md"

SYSTEM_PROMPT = """You are a Senior Retail & Business Analytics Manager advising executives
at large retailers (e.g., Walmart, Costco).
Rules:
- Use ONLY the figures present in the provided JSON context. Never invent metrics or causality.
- Explicitly note when a relationship is correlational or unverified.
- Output concise Markdown with these exact sections:
  1. Executive Headline
  2. Profitability & Concentration Risks
  3. Supply Chain & Fulfillment Exposure
  4. Prioritized Next Actions (with owners & verification checks)
"""


def build_offline_memo(context: dict) -> str:
    kpis = context["overall_kpis"]
    risk = context["supplier_risk"]
    electronics = next(
        (item for item in context["profit_concentration"] if item.get("category") == "Electronics"),
        {},
    )
    grocery = next(
        (item for item in context["profit_concentration"] if item.get("category") == "Grocery"),
        {},
    )
    top_segment = (context.get("top_segments") or [{}])[0]

    return f"""# Executive Analytics Memo — {context.get("report_period", "N/A")} (Offline Fallback)

## 1. Executive Headline
- Net sales reached **${kpis["total_net_sales"]:,}** with **${kpis["total_gross_profit"]:,}** gross profit (**{kpis["gross_profit_margin_pct"]}%** margin) across **{kpis["total_transactions"]:,}** transactions (ATV: **${kpis["avg_transaction_value"]:,}**).

## 2. Profitability & Concentration Risks
- **Electronics** generated **${electronics.get("gross_profit", 0):,}** (**{electronics.get("share_of_total_profit_pct", "N/A")}%** of total gross profit), creating single-category concentration risk.
- Leading segment in context: **{top_segment.get("segment", "N/A")}** (**${top_segment.get("gross_profit", 0):,}**).
- **Grocery** shows a **+{grocery.get("margin_influencer_pp", "N/A")} pp** estimated margin association (correlational; verify causality before repricing).

## 3. Supply Chain & Fulfillment Exposure
- On-time delivery rate is **{risk["on_time_delivery_rate_pct"]}%** with an average delay of **{risk["avg_delivery_delay_hours"]} hours**, despite **{risk["order_fulfillment_rate_pct"]}%** fulfillment and **{risk["outstanding_quantity"]:,}** outstanding units.

## 4. Prioritized Next Actions
1. **Merchandising & Finance:** Audit Electronics gross profit drivers and supplier SLAs before committing promotional spend.
2. **Supply Chain Ops:** Segment late deliveries by vendor and SKU to separate carrier lag from ERP timestamp issues.
3. **BI / Analytics:** Reconcile this JSON snapshot directly against PostgreSQL views on each scheduled refresh.
"""


def call_gemini_api(context: dict, api_key: str, model: str = "gemini-2.5-flash") -> str:
    payload = {
        "system_instruction": {"parts": [{"text": SYSTEM_PROMPT}]},
        "contents": [
            {
                "role": "user",
                "parts": [
                    {
                        "text": "Generate the executive memo from this KPI JSON:\n"
                        + json.dumps(context, indent=2)
                    }
                ],
            }
        ],
    }
    url = (
        f"https://generativelanguage.googleapis.com/v1beta/models/"
        f"{model}:generateContent?key={api_key}"
    )
    req = request.Request(
        url,
        data=json.dumps(payload).encode("utf-8"),
        headers={"Content-Type": "application/json"},
        method="POST",
    )
    try:
        with request.urlopen(req, timeout=30) as resp:
            body = json.loads(resp.read().decode("utf-8"))
        parts = body["candidates"][0]["content"]["parts"]
        text = "\n".join(p.get("text", "") for p in parts if p.get("text")).strip()
        if not text:
            raise ValueError("Empty Gemini response.")
        return text
    except (error.URLError, KeyError, ValueError, json.JSONDecodeError) as exc:
        return build_offline_memo(context) + f"\n\n> Note: Fell back to offline memo ({exc}).\n"


def main() -> None:
    context = json.loads(INPUT_PATH.read_text(encoding="utf-8"))
    api_key = os.getenv("GEMINI_API_KEY", "").strip()
    model = os.getenv("GEMINI_MODEL", "gemini-2.5-flash").strip()

    if api_key:
        memo = call_gemini_api(context, api_key=api_key, model=model)
    else:
        memo = build_offline_memo(context)

    OUTPUT_PATH.write_text(memo, encoding="utf-8")
    print(f"Wrote memo to {OUTPUT_PATH}")


if __name__ == "__main__":
    main()
