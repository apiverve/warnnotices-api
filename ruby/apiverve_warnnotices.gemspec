# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name          = "apiverve_warnnotices"
  spec.version       = "1.2.8"
  spec.authors       = ["APIVerve"]
  spec.email         = ["hello@apiverve.com"]

  spec.summary       = "WARN Notices API - Ruby Client"
  spec.description   = "WARN Notices is a WARN Act notices API that searches the layoff and closure notices employers file with state labor departments, covering California, New Jersey, Ohio, Texas and Virginia. Search by company name, state and date range to get each notice's company, state, city, notice date, effective date and whether it is a closure or a layoff, while paid plans add the number of employees affected and the site's street address, county and ZIP code."
  spec.homepage      = "https://apiverve.com/marketplace/warnnotices?utm_source=ruby&utm_medium=referral&utm_content=homepage"
  spec.license       = "MIT"
  spec.required_ruby_version = ">= 2.7.0"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/apiverve/warnnotices-API/tree/main/ruby"
  spec.metadata["changelog_uri"] = "https://apiverve.com/changelog"
  spec.metadata["documentation_uri"] = "https://docs.apiverve.com/ref/warnnotices"

  spec.files = Dir.glob("{lib}/**/*") + %w[README.md LICENSE]
  spec.require_paths = ["lib"]

  spec.add_dependency "faraday", ">= 1.0", "< 3.0"
  spec.add_dependency "faraday-multipart", "~> 1.0"
  spec.add_dependency "json", "~> 2.0"
end
