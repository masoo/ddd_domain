require "minitest/autorun"
require "tmpdir"
require "rails/generators"
require "rails/generators/test_case"
require "ddd_domain"
require "generators/domains/domains_generator"

class DomainsGeneratorTest < Rails::Generators::TestCase
  tests DomainsGenerator
  # Generate into the system temp dir so that nothing is left in the repository.
  destination File.join(Dir.tmpdir, "ddd_domain_domains_generator_test")
  setup :prepare_destination
  teardown { rm_rf(destination_root) }

  test "creates the domain directory" do
    run_generator ["order"]

    assert_file "app/domains/order/.keep"
  end

  test "underscores a camel-cased name" do
    run_generator ["UserAccount"]

    assert_file "app/domains/user_account/.keep"
  end

  [".", "..", "foo/../..", "foo bar", "1st"].each do |invalid|
    test "rejects #{invalid.inspect}" do
      err = capture(:stderr) { run_generator [invalid] }

      assert_match(/Invalid domain name/, err)
      assert_no_file "app/.keep"
      assert_no_directory "app"
    end
  end
end
