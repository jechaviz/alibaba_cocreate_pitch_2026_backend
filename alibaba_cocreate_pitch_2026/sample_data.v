module alibaba_cocreate_pitch_2026

pub fn sample_products() []CatalogItem {
	return [
		CatalogItem{
			id:            'eco-pack-mailer'
			name:          'Compostable padded mailer 20-pack'
			category:      'Sustainable shipping supplies'
			customer_need: 'Low-waste packaging for small DTC sellers'
			supplier:      SupplierSignal{
				id:               'sup-greenbox-hz'
				name:             'GreenBox Hangzhou Packaging'
				country:          'CN'
				verified:         true
				years_exporting:  7
				on_time_pct:      93.0
				defect_pct:       1.3
				response_hours:   4.0
				compliance_score: 88
				capacity_units:   42000
				lead_time_days:   24
				moq:              600
			}
			demand:        DemandSignal{
				search_trend:      84
				reorder_intent:    78
				price_fit:         81
				competition_level: 44
				seasonality:       'steady'
				signal_note:       'Rising packaging queries from boutique stores and craft sellers.'
			}
			costs:         CostModel{
				factory_unit:         2.80
				packaging_unit:       0.18
				freight_total:        1260.0
				order_units:          1200
				tariff_rate:          0.055
				payment_fee_rate:     0.029
				inspection_total:     180.0
				marketplace_fee_rate: 0.12
				fulfillment_unit:     1.15
				target_price:         8.90
				launch_fixed:         1400.0
				base_90d_units:       850
			}
			evidence_refs: ['catalog:sample:eco-pack-mailer', 'supplier:greenbox:2026-q2',
				'demand:packaging-search:2026-q2']
		},
		CatalogItem{
			id:            'modular-led-lamp'
			name:          'Modular USB-C LED desk lamp'
			category:      'Home office electronics'
			customer_need: 'Compact lamp with repairable magnetic light bars'
			supplier:      SupplierSignal{
				id:               'sup-lumina-sz'
				name:             'Lumina Shenzhen Electronics'
				country:          'CN'
				verified:         true
				years_exporting:  5
				on_time_pct:      87.0
				defect_pct:       2.8
				response_hours:   9.0
				compliance_score: 81
				capacity_units:   18000
				lead_time_days:   31
				moq:              500
			}
			demand:        DemandSignal{
				search_trend:      91
				reorder_intent:    67
				price_fit:         76
				competition_level: 63
				seasonality:       'back-to-school'
				signal_note:       'Search acceleration with higher electronics compliance burden.'
			}
			costs:         CostModel{
				factory_unit:         11.40
				packaging_unit:       0.72
				freight_total:        1880.0
				order_units:          900
				tariff_rate:          0.075
				payment_fee_rate:     0.031
				inspection_total:     420.0
				marketplace_fee_rate: 0.13
				fulfillment_unit:     3.40
				target_price:         29.90
				launch_fixed:         2600.0
				base_90d_units:       520
			}
			evidence_refs: ['catalog:sample:modular-led-lamp', 'supplier:lumina:2026-q2',
				'compliance:usb-c-led:precheck']
		},
		CatalogItem{
			id:            'cold-brew-filter-bottle'
			name:          'Cold brew filter bottle kit'
			category:      'Kitchen and beverage'
			customer_need: 'Giftable cold brew starter kit for small kitchens'
			supplier:      SupplierSignal{
				id:               'sup-clearbrew-yt'
				name:             'ClearBrew Yantai Glassware'
				country:          'CN'
				verified:         false
				years_exporting:  3
				on_time_pct:      79.0
				defect_pct:       4.4
				response_hours:   18.0
				compliance_score: 72
				capacity_units:   12000
				lead_time_days:   38
				moq:              800
			}
			demand:        DemandSignal{
				search_trend:      69
				reorder_intent:    61
				price_fit:         73
				competition_level: 58
				seasonality:       'summer'
				signal_note:       'Seasonal upside, but breakage and lead-time risk need mitigation.'
			}
			costs:         CostModel{
				factory_unit:         5.85
				packaging_unit:       0.64
				freight_total:        1540.0
				order_units:          1000
				tariff_rate:          0.06
				payment_fee_rate:     0.030
				inspection_total:     350.0
				marketplace_fee_rate: 0.12
				fulfillment_unit:     2.85
				target_price:         18.50
				launch_fixed:         2100.0
				base_90d_units:       430
			}
			evidence_refs: ['catalog:sample:cold-brew-filter-bottle', 'supplier:clearbrew:2026-q2',
				'logistics:glass-breakage:watch']
		},
	]
}
