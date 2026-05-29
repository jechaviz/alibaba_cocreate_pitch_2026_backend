module alibaba_cocreate_pitch_2026

import math

pub fn (app App) evidence_export(product_id string) !EvidenceExport {
	products := app.selected_products(product_id)!
	economics := app.unit_economics_for(products)
	risks := app.risks_for(products)
	roi := app.roi_for(products)
	return EvidenceExport{
		config:    app.config
		summary:   evidence_summary(products, risks, roi)
		catalog:   products
		economics: economics
		risks:     risks
		roi:       roi
	}
}

fn evidence_summary(products []CatalogItem, risks []RiskAssessment, roi []ProductRoiExport) EvidenceSummary {
	mut total_risk := 0
	for risk in risks {
		total_risk += risk.score
	}
	mut top_candidate := ''
	mut best_base_profit := -99999999.0
	mut positive_base_cases := 0
	for product_roi in roi {
		for scenario in product_roi.scenarios {
			if scenario.name != 'base' {
				continue
			}
			if scenario.net_profit > 0 {
				positive_base_cases++
			}
			if scenario.net_profit > best_base_profit {
				best_base_profit = scenario.net_profit
				top_candidate = scenario.product_id
			}
		}
	}
	if products.len == 0 {
		best_base_profit = 0
	}
	average_risk := if risks.len == 0 {
		0
	} else {
		int(math.round(f64(total_risk) / f64(risks.len)))
	}
	return EvidenceSummary{
		product_count:        products.len
		top_candidate_id:     top_candidate
		average_risk_score:   average_risk
		best_base_net_profit: round2(best_base_profit)
		positive_base_cases:  positive_base_cases
	}
}
