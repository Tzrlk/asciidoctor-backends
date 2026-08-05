#!/usr/bin/env rake
require 'asciidoctor/doctest'
require 'tilt'

def test_tasks(engine, backend, inputs: [ 'html' ], output: 'html5')

	DocTest::RakeTasks.new("#{engine}:#{backend}") do |tests|
		tests.input_examples :asciidoc, path: [
			*DocTest.examples_path,
			*inputs.map { |input| "test/examples/asciidoc-#{input}" },
		]
		tests.output_examples :html,
			path: "test/examples/#{output}"
		tests.converter = DocTest::HTML::Converter
		tests.converter_opts = {
			template_dirs: "#{engine}/#{backend}",
			backend:,
		}
	end

	task engine => "#{engine}:#{backend}"

end

test_tasks 'erb', 'confluence',
	inputs: %w[ html confluence ],
	output: 'confluence'
test_tasks 'erb', 'docbook45'
test_tasks 'erb', 'html5'
test_tasks 'erb', 'manpage'

test_tasks 'haml', 'deckjs'
test_tasks 'haml', 'docbook45'
test_tasks 'haml', 'html5'

test_tasks 'slim', 'bespokejs'
test_tasks 'slim', 'docbook45'
test_tasks 'slim', 'dzslides'
test_tasks 'slim', 'html5'
test_tasks 'slim', 'revealjs'

# When no task specified, run tests.
task :default => %w[ erb haml slim ]


directory 'test/examples/asciidoc-confluence'
task 'erb:confluence:test' => 'test/examples/asciidoc-confluence'
