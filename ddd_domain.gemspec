$:.push File.expand_path("../lib", __FILE__)

# Maintain your gem's version:
require "ddd_domain/version"

# Describe your gem and declare its dependencies:
Gem::Specification.new do |s|
  s.name        = "ddd_domain"
  s.version     = DddDomain::VERSION
  s.authors     = ["FUNABARA Masao"]
  s.email       = ["masao@masoo.jp"]
  s.homepage    = "https://github.com/masoo/ddd_domain"
  s.summary     = "It supports the domain of Domain Driven Design."
  s.description = "It generate the domain of Domain Driven Design."
  s.license     = "MIT"

  s.metadata = {
    "homepage_uri"          => s.homepage,
    "source_code_uri"       => "https://github.com/masoo/ddd_domain",
    "bug_tracker_uri"       => "https://github.com/masoo/ddd_domain/issues",
    "rubygems_mfa_required" => "true"
  }
  s.required_ruby_version = ">= 3.2.0"

  s.files = Dir["{app,config,db,lib}/**/*", "MIT-LICENSE", "Rakefile", "README.rdoc"]

  s.add_dependency "railties", "~> 8.1.0"
end
