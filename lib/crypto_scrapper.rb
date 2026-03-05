require 'open-uri'
require 'json'

def crypto_scrapper
  api_key = "4e3cfa9fc0b94b278fbe41f86ca2bda6"
  url = "https://pro-api.coinmarketcap.com/v1/cryptocurrency/listings/latest?limit=100"

  puts "Connexion à CoinMarketCap..."

  begin
    response = URI.open(url, "X-CMC_PRO_API_KEY" => api_key).read
    data = JSON.parse(response)

    result = []

    data["data"].each do |crypto|
      name = crypto["symbol"]
      price = crypto["quote"]["USD"]["price"].to_f.round(2)
      result << { name => price }
      puts "#{name} : $#{price}"
    end

    puts "✅ #{result.length} cryptomonnaies récupérées !"
    result

  rescue => e
    puts "Erreur : #{e.message}"
    []
  end
end

crypto_scrapper
