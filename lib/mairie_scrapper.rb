require 'nokogiri'
require 'open-uri'

# Méthode 1 : récupère l'email d'une mairie à partir de son URL
def get_townhall_email(townhall_url)
  begin
    page = Nokogiri::HTML(URI.open(townhall_url))
    email = page.xpath('//td[preceding-sibling::td[1][text()="Adresse Email"]]')
    if email.empty?
      return nil
    else
      return email.text.strip
    end
  rescue => e
    puts "Erreur sur #{townhall_url} : #{e.message}"
    return nil
  end
end

# Méthode 2 : récupère toutes les URLs des mairies du Val d'Oise
def get_townhall_urls
  url = "https://annuaire-des-mairies.com/val-d-oise.html"
  puts "Récupération des URLs des mairies..."
  page = Nokogiri::HTML(URI.open(url))
  links = page.xpath('//a[@class="lientxt"]')
  urls = links.map { |link| "https://annuaire-des-mairies.com" + link['href'] }
  puts "#{urls.length} mairies trouvées !"
  urls
end

# Programme principal
def mairie_scrapper
  result = []
  urls = get_townhall_urls

  urls.each do |url|
    city_name = url.split('/').last.gsub('.html', '').gsub('-', ' ').capitalize
    email = get_townhall_email(url)
    result << { city_name => email }
    puts "#{city_name} : #{email}"
  end

  puts " #{result.length} mairies récupérées !"
  result
end

mairie_scrapper
