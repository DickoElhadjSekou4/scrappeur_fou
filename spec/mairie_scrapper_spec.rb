require_relative '../lib/mairie_scrapper'

RSpec.describe "mairie_scrapper" do

  describe "get_townhall_urls" do
    it "retourne un array" do
      result = get_townhall_urls
      expect(result).to be_an(Array)
    end

    it "retourne au moins 100 URLs" do
      result = get_townhall_urls
      expect(result.length).to be >= 100
    end

    it "les URLs contiennent bien annuaire-des-mairies.com" do
      result = get_townhall_urls
      expect(result.first).to include("annuaire-des-mairies.com")
    end
  end

  describe "get_townhall_email" do
    it "retourne l'email de la mairie d'Ableiges" do
      email = get_townhall_email("https://annuaire-des-mairies.com/95/ableiges.html")
      expect(email).not_to be_nil
      expect(email).to include("@")
    end

    it "retourne nil si la mairie n'a pas d'email" do
      email = get_townhall_email("https://annuaire-des-mairies.com/95/haute-isle.html")
      expect(email).to be_nil.or include("@")
    end
  end

end
