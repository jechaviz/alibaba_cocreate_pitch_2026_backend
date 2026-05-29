module alibaba_cocreate_pitch_2026

import math

pub fn (app App) unit_economics_for(products []CatalogItem) []UnitEconomics {
	return products.map(unit_economics(it, app.config))
}

pub fn unit_economics(product CatalogItem, config AppConfig) UnitEconomics {
	costs := product.costs
	units := positive_units(costs.order_units)
	freight_unit := costs.freight_total / f64(units)
	tariff_unit := costs.factory_unit * costs.tariff_rate
	payment_fee_unit := costs.factory_unit * costs.payment_fee_rate
	inspection_unit := costs.inspection_total / f64(units)
	landed := costs.factory_unit + costs.packaging_unit + freight_unit + tariff_unit +
		payment_fee_unit + inspection_unit
	gross_margin := costs.target_price - landed
	marketplace_fee := costs.target_price * costs.marketplace_fee_rate
	contribution := gross_margin - marketplace_fee - costs.fulfillment_unit
	break_even := if contribution > 0 {
		int(math.ceil(costs.launch_fixed / contribution))
	} else {
		0
	}
	return UnitEconomics{
		product_id:          product.id
		currency:            config.currency
		order_units:         units
		factory_unit:        round2(costs.factory_unit)
		freight_unit:        round2(freight_unit)
		tariff_unit:         round2(tariff_unit)
		payment_fee_unit:    round2(payment_fee_unit)
		inspection_unit:     round2(inspection_unit)
		landed_unit_cost:    round2(landed)
		target_price:        round2(costs.target_price)
		gross_margin_unit:   round2(gross_margin)
		gross_margin_pct:    round2(percent(gross_margin, costs.target_price))
		contribution_unit:   round2(contribution)
		break_even_units:    break_even
		inventory_cash_need: round2(landed * f64(units) + costs.launch_fixed)
		notes:               economics_notes(product, contribution, break_even)
	}
}

fn economics_notes(product CatalogItem, contribution f64, break_even int) []string {
	mut notes := []string{}
	if contribution <= 0 {
		notes << 'Contribution is non-positive; renegotiate factory, freight, or sell price.'
	} else if break_even > product.costs.base_90d_units {
		notes << 'Break-even exceeds base 90-day demand; test with smaller PO or higher price.'
	} else {
		notes << 'Base 90-day demand clears break-even with current assumptions.'
	}
	if product.costs.freight_total / f64(positive_units(product.costs.order_units)) > 2.0 {
		notes << 'Freight is a material cost lever; quote ocean and consolidated air options.'
	}
	return notes
}

fn positive_units(value int) int {
	return if value <= 0 { 1 } else { value }
}

fn percent(numerator f64, denominator f64) f64 {
	if denominator == 0 {
		return 0
	}
	return numerator / denominator * 100.0
}

fn round2(value f64) f64 {
	return math.round(value * 100.0) / 100.0
}
