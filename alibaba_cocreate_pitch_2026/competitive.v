module alibaba_cocreate_pitch_2026

import math

pub struct CompetitiveDimension {
pub:
	id             string
	label          string
	weight         f64
	why_it_matters string
}

pub struct AlternativeDimensionScore {
pub:
	dimension_id string
	score        int
	rationale    string
}

pub struct CompetitiveAlternative {
pub:
	id          string
	name        string
	category    string
	total_score int
	verdict     string
	scores      []AlternativeDimensionScore
	gaps        []string
}

pub struct CompetitiveEdgeSummary {
pub:
	winner           string
	winner_score     int
	runner_up        string
	runner_up_score  int
	advantage_points int
	proof_note       string
}

pub struct CompetitiveEdgeExport {
pub:
	config            AppConfig
	dimensions        []CompetitiveDimension
	alternatives      []CompetitiveAlternative
	summary           CompetitiveEdgeSummary
	recommended_proof []string
}

pub fn (app App) competitive_edge_export() CompetitiveEdgeExport {
	dimensions := competitive_dimensions()
	alternatives := competitive_alternatives(dimensions)
	return CompetitiveEdgeExport{
		config:            app.config
		dimensions:        dimensions
		alternatives:      alternatives
		summary:           competitive_summary(alternatives)
		recommended_proof: competitive_proof_points()
	}
}

pub fn competitive_dimensions() []CompetitiveDimension {
	return [
		CompetitiveDimension{
			id:             'decision_quality'
			label:          'Decision quality'
			weight:         0.22
			why_it_matters: 'Ranks products with demand, risk, margin, and supplier signals instead of isolated facts.'
		},
		CompetitiveDimension{
			id:             'landed_cost_depth'
			label:          'Landed-cost depth'
			weight:         0.20
			why_it_matters: 'Turns factory quotes into buy-plan economics with freight, tariffs, fees, inspection, and cash need.'
		},
		CompetitiveDimension{
			id:             'supplier_evidence'
			label:          'Supplier evidence'
			weight:         0.18
			why_it_matters: 'Preserves verification, compliance, defect, lead-time, capacity, and evidence references.'
		},
		CompetitiveDimension{
			id:             'accio_workflow_fit'
			label:          'Accio workflow fit'
			weight:         0.16
			why_it_matters: 'Fits the Accio sourcing path from discovery through supplier shortlist and purchase planning.'
		},
		CompetitiveDimension{
			id:             'auditability'
			label:          'Auditability'
			weight:         0.12
			why_it_matters: 'Explains assumptions and outputs a deterministic record a buyer can review or share.'
		},
		CompetitiveDimension{
			id:             'time_to_buy_plan'
			label:          'Time-to-buy-plan'
			weight:         0.12
			why_it_matters: 'Compresses research into a practical 90-day buy plan with ROI and risk gates.'
		},
	]
}

