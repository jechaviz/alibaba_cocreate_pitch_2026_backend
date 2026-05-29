module alibaba_cocreate_pitch_2026

pub fn competitive_edge_json(export CompetitiveEdgeExport) string {
	mut lines := []string{}
	lines << '{'
	lines << named_value(1, 'profile', q(export.config.profile), true)
	lines << named_value(1, 'currency', q(export.config.currency), true)
	lines << named_value(1, 'generated_at', q(export.config.generated_at), true)
	lines << named_value(1, 'summary', competitive_summary_json(export.summary, 1), true)
	lines << named_value(1, 'dimensions', competitive_dimensions_json(export.dimensions, 1), true)
	lines << named_value(1, 'alternatives', competitive_alternatives_json(export.alternatives, 1), true)
	lines << named_value(1, 'recommended_proof', string_array_json(export.recommended_proof, 1),
		false)
	lines << '}'
	return lines.join('\n') + '\n'
}

fn competitive_dimensions_json(items []CompetitiveDimension, level int) string {
	if items.len == 0 {
		return '[]'
	}
	mut lines := ['[']
	for i, item in items {
		lines << with_optional_comma(competitive_dimension_json(item, level + 1), i < items.len - 1)
	}
	lines << indent(level) + ']'
	return lines.join('\n')
}

fn competitive_dimension_json(item CompetitiveDimension, level int) string {
	mut lines := []string{}
	lines << indent(level) + '{'
	lines << named_value(level + 1, 'id', q(item.id), true)
	lines << named_value(level + 1, 'label', q(item.label), true)
	lines << named_value(level + 1, 'weight', num(item.weight), true)
	lines << named_value(level + 1, 'why_it_matters', q(item.why_it_matters), false)
	lines << indent(level) + '}'
	return lines.join('\n')
}

fn competitive_alternatives_json(items []CompetitiveAlternative, level int) string {
	if items.len == 0 {
		return '[]'
	}
	mut lines := ['[']
	for i, item in items {
		lines << with_optional_comma(competitive_alternative_json(item, level + 1),
			i < items.len - 1)
	}
	lines << indent(level) + ']'
	return lines.join('\n')
}

fn competitive_alternative_json(item CompetitiveAlternative, level int) string {
	mut lines := []string{}
	lines << indent(level) + '{'
	lines << named_value(level + 1, 'id', q(item.id), true)
	lines << named_value(level + 1, 'name', q(item.name), true)
	lines << named_value(level + 1, 'category', q(item.category), true)
	lines << named_value(level + 1, 'total_score', item.total_score.str(), true)
	lines << named_value(level + 1, 'verdict', q(item.verdict), true)
	lines << named_value(level + 1, 'scores', alternative_scores_json(item.scores, level + 1), true)
	lines << named_value(level + 1, 'gaps', string_array_json(item.gaps, level + 1), false)
	lines << indent(level) + '}'
	return lines.join('\n')
}

fn alternative_scores_json(items []AlternativeDimensionScore, level int) string {
	if items.len == 0 {
		return '[]'
	}
	mut lines := ['[']
	for i, item in items {
		lines << with_optional_comma(alternative_score_json(item, level + 1), i < items.len - 1)
	}
	lines << indent(level) + ']'
	return lines.join('\n')
}

fn alternative_score_json(item AlternativeDimensionScore, level int) string {
	mut lines := []string{}
	lines << indent(level) + '{'
	lines << named_value(level + 1, 'dimension_id', q(item.dimension_id), true)
	lines << named_value(level + 1, 'score', item.score.str(), true)
	lines << named_value(level + 1, 'rationale', q(item.rationale), false)
	lines << indent(level) + '}'
	return lines.join('\n')
}

fn competitive_summary_json(item CompetitiveEdgeSummary, level int) string {
	mut lines := ['{']
	lines << named_value(level + 1, 'winner', q(item.winner), true)
	lines << named_value(level + 1, 'winner_score', item.winner_score.str(), true)
	lines << named_value(level + 1, 'runner_up', q(item.runner_up), true)
	lines << named_value(level + 1, 'runner_up_score', item.runner_up_score.str(), true)
	lines << named_value(level + 1, 'advantage_points', item.advantage_points.str(), true)
	lines << named_value(level + 1, 'proof_note', q(item.proof_note), false)
	lines << indent(level) + '}'
	return lines.join('\n')
}
