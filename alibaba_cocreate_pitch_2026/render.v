module alibaba_cocreate_pitch_2026

pub fn catalog_json(products []CatalogItem) string {
	return products_json(products, 0) + '\n'
}

pub fn economics_json(items []UnitEconomics) string {
	return economics_array_json(items, 0) + '\n'
}

pub fn risks_json(items []RiskAssessment) string {
	return risks_array_json(items, 0) + '\n'
}

pub fn roi_export_json(items []ProductRoiExport) string {
	return roi_export_array_json(items, 0) + '\n'
}

pub fn evidence_json(export EvidenceExport) string {
	mut lines := []string{}
	lines << '{'
	lines << named_value(1, 'profile', q(export.config.profile), true)
	lines << named_value(1, 'currency', q(export.config.currency), true)
	lines << named_value(1, 'generated_at', q(export.config.generated_at), true)
	lines << named_value(1, 'summary', summary_json(export.summary, 1), true)
	lines << named_value(1, 'catalog', products_json(export.catalog, 1), true)
	lines << named_value(1, 'unit_economics', economics_array_json(export.economics, 1), true)
	lines << named_value(1, 'risk', risks_array_json(export.risks, 1), true)
	lines << named_value(1, 'roi', roi_export_array_json(export.roi, 1), false)
	lines << '}'
	return lines.join('\n') + '\n'
}

fn products_json(products []CatalogItem, level int) string {
	if products.len == 0 {
		return '[]'
	}
	mut lines := ['[']
	for i, product in products {
		lines << with_optional_comma(product_json(product, level + 1), i < products.len - 1)
	}
	lines << indent(level) + ']'
	return lines.join('\n')
}

fn product_json(product CatalogItem, level int) string {
	mut lines := []string{}
	lines << indent(level) + '{'
	lines << named_value(level + 1, 'id', q(product.id), true)
	lines << named_value(level + 1, 'name', q(product.name), true)
	lines << named_value(level + 1, 'category', q(product.category), true)
	lines << named_value(level + 1, 'customer_need', q(product.customer_need), true)
	lines << named_value(level + 1, 'supplier', supplier_json(product.supplier, level + 1), true)
	lines << named_value(level + 1, 'demand', demand_json(product.demand, level + 1), true)
	lines << named_value(level + 1, 'costs', cost_json(product.costs, level + 1), true)
	lines << named_value(level + 1, 'evidence_refs', string_array_json(product.evidence_refs,

		level + 1), false)
	lines << indent(level) + '}'
	return lines.join('\n')
}

fn supplier_json(s SupplierSignal, level int) string {
	mut lines := ['{']
	lines << named_value(level + 1, 'id', q(s.id), true)
	lines << named_value(level + 1, 'name', q(s.name), true)
	lines << named_value(level + 1, 'country', q(s.country), true)
	lines << named_value(level + 1, 'verified', bool_json(s.verified), true)
	lines << named_value(level + 1, 'years_exporting', s.years_exporting.str(), true)
	lines << named_value(level + 1, 'on_time_pct', num(s.on_time_pct), true)
	lines << named_value(level + 1, 'defect_pct', num(s.defect_pct), true)
	lines << named_value(level + 1, 'response_hours', num(s.response_hours), true)
	lines << named_value(level + 1, 'compliance_score', s.compliance_score.str(), true)
	lines << named_value(level + 1, 'capacity_units', s.capacity_units.str(), true)
	lines << named_value(level + 1, 'lead_time_days', s.lead_time_days.str(), true)
	lines << named_value(level + 1, 'moq', s.moq.str(), false)
	lines << indent(level) + '}'
	return lines.join('\n')
}

fn demand_json(d DemandSignal, level int) string {
	mut lines := ['{']
	lines << named_value(level + 1, 'search_trend', d.search_trend.str(), true)
	lines << named_value(level + 1, 'reorder_intent', d.reorder_intent.str(), true)
	lines << named_value(level + 1, 'price_fit', d.price_fit.str(), true)
	lines << named_value(level + 1, 'competition_level', d.competition_level.str(), true)
	lines << named_value(level + 1, 'seasonality', q(d.seasonality), true)
	lines << named_value(level + 1, 'signal_note', q(d.signal_note), false)
	lines << indent(level) + '}'
	return lines.join('\n')
}

