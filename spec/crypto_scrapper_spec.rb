require_relative '../lib/crypto_scrapper'

RSpec.describe "crypto_scrapper" do

  it "retourne un array" do
    result = crypto_scrapper
    expect(result).to be_an(Array)
  end

  it "retourne un array avec au moins 50 cryptos" do
    result = crypto_scrapper
    expect(result.length).to be >= 50
  end

  it "contient le Bitcoin BTC" do
    result = crypto_scrapper
    btc = result.find { |hash| hash.key?("BTC") }
    expect(btc).not_to be_nil
    expect(btc["BTC"]).to be > 0
  end

  it "contient l'Ethereum ETH" do
    result = crypto_scrapper
    eth = result.find { |hash| hash.key?("ETH") }
    expect(eth).not_to be_nil
    expect(eth["ETH"]).to be > 0
  end

end
