require 'nokogiri'
require 'open-uri'
require 'json'
require 'csv'
require 'google_drive'

# Classe principale pour le scrapping des mairies
class MairieScrapper
  def initialize
    @base_url = "https://annuaire-des-mairies.com/"
    @val_doise_url = "#{@base_url}val-d-oise.html"
  end

  # 1. Méthode pour récupérer l'email d'une mairie à partir de son URL
  def get_townhall_email(townhall_url)
    begin
      puts "Scraping: #{townhall_url}"
      
      html = URI.open(townhall_url, 
        'User-Agent' => 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36'
      ).read
      
      # Méthode simple et efficace : regex directe sur le HTML
      email_match = html.match(/\b[\w\.-]+@[\w\.-]+\.\w+\b/)
      
      if email_match
        email = email_match[0]
        puts "Email trouvé: #{email}"
        return email
      else
        puts "Aucun email trouvé"
        return nil
      end
    
      # Alternative avec Nokogiri (moins fiable selon la structure)
      # doc = Nokogiri::HTML(html)
      # email_element = doc.xpath('//td[contains(text(), "Adresse e-mail")]/following-sibling::td').first
    rescue StandardError => e
      puts "Erreur: #{e.message}"
      nil
    end
  end

  # Méthode pour récupérer toutes les URLs des mairies du Val d'Oise
  def get_townhall_urls
    # 1. Récupérer la page principale du Val d'Oise
    begin
      puts "Récupération des URLs des mairies du Val d'Oise..."
      html = URI.open(@val_doise_url).read
      doc = Nokogiri::HTML(html)
      
      towns = []
      doc.css('a.lientxt').each do |link|
        town_name = link.text
        town_path = link['href']
        # Correction du format de l'URL
        town_url = town_path.start_with?('http') ? town_path : "#{@base_url}#{town_path}"
        towns << { name: town_name, url: town_url }
      end
      
      # Affichage du nombre de villes trouvées
      puts "#{towns.count} villes trouvées"
      towns
    
    # Ajout d'une gestion d'erreur basique
    rescue StandardError => e
      puts "Erreur lors de la récupération des URLs: #{e.message}"
      []
    end
  end

  # 2. Méthode pour scraper tous les emails et les stocker dans un hash
  def scrape_all_emails
    towns = get_townhall_urls
    emails_hash = {}
    
    towns.each_with_index do |town, index|
      puts "Scraping #{index + 1}/#{towns.count}: #{town[:name]}"
      email = get_townhall_email(town[:url])
      emails_hash[town[:name]] = email if email
      sleep(0.1) # Pause pour éviter de surcharger le serveur
    end
    
    emails_hash
  end

  # 2.1. Méthode pour enregistrer en JSON
  def save_as_JSON(emails_hash)
    File.open("db/emails.json", "w") do |file|
      file.write(JSON.pretty_generate(emails_hash))
    end
    puts "Données sauvegardées dans db/emails.json"
  end

  # 2.2. Méthode pour enregistrer dans Google Spreadsheet
  def save_as_spreadsheet(emails_hash)
    begin
      # Configuration (à adapter avec tes credentials)
      session = GoogleDrive::Session.from_config("config.json")
      spreadsheet = session.create_spreadsheet(title: "Emails Mairies Val d'Oise")
      worksheet = spreadsheet.worksheets.first
      
      # En-têtes
      worksheet[1, 1] = "Ville"
      worksheet[1, 2] = "Email"
      
      # Données
      row = 2
      emails_hash.each do |ville, email|
        worksheet[row, 1] = ville
        worksheet[row, 2] = email
        row += 1
      end
    
      # Sauvegarde
      worksheet.save
      puts "Données sauvegardées dans Google Spreadsheet: #{spreadsheet.human_url}"
      
    # Gestion d'erreur basique
    rescue StandardError => e
      puts "Erreur Google Spreadsheet: #{e.message}"
      puts "Assure-toi d'avoir configuré les credentials Google"
    end
  end

  # 2.3. Méthode pour enregistrer en CSV
  def save_as_csv(emails_hash)
    CSV.open("db/emails.csv", "w", write_headers: true, headers: ["Ville", "Email"]) do |csv|
      emails_hash.each do |ville, email|
        csv << [ville, email]
      end
    end
    puts "Données sauvegardées dans db/emails.csv"
  end
end