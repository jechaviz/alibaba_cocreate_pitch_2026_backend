module main

import alibaba_cocreate_pitch_2026
import os

fn main() {
	args := normalized_args()
	if args.len == 0 || args[0] in ['help', '--help', '-h'] {
		print_help()
		return
	}
	body := run(args) or {
		eprintln(err.msg())
		exit(1)
	}
	write_or_print(args, body) or {
		eprintln(err.msg())
		exit(1)
	}
}

fn normalized_args() []string {
	mut args := os.args[1..].clone()
	if args.len > 0 && args[0] == '--' {
		args.delete(0)
	}
	return args
}

fn run(args []string) !string {
	command := args[0]
	config := alibaba_cocreate_pitch_2026.AppConfig{
		profile:      flag_value(args, '--profile', 'sample')
		currency:     flag_value(args, '--currency', 'USD')
		generated_at: flag_value(args, '--generated-at', '2026-05-29T00:00:00Z')
	}
	app :=
		alibaba_cocreate_pitch_2026.new_app(config, alibaba_cocreate_pitch_2026.SampleCatalogSource{})
	product_id := flag_value(args, '--product', '')
	match command {
		'catalog' {
			products := app.selected_products(product_id)!
			return alibaba_cocreate_pitch_2026.catalog_json(products)
		}
		'unit-economics' {
			products := app.selected_products(product_id)!
			return alibaba_cocreate_pitch_2026.economics_json(app.unit_economics_for(products))
		}
		'risk' {
			products := app.selected_products(product_id)!
			return alibaba_cocreate_pitch_2026.risks_json(app.risks_for(products))
		}
		'roi' {
			products := app.selected_products(product_id)!
			return alibaba_cocreate_pitch_2026.roi_export_json(app.roi_for(products))
		}
		'evidence' {
			export := app.evidence_export(product_id)!
			return alibaba_cocreate_pitch_2026.evidence_json(export)
		}
		'competitive-edge', 'moat' {
			export := app.competitive_edge_export()
			return alibaba_cocreate_pitch_2026.competitive_edge_json(export)
		}
		else {
			return error('unknown command `${command}`')
		}
	}
}

fn flag_value(args []string, name string, fallback string) string {
	for i, arg in args {
		if arg == name && i + 1 < args.len {
			return args[i + 1]
		}
		prefix := name + '='
		if arg.starts_with(prefix) {
			return arg[prefix.len..]
		}
	}
	return fallback
}

fn write_or_print(args []string, body string) ! {
	output := flag_value(args, '--out', '')
	if output == '' {
		print(body)
		return
	}
	dir := os.dir(output)
	if dir != '.' && dir != '' {
		os.mkdir_all(dir)!
	}
	os.write_file(output, body)!
	println(output)
}

fn print_help() {
	println('Accio Commerce Backend MVP')
	println('')
	println('Commands:')
	println('  catalog [--product id] [--out path]')
	println('  unit-economics [--product id] [--out path]')
	println('  risk [--product id] [--out path]')
	println('  roi [--product id] [--out path]')
	println('  evidence [--product id] [--out path]')
	println('  competitive-edge [--out path]')
	println('  moat [--out path]')
	println('')
	println('Options:')
	println('  --profile sample')
	println('  --currency USD')
	println('  --generated-at 2026-05-29T00:00:00Z')
}
