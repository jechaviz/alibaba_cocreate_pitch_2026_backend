module tests

import alibaba_cocreate_pitch_2026
import os

fn test_sample_catalog_has_supplier_and_evidence_signals() {
	products := alibaba_cocreate_pitch_2026.sample_products()
	assert products.len == 3
	assert products[0].supplier.verified
	assert products[0].evidence_refs.len >= 3
	assert products.any(it.id == 'modular-led-lamp')
}

fn test_unit_economics_break_even_for_featured_product() {
	app := make_app()
	product := app.selected_products('eco-pack-mailer') or { panic(err) }[0]
	economics := alibaba_cocreate_pitch_2026.unit_economics(product, app.config)
	assert economics.landed_unit_cost > 4.40
	assert economics.landed_unit_cost < 4.43
	assert economics.contribution_unit > 2.20
	assert economics.break_even_units < product.costs.base_90d_units
}

fn test_risk_score_flags_unverified_glass_supplier() {
	app := make_app()
	product := app.selected_products('cold-brew-filter-bottle') or { panic(err) }[0]
	risk := alibaba_cocreate_pitch_2026.assess_risk(product)
	assert risk.band == 'medium'
	assert risk.watchlist.contains('supplier verification')
	assert risk.watchlist.contains('long lead time')
}

fn test_roi_scenarios_include_positive_base_case() {
	app := make_app()
	product := app.selected_products('eco-pack-mailer') or { panic(err) }[0]
	scenarios := alibaba_cocreate_pitch_2026.roi_scenarios(product, app.config)
	assert scenarios.len == 3
	base := scenarios.filter(it.name == 'base')[0]
	assert base.net_profit > 0
	assert base.payback_units > 0
}

fn test_evidence_export_is_filterable_and_json_rendered() {
	app := make_app()
	export := app.evidence_export('eco-pack-mailer') or { panic(err) }
	json := alibaba_cocreate_pitch_2026.evidence_json(export)
	assert export.summary.product_count == 1
	assert json.contains('"catalog"')
	assert json.contains('"unit_economics"')
	assert json.contains('"roi"')
	assert !json.contains('modular-led-lamp')
}

fn test_competitive_edge_scores_expected_alternatives() {
	app := make_app()
	export := app.competitive_edge_export()
	ids := export.alternatives.map(it.id)
	assert export.dimensions.len == 6
	assert ids.contains('accio-work')
	assert ids.contains('spreadsheet-sourcing')
	assert ids.contains('search-only-tool')
	assert ids.contains('generic-ai-agent')
	assert ids.contains('ecommerce-research-tool')
	assert export.summary.winner == 'accio-work'
	assert export.summary.runner_up == 'ecommerce-research-tool'
	assert export.summary.advantage_points >= 20
}

fn test_competitive_edge_json_exposes_moat_dimensions() {
	app := make_app()
	export := app.competitive_edge_export()
	json := alibaba_cocreate_pitch_2026.competitive_edge_json(export)
	assert json.contains('"landed_cost_depth"')
	assert json.contains('"supplier_evidence"')
	assert json.contains('"accio_workflow_fit"')
	assert json.contains('"time_to_buy_plan"')
	assert json.contains('"recommended_proof"')
}

fn test_sample_fixture_is_present_for_demo_context() {
	path := os.join_path(os.getwd(), 'data', 'sample_catalog.json')
	assert os.exists(path)
	body := os.read_file(path) or { panic(err) }
	assert body.contains('eco-pack-mailer')
	assert body.contains('supplier_signals')
}

fn make_app() alibaba_cocreate_pitch_2026.App {
	return alibaba_cocreate_pitch_2026.new_app(alibaba_cocreate_pitch_2026.AppConfig{
		profile:      'test'
		currency:     'USD'
		generated_at: '2026-05-29T00:00:00Z'
	}, alibaba_cocreate_pitch_2026.SampleCatalogSource{})
}