fn competitive_alternatives(dimensions []CompetitiveDimension) []CompetitiveAlternative {
	return [
		scored_alternative('accio-work', 'Accio Work buy-plan copilot',
			'competition-aware product proof', [
			score('decision_quality', 92,
				'Combines demand, landed cost, supplier risk, and ROI into one recommendation.'),
			score('landed_cost_depth', 94,
				'Models freight, tariffs, payment fees, inspection, marketplace fees, fulfillment, and cash need.'),
			score('supplier_evidence', 91,
				'Keeps supplier verification, compliance, lead time, defect, and source evidence references with each candidate.'),
			score('accio_workflow_fit', 96,
				'Native fit for Accio-style sourcing, supplier comparison, and buy-plan handoff.'),
			score('auditability', 89,
				'Deterministic JSON makes assumptions, scoring, and proof points reviewable.'),
			score('time_to_buy_plan', 91,
				'Moves from product shortlist to risk-gated 90-day plan in one CLI flow.'),
		], dimensions,
			'10x proof: integrated sourcing intelligence beats point tools by turning supplier evidence into a buy decision.', [
			'Needs live marketplace integrations beyond the deterministic demo fixture.',
			'Human buyer still approves final supplier outreach and PO size.',
		]),
		scored_alternative('spreadsheet-sourcing', 'Spreadsheet sourcing workflow',
			'manual baseline', [
			score('decision_quality', 49,
				'Flexible, but decisions depend on manual formulas and fragmented tabs.'),
			score('landed_cost_depth', 45,
				'Can model landed cost, but fields and assumptions are easy to omit.'),
			score('supplier_evidence', 35,
				'Evidence usually lives in links, emails, and notes outside the sheet.'),
			score('accio_workflow_fit', 24,
				'Requires copy-paste work to move from discovery into Accio-style sourcing actions.'),
			score('auditability', 62,
				'Rows can be reviewed, but provenance and scoring logic drift over time.'),
			score('time_to_buy_plan', 28, 'Slow to convert research into an executable buy plan.'),
		], dimensions,
			'Useful as a control case, but not a 10x workflow for fast supplier-backed decisions.', [
			'High manual upkeep.',
			'Weak source traceability.',
			'No built-in risk or ROI gate.',
		]),
		scored_alternative('search-only-tool', 'Search-only product research',
			'search and discovery', [
			score('decision_quality', 43,
				'Finds signals but leaves synthesis, tradeoffs, and final ranking to the buyer.'),
			score('landed_cost_depth', 20,
				'Usually lacks PO-level freight, tariff, inspection, and fee math.'),
			score('supplier_evidence', 29,
				'Can surface suppliers, but does not normalize operational evidence.'),
			score('accio_workflow_fit', 26,
				'Discovery output must be rebuilt before it is actionable in Accio workflows.'),
			score('auditability', 34,
				'Search results change and often lack a durable decision record.'),
			score('time_to_buy_plan', 36,
				'Fast for finding ideas, slow for converting them into a purchase plan.'),
		], dimensions, 'Good top-of-funnel input, weak final-mile proof.', [
			'No landed-cost model.',
			'No supplier operating score.',
			'Low repeatability.',
		]),
		scored_alternative('generic-ai-agent', 'Generic AI agent', 'general automation', [
			score('decision_quality', 63,
				'Can summarize and draft, but commerce scoring depends on prompt quality and tool setup.'),
			score('landed_cost_depth', 48,
				'May calculate costs when prompted, but does not enforce complete landed-cost coverage.'),
			score('supplier_evidence', 42,
				'Often mixes cited and inferred supplier claims unless evidence rules are built in.'),
			score('accio_workflow_fit', 39,
				'Needs custom glue to mirror Accio sourcing stages and buyer handoffs.'),
			score('auditability', 43,
				'Reasoning may be hard to reproduce without structured exports and fixed assumptions.'),
			score('time_to_buy_plan', 57,
				'Can accelerate research, but final plan quality varies by orchestration.'),
		], dimensions, 'Powerful assistant layer, but not a commerce-specific moat by itself.', [
			'Requires custom sourcing logic.',
			'Can miss operational supplier fields.',
			'Audit trail is not guaranteed.',
		]),
		scored_alternative('ecommerce-research-tool', 'Ecommerce product research tool',
			'market analytics', [
			score('decision_quality', 72,
				'Strong market and listing views, but supplier execution is often separate.'),
			score('landed_cost_depth', 58,
				'May estimate margins, yet detailed import and inspection assumptions are limited.'),
			score('supplier_evidence', 64,
				'Can include supplier or listing context, but not always operational verification depth.'),
			score('accio_workflow_fit', 47,
				'Built for product analytics more than Accio supplier workflow handoff.'),
			score('auditability', 53,
				'Dashboards are useful, but scoring inputs are not always exportable or explainable.'),
			score('time_to_buy_plan', 66,
				'Speeds product validation while leaving supplier-risk and PO planning work.'),
		], dimensions, 'Closest point-tool competitor, but the buy-plan gap remains open.', [
			'Market insight is stronger than supplier execution proof.',
			'Landed-cost assumptions can be shallow.',
			'Workflow fit is indirect.',
		]),
	]
}

fn score(dimension_id string, value int, rationale string) AlternativeDimensionScore {
	return AlternativeDimensionScore{
		dimension_id: dimension_id
		score:        value
		rationale:    rationale
	}
}

fn scored_alternative(id string, name string, category string, scores []AlternativeDimensionScore, dimensions []CompetitiveDimension, verdict string, gaps []string) CompetitiveAlternative {
	return CompetitiveAlternative{
		id:          id
		name:        name
		category:    category
		total_score: weighted_competitive_score(scores, dimensions)
		verdict:     verdict
		scores:      scores
		gaps:        gaps
	}
}

fn weighted_competitive_score(scores []AlternativeDimensionScore, dimensions []CompetitiveDimension) int {
	mut total := 0.0
	mut weights := 0.0
	for dimension in dimensions {
		total += f64(score_for_dimension(scores, dimension.id)) * dimension.weight
		weights += dimension.weight
	}
	if weights == 0 {
		return 0
	}
	return int(math.round(total / weights))
}

fn score_for_dimension(scores []AlternativeDimensionScore, dimension_id string) int {
	for item in scores {
		if item.dimension_id == dimension_id {
			return item.score
		}
	}
	return 0
}

fn competitive_summary(alternatives []CompetitiveAlternative) CompetitiveEdgeSummary {
	mut winner := CompetitiveAlternative{}
	mut runner_up := CompetitiveAlternative{}
	for alternative in alternatives {
		if alternative.total_score > winner.total_score {
			runner_up = winner
			winner = alternative
		} else if alternative.total_score > runner_up.total_score {
			runner_up = alternative
		}
	}
	return CompetitiveEdgeSummary{
		winner:           winner.id
		winner_score:     winner.total_score
		runner_up:        runner_up.id
		runner_up_score:  runner_up.total_score
		advantage_points: winner.total_score - runner_up.total_score
		proof_note:       'Accio Work wins by joining market demand, supplier proof, landed-cost math, risk gates, ROI, and audit-ready output in one workflow.'
	}
}

fn competitive_proof_points() []string {
	return [
		'Show the buyer a ranked alternative map, not just a product list.',
		'Attach supplier evidence and risk gates to every buy-plan recommendation.',
		'Expose landed-cost assumptions deeply enough for PO sizing and margin review.',
		'Export deterministic JSON so pitch judges can inspect the proof path.',
	]
}
