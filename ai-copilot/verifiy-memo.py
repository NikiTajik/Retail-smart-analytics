
import json
import re
from pathlib import Path

BASE_DIR = Path(__file__).resolve().parent
CONTEXT_PATH = BASE_DIR / "sample-outputs" / "kpi-context-2026.json"
MEMO_PATH = BASE_DIR / "sample-outputs" / "executive-memo-2026.md"


def main() -> None:
    context = json.loads(CONTEXT_PATH.read_text(encoding="utf-8"))
    memo_text = MEMO_PATH.read_text(encoding="utf-8")
    normalized_memo = re.sub(r"[,\s]", "", memo_text)

    expected_values = [
        context["overall_kpis"]["total_net_sales"],
        context["overall_kpis"]["total_gross_profit"],
        context["overall_kpis"]["gross_profit_margin_pct"],
        context["supplier_risk"]["on_time_delivery_rate_pct"],
        context["supplier_risk"]["avg_delivery_delay_hours"],
    ]

    missing = [v for v in expected_values if str(v) not in normalized_memo]
    if missing:
        raise AssertionError(f"Missing reconciled KPI values in memo: {missing}")

    print("OK: All core KPI values in the executive memo reconcile with JSON.")


if __name__ == "__main__":
    main()
