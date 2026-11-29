require "minitest/autorun"
require "pp"
require "ddd_domain"

class DddDomain::DomainResultTest < Minitest::Test
  def test_success_builds_a_successful_result
    result = DddDomain::DomainResult.success

    assert result.success?
    refute result.failure?
    assert_nil result.message
    assert_nil result.exception
  end

  def test_failure_without_arguments_builds_a_failed_result
    result = DddDomain::DomainResult.failure

    assert result.failure?
    refute result.success?
    assert_nil result.message
    assert_nil result.exception
  end

  def test_failure_keeps_the_message
    result = DddDomain::DomainResult.failure("The order is already shipped")

    assert result.failure?
    assert_equal "The order is already shipped", result.message
    assert_nil result.exception
  end

  def test_failure_keeps_the_exception
    error = StandardError.new("boom")
    result = DddDomain::DomainResult.failure(exception: error)

    assert result.failure?
    assert_nil result.message
    assert_same error, result.exception
  end

  def test_results_are_compared_by_value
    assert_equal DddDomain::DomainResult.success, DddDomain::DomainResult.success
    assert_equal DddDomain::DomainResult.failure("error"), DddDomain::DomainResult.failure("error")
    refute_equal DddDomain::DomainResult.success, DddDomain::DomainResult.failure
  end

  def test_results_are_immutable
    assert DddDomain::DomainResult.success.frozen?
  end

  def test_to_h_does_not_expose_the_exception
    result = DddDomain::DomainResult.failure("x", exception: RuntimeError.new("secret"))

    assert_equal({ success: false, message: "x" }, result.to_h)
    assert_equal({ "success" => false, "message" => "x" }, result.to_h { |k, v| [k.to_s, v] })
  end

  def test_inspect_shows_only_the_exception_class
    result = DddDomain::DomainResult.failure("x", exception: RuntimeError.new("secret"))

    assert_equal '#<data DddDomain::DomainResult success=false, message="x", exception=#<RuntimeError>>', result.inspect
    assert_equal result.inspect, result.to_s
    refute_includes PP.pp(result, +""), "secret"
    assert_includes DddDomain::DomainResult.success.inspect, "exception=nil"
  end

  def test_pattern_matching_still_reaches_the_exception
    error = RuntimeError.new("secret")

    case DddDomain::DomainResult.failure(exception: error)
    in { success: false, exception: RuntimeError => e }
      assert_same error, e
    end
  end
end
