require File.join(File.dirname(__FILE__), '..', 'spec_helper')

describe Biggs::Format do
  describe ".find" do
    context "known country with format" do
      subject { Biggs::Format.find("cn") }

      it{ is_expected.to be_a(Biggs::Format) }
      its(:country_name){ is_expected.to eql("China") }
      its(:iso_code){ is_expected.to eql("cn") }
      its(:format_string){ is_expected.to eql("{{recipient}}\n{{street}}\n{{zip}} {{city}} {{state}}\n{{country}}") }
    end

    context "known country with unknown format" do
      subject { Biggs::Format.find("af") }

      it{ is_expected.to be_a(Biggs::Format) }
      its(:country_name){ is_expected.to eql("Afghanistan") }
      its(:iso_code){ is_expected.to eql("af") }
      its(:format_string){ is_expected.to eql(nil) }
    end

    context "unknown country" do
      subject { Biggs::Format.find("xx") }

      it{ is_expected.to be_a(Biggs::Format) }
      its(:country_name){ is_expected.to eql(nil) }
      its(:iso_code){ is_expected.to eql("xx") }
      its(:format_string){ is_expected.to eql(nil) }
    end
  end
end
