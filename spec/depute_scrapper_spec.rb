require_relative '../lib/depute_scrapper'

RSpec.describe "depute_scrapper" do

  it "retourne un array" do
    result = depute_scrapper
    expect(result).to be_an(Array)
  end

  it "retourne au moins 100 députés" do
    result = depute_scrapper
    expect(result.length).to be >= 100
  end

  it "chaque député a un prénom, nom et email" do
    result = depute_scrapper
    premier = result.first
    expect(premier).to have_key("first_name")
    expect(premier).to have_key("last_name")
    expect(premier).to have_key("email")
  end

  it "les emails contiennent @assemblee-nationale.fr" do
    result = depute_scrapper
    expect(result.first["email"]).to include("@assemblee-nationale.fr")
  end

end