fn cost_json(c CostModel, level int) string {
	mut lines := ['{']
	lines << named_value(level + 1, 'factory_unit', num(c.factory_unit), true)
	lines << named_value(level + 1, 'packaging_unit', num(c.packaging_unit), true)
	lines << named_value(level + 1, 'freight_total', num(c.freight_total), true)
	lines << named_value(level + 1, 'order_units', c.order_units.str(), true)
	lines << named_value(level + 1, 'tariff_rate', num(c.tariff_rate), true)
	lines << named_value(level + 1, 'payment_fee_rate', num(c.payment_fee_rate), true)
	lines << named_value(level + 1, 'inspection_total', num(c.inspection_total), true)
	lines << named_value(level + 1, 'marketplace_fee_rate', num(c.marketplace_fee_rate), true)
	lines << named_value(level + 1, 'fulfillment_unit', num(c.fulfillment_unit), true)
	lines << named_value(level + 1, 'target_price', num(c.target_price), true)
	lines << named_value(level + 1, 'launch_fixed', num(c.launch_fixed), true)
	lines << named_value(level + 1, 'base_90d_units', c.base_90d_units.str(), false)
	lines << indent(level) + '}'
	return lines.join('\n')
}

fn economics_array_json(items []UnitEconomics, level int) string {
	if items.len == 0 {
		return '[]'
	}
	mut lines := ['[']
	for i, item in items {
		lines << with_optional_comma(unit_economics_json(item, level + 1), i < items.len - 1)
	}
	lines << indent(level) + ']'
	return lines.join('\n')
}

fn unit_economics_json(e UnitEconomics, level int) string {
	mut lines := []string{}
	lines << indent(level) + '{'
	lines << named_value(level + 1, 'product_id', q(e.product_id), true)
	lines << named_value(level + 1, 'currency', q(e.currency), true)
	lines << named_value(level + 1, 'order_units', e.order_units.str(), true)
	lines << named_value(level + 1, 'factory_unit', num(e.factory_unit), true)
	lines << named_value(level + 1, 'freight_unit', num(e.freight_unit), true)
	lines << named_value(level + 1, 'tariff_unit', num(e.tariff_unit), true)
	lines << named_value(level + 1, 'payment_fee_unit', num(e.payment_fee_unit), true)
	lines << named_value(level + 1, 'inspection_unit', num(e.inspection_unit), true)
	lines << named_value(level + 1, 'landed_unit_cost', num(e.landed_unit_cost), true)
	lines << named_value(level + 1, 'target_price', num(e.target_price), true)
	lines << named_value(level + 1, 'gross_margin_unit', num(e.gross_margin_unit), true)
	lines << named_value(level + 1, 'gross_margin_pct', num(e.gross_margin_pct), true)
	lines << named_value(level + 1, 'contribution_unit', num(e.contribution_unit), true)
	lines << named_value(level + 1, 'break_even_units', e.break_even_units.str(), true)
	lines << named_value(level + 1, 'inventory_cash_need', num(e.inventory_cash_need), true)
	lines << named_value(level + 1, 'notes', string_array_json(e.notes, level + 1), false)
	lines << indent(level) + '}'
	return lines.join('\n')
}

fn risks_array_json(items []RiskAssessment, level int) string {
	if items.len == 0 {
		return '[]'
	}
	mut lines := ['[']
	for i, item in items {
		lines << with_optional_comma(risk_json(item, level + 1), i < items.len - 1)
	}
	lines << indent(level) + ']'
	return lines.join('\n')
}

fn risk_json(r RiskAssessment, level int) string {
	mut lines := []string{}
	lines << indent(level) + '{'
	lines << named_value(level + 1, 'product_id', q(r.product_id), true)
	lines << named_value(level + 1, 'score', r.score.str(), true)
	lines << named_value(level + 1, 'band', q(r.band), true)
	lines << named_value(level + 1, 'recommendation', q(r.recommendation), true)
	lines << named_value(level + 1, 'factors', risk_factors_json(r.factors, level + 1), true)
	lines << named_value(level + 1, 'watchlist', string_array_json(r.watchlist, level + 1), false)
	lines << indent(level) + '}'
	return lines.join('\n')
}

fn risk_factors_json(items []RiskFactor, level int) string {
	if items.len == 0 {
		return '[]'
	}
	mut lines := ['[']
	for i, item in items {
		lines << with_optional_comma(risk_factor_json(item, level + 1), i < items.len - 1)
	}
	lines << indent(level) + ']'
	return lines.join('\n')
}

