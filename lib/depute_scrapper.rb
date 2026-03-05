require 'nokogiri'
require 'open-uri'

def depute_scrapper
  url = "https://www2.assemblee-nationale.fr/deputes/liste/tableau"
  puts "Connexion à l'Assemblée Nationale..."

  begin
    page = Nokogiri::HTML(URI.open(url))
    rows = page.xpath('//table//tr')
    result = []

    rows.each do |row|
      cols = row.xpath('.//td')
      next if cols.empty?

      full_name = cols[0].text.strip
      full_name = full_name.gsub('Mme ', '').gsub('M. ', '')
      parts = full_name.split(' ')

      next if parts.length < 2

      first_name = parts[0].downcase
      last_name = parts[1..-1].join('-').downcase
      email = "#{first_name}.#{last_name}@assemblee-nationale.fr"

      result << {
        "first_name" => parts[0],
        "last_name" => parts[1..-1].join(' '),
        "email" => email
      }

      puts "#{parts[0]} #{parts[1..-1].join(' ')} : #{email}"
    end

    puts "✅ #{result.length} députés récupérés !"
    result

  rescue => e
    puts "Erreur : #{e.message}"
    []
  end
end

depute_scrapper
