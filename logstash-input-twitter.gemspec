Gem::Specification.new do |s|
  s.name            = 'logstash-input-twitter'
  s.version         = ::File.read('version').split("\n").first
  s.licenses        = ['Apache License (2.0)']
  s.summary         = "Reads events from the Twitter Streaming API"
  s.description     = "This gem is a Logstash plugin required to be installed on top of the Logstash core pipeline using $LS_HOME/bin/logstash-plugin install gemname. This gem is not a stand-alone program"
  s.authors         = ["Elastic"]
  s.email           = 'info@elastic.co'
  s.homepage        = "https://www.elastic.co/logstash"
  s.require_paths = ["lib"]

  # Files
  s.files = Dir["lib/**/*","spec/**/*","*.gemspec","*.md","CONTRIBUTORS","Gemfile","LICENSE","NOTICE.TXT", "vendor/jar-dependencies/**/*.jar", "vendor/jar-dependencies/**/*.rb", "VERSION", "version", "docs/**/*"]

  # Tests
  s.test_files = s.files.grep(%r{^(test|spec|features)/})

  # Special flag to let us know this is actually a logstash plugin
  s.metadata = { "logstash_plugin" => "true", "logstash_group" => "input" }

  # twitter 8.x requires ruby >= 3.3 (JRuby 10+, Logstash 9.x)
  s.required_ruby_version = '>= 3.3'

  # Gem dependencies
  s.add_runtime_dependency "logstash-core-plugin-api", ">= 1.60", "<= 2.99"
  s.add_runtime_dependency 'logstash-mixin-ecs_compatibility_support', '~> 1.3'
  s.add_runtime_dependency "logstash-mixin-event_support", '~> 1.0'
  s.add_runtime_dependency 'logstash-mixin-validator_support', '~> 1.0'
  s.add_runtime_dependency 'twitter', '8.3.2'
  s.add_runtime_dependency 'stud', '>= 0.0.22', '< 0.1'

  s.add_development_dependency 'logstash-devutils'
  s.add_development_dependency 'logstash-codec-plain'
  s.add_development_dependency 'rspec-sequencing'
end
