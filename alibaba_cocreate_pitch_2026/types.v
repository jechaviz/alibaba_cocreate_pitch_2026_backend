module alibaba_cocreate_pitch_2026

pub struct AppConfig {
pub:
	profile      string
	currency     string
	generated_at string
}

pub interface CatalogSource {
	products() []CatalogItem
}

pub struct SampleCatalogSource {}

pub fn (source SampleCatalogSource) products() []CatalogItem {
	_ = source
	return sample_products()
}

pub struct App {
pub:
	config AppConfig
	source CatalogSource
}

pub fn new_app(config AppConfig, source CatalogSource) App {
	return App{
		config: config
		source: source
	}
}

pub fn (app App) products() []CatalogItem {
	return app.source.products()
}

pub fn (app App) selected_products(product_id string) ![]CatalogItem {
	if product_id == '' {
		return app.products()
	}
	for product in app.products() {
		if product.id == product_id {
			return [product]
		}
	}
	return error('unknown product `${product_id}`')
}

pub struct CatalogItem {
pub:
	id            string
	name          string
	category      string
	customer_need string
	supplier      SupplierSignal
	demand        DemandSignal
	costs         CostModel
	evidence_refs []string
}

pub struct SupplierSignal {
pub:
	id               string
	name             string
	country          string
	verified         bool
	years_exporting  int
	on_time_pct      f64
	defect_pct       f64
	response_hours   f64
	compliance_score int
	capacity_units   int
	lead_time_days   int
	moq              int
}

pub struct DemandSignal {
pub:
	search_trend      int
	reorder_intent    int
	price_fit         int
	competition_level int
	seasonality       string
	signal_note       string
}

pub struct CostModel {
pub:
	factory_unit         f64
	packaging_unit       f64
	freight_total        f64
	order_units          int
	tariff_rate          f64
	payment_fee_rate     f64
	inspection_total     f64
	marketplace_fee_rate f64
	fulfillment_unit     f64
	target_price         f64
	launch_fixed         f64
	base_90d_units       int
}

pub struct UnitEconomics {
pub:
	product_id          string
	currency            string
	order_units         int
	factory_unit        f64
	freight_unit        f64
	tariff_unit         f64
	payment_fee_unit    f64
	inspection_unit     f64
	landed_unit_cost    f64
	target_price        f64
	gross_margin_unit   f64
	gross_margin_pct    f64
	contribution_unit   f64
	break_even_units    int
	inventory_cash_need f64
	notes               []string
}

pub struct RiskFactor {
pub:
	name   string
	score  f64
	weight f64
	reason string
}

pub struct RiskAssessment {
pub:
	product_id     string
	score          int
	band           string
	recommendation string
	factors        []RiskFactor
	watchlist      []string
}

pub struct RoiScenario {
pub:
	product_id      string
	name            string
	expected_units  int
	price           f64
	revenue         f64
	variable_profit f64
	ad_spend        f64
	net_profit      f64
	roi_pct         f64
	payback_units   int
}

pub struct ProductRoiExport {
pub:
	product_id string
	scenarios  []RoiScenario
}

pub struct EvidenceSummary {
pub:
	product_count        int
	top_candidate_id     string
	average_risk_score   int
	best_base_net_profit f64
	positive_base_cases  int
}

pub struct EvidenceExport {
pub:
	config    AppConfig
	summary   EvidenceSummary
	catalog   []CatalogItem
	economics []UnitEconomics
	risks     []RiskAssessment
	roi       []ProductRoiExport
}