fn risk_factor_json(f RiskFactor, level int) string {
	mut lines := []string{}
	lines << indent(level) + '{'
	lines << named_value(level + 1, 'name', q(f.name), true)
	lines << named_value(level + 1, 'score', num(f.score), true)
	lines << named_value(level + 1, 'weight', num(f.weight), true)
	lines << named_value(level + 1, 'reason', q(f.reason), false)
	lines << indent(level) + '}'
	return lines.join('\n')
}

fn roi_export_array_json(items []ProductRoiExport, level int) string {
	if items.len == 0 {
		return '[]'
	}
	mut lines := ['[']
	for i, item in items {
		lines << with_optional_comma(product_roi_json(item, level + 1), i < items.len - 1)
	}
	lines << indent(level) + ']'
	return lines.join('\n')
}

fn product_roi_json(item ProductRoiExport, level int) string {
	mut lines := []string{}
	lines << indent(level) + '{'
	lines << named_value(level + 1, 'product_id', q(item.product_id), true)
	lines << named_value(level + 1, 'scenarios', roi_scenarios_json(item.scenarios, level + 1),
		false)
	lines << indent(level) + '}'
	return lines.join('\n')
}

fn roi_scenarios_json(items []RoiScenario, level int) string {
	if items.len == 0 {
		return '[]'
	}
	mut lines := ['[']
	for i, item in items {
		lines << with_optional_comma(roi_scenario_json(item, level + 1), i < items.len - 1)
	}
	lines << indent(level) + ']'
	return lines.join('\n')
}

fn roi_scenario_json(s RoiScenario, level int) string {
	mut lines := []string{}
	lines << indent(level) + '{'
	lines << named_value(level + 1, 'product_id', q(s.product_id), true)
	lines << named_value(level + 1, 'name', q(s.name), true)
	lines << named_value(level + 1, 'expected_units', s.expected_units.str(), true)
	lines << named_value(level + 1, 'price', num(s.price), true)
	lines << named_value(level + 1, 'revenue', num(s.revenue), true)
	lines << named_value(level + 1, 'variable_profit', num(s.variable_profit), true)
	lines << named_value(level + 1, 'ad_spend', num(s.ad_spend), true)
	lines << named_value(level + 1, 'net_profit', num(s.net_profit), true)
	lines << named_value(level + 1, 'roi_pct', num(s.roi_pct), true)
	lines << named_value(level + 1, 'payback_units', s.payback_units.str(), false)
	lines << indent(level) + '}'
	return lines.join('\n')
}

fn summary_json(s EvidenceSummary, level int) string {
	mut lines := ['{']
	lines << named_value(level + 1, 'product_count', s.product_count.str(), true)
	lines << named_value(level + 1, 'top_candidate_id', q(s.top_candidate_id), true)
	lines << named_value(level + 1, 'average_risk_score', s.average_risk_score.str(), true)
	lines << named_value(level + 1, 'best_base_net_profit', num(s.best_base_net_profit), true)
	lines << named_value(level + 1, 'positive_base_cases', s.positive_base_cases.str(), false)
	lines << indent(level) + '}'
	return lines.join('\n')
}

fn string_array_json(values []string, level int) string {
	if values.len == 0 {
		return '[]'
	}
	mut lines := ['[']
	for i, value in values {
		comma := if i < values.len - 1 { ',' } else { '' }
		lines << indent(level + 1) + q(value) + comma
	}
	lines << indent(level) + ']'
	return lines.join('\n')
}

fn named_value(level int, key string, value string, comma bool) string {
	suffix := if comma { ',' } else { '' }
	if !value.contains('\n') {
		return indent(level) + q(key) + ': ' + value + suffix
	}
	parts := value.split_into_lines()
	mut lines := []string{}
	lines << indent(level) + q(key) + ': ' + parts[0]
	for part in parts[1..] {
		lines << part
	}
	lines[lines.len - 1] = lines[lines.len - 1] + suffix
	return lines.join('\n')
}

fn with_optional_comma(value string, comma bool) string {
	if !comma {
		return value
	}
	mut lines := value.split_into_lines()
	lines[lines.len - 1] = lines[lines.len - 1] + ','
	return lines.join('\n')
}

fn indent(level int) string {
	return '  '.repeat(level)
}

fn q(value string) string {
	return '"' + json_escape(value) + '"'
}

fn json_escape(value string) string {
	return value.replace('\\', '\\\\').replace('"', '\\"').replace('\n', '\\n').replace('\r', '\\r').replace('\t',
		'\\t')
}

fn bool_json(value bool) string {
	return if value { 'true' } else { 'false' }
}

fn num(value f64) string {
	return value.str()
}
