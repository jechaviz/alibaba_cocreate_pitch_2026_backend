module alibaba_cocreate_pitch_2026

import math

struct ScenarioAssumption {
	name              string
	demand_multiplier f64
	price_multiplier  f64
	ad_spend          f64
}

pub fn (app App) roi_for(products []CatalogItem) []ProductRoiExport {
	mut out := []ProductRoiExport{}
	for product in products {
		out << ProductRoiExport{
			product_id: product.id
			scenarios:  roi_scenarios(product, app.config)
		}
	}
	return out
}

pub fn roi_scenarios(product CatalogItem, config AppConfig) []RoiScenario {
	_ = config
	economics := unit_economics(product, AppConfig{
		currency: 'USD'
	})
	assumptions := [
		ScenarioAssumption{
			name:              'conservative'
			demand_multiplier: 0.65
			price_multiplier:  0.96
			ad_spend:          600.0
		},
		ScenarioAssumption{
			name:              'base'
			demand_multiplier: 1.00
			price_multiplier:  1.00
			ad_spend:          400.0
		},
		ScenarioAssumption{
			name:              'aggressive'
			demand_multiplier: 1.35
			price_multiplier:  1.04
			ad_spend:          1200.0
		},
	]
	return assumptions.map(roi_scenario(product, economics, it))
}

fn roi_scenario(product CatalogItem, economics UnitEconomics, assumption ScenarioAssumption) RoiScenario {
	price := product.costs.target_price * assumption.price_multiplier
	expected_units := int(math.round(f64(product.costs.base_90d_units) * assumption.demand_multiplier))
	marketplace_fee := price * product.costs.marketplace_fee_rate
	contribution := price - economics.landed_unit_cost - marketplace_fee -
		product.costs.fulfillment_unit
	revenue := price * f64(expected_units)
	variable_profit := contribution * f64(expected_units)
	net_profit := variable_profit - product.costs.launch_fixed - assumption.ad_spend
	cash_base := economics.inventory_cash_need + assumption.ad_spend
	roi_pct := if cash_base <= 0 { 0.0 } else { net_profit / cash_base * 100.0 }
	payback_units := if contribution > 0 {
		int(math.ceil((product.costs.launch_fixed + assumption.ad_spend) / contribution))
	} else {
		0
	}
	return RoiScenario{
		product_id:      product.id
		name:            assumption.name
		expected_units:  expected_units
		price:           round2(price)
		revenue:         round2(revenue)
		variable_profit: round2(variable_profit)
		ad_spend:        round2(assumption.ad_spend)
		net_profit:      round2(net_profit)
		roi_pct:         round2(roi_pct)
		payback_units:   payback_units
	}
}
