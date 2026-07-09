# frozen_string_literal: true

RSpec.describe Faraday::Chrono do
  it "has a version number" do
    expect(Faraday::Chrono::VERSION).not_to be nil
  end

  describe ".configure" do
    after { FaradayChrono.reset! }

    # yields a Configuration instance
    # persists config changes across calls
  end

  describe ".config" do
    # returns the same Configuration instance on repeated calls
  end

  describe ".reset!" do
    # replaces config with a fresh Configuration instance
  end

  describe "FaradayChrono alias" do
    # FaradayChrono is the same object as Faraday::Chrono
  end

  describe ":chrono middleware registration" do
    # Faraday::Middleware can resolve :chrono to Faraday::Chrono::Middleware
  end
end
