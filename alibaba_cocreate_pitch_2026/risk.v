module alibaba_cocreate_pitch_2026

import math

pub fn (app App) risks_for(products []CatalogItem) []RiskAssessment {
	_ = app
	return products.map(assess_risk(it))
}

pub fn assess_risk(product CatalogItem) RiskAssessment {
	factors := [
		RiskFactor{
			name:   'supplier_reliability'
			score:  clamp(100.0 - product.supplier.on_time_pct, 0.0, 100.0)
			weight: 0.30
			reason: '${product.supplier.on_time_pct}% on-time signal'
		},
		RiskFactor{
			name:   'quality'
			score:  clamp(product.supplier.defect_pct * 12.0, 0.0, 100.0)
			weight: 0.25
			reason: '${product.supplier.defect_pct}% defect signal'
		},
		RiskFactor{
			name:   'compliance'
			score:  clamp(100.0 - f64(product.supplier.compliance_score), 0.0, 100.0)
			weight: 0.20
			reason: '${product.supplier.compliance_score}/100 compliance precheck'
		},
		RiskFactor{
			name:   'logistics'
			score:  clamp(f64(product.supplier.lead_time_days - 10) * 2.0, 0.0, 100.0)
			weight: 0.15
			reason: '${product.supplier.lead_time_days} day quoted lead time'
		},
		RiskFactor{
			name:   'demand_volatility'
			score:  clamp(100.0 - f64(product.demand.search_trend), 0.0, 100.0)
			weight: 0.10
			reason: '${product.demand.search_trend}/100 demand trend'
		},
	]
	score := weighted_score(factors)
	band := risk_band(score)
	return RiskAssessment{
		product_id:     product.id
		score:          int(math.round(score))
		band:           band
		recommendation: risk_recommendation(band)
		factors:        factors.map(RiskFactor{
			...it
			score: round2(it.score)
		})
		watchlist:      watchlist(product, score)
	}
}

fn weighted_score(factors []RiskFactor) f64 {
	mut total := 0.0
	mut weights := 0.0
	for factor in factors {
		total += factor.score * factor.weight
		weights += factor.weight
	}
	if weights == 0 {
		return 0
	}
	return total / weights
}

fn risk_band(score f64) string {
	if score < 25.0 {
		return 'low'
	}
	if score < 50.0 {
		return 'medium'
	}
	return 'high'
}

fn risk_recommendation(band string) string {
	match band {
		'low' { return 'approve for pilot PO with standard inspection' }
		'medium' { return 'run supplier QA call and capped pilot before scaling' }
		else { return 'block scaling until alternate supplier or stronger controls exist' }
	}
}

fn watchlist(product CatalogItem, score f64) []string {
	mut items := []string{}
	if !product.supplier.verified {
		items << 'supplier verification'
	}
	if product.supplier.defect_pct >= 3.0 {
		items << 'quality escape rate'
	}
	if product.supplier.lead_time_days >= 35 {
		items << 'long lead time'
	}
	if product.demand.competition_level >= 60 {
		items << 'competitive listing density'
	}
	if score >= 50.0 {
		items << 'overall risk gate'
	}
	return items
}

fn clamp(value f64, min f64, max f64) f64 {
	if value < min {
		return min
	}
	if value > max {
		return max
	}
	return value
}
