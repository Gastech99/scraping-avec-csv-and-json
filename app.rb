# app.rb
require './lib/app/scrapper.rb'

# Affiche le menu principal
def show_menu
  puts "\n" + "="*50
  puts "SCRAPER EMAILS MAIRIES VAL D'OISE"
  puts "="*50
end

# Fonction principale
def main
  scrapper = MairieScrapper.new # Instancie le scrapper
  
  show_menu
  puts "Scraping des emails en cours..."
  
  emails_data = scrapper.scrape_all_emails
  
  puts "\nScraping terminé ! #{emails_data.length} emails récupérés."
  
  # Menu d'exportation
  loop do
    show_menu
    puts "1. Exporter en JSON"
    puts "2. Exporter en CSV" 
    puts "3. Exporter dans les 2 formats"
    puts "4. Quitter"
    print "\nChoisis une option (1-4): "
    
    choice = gets.chomp # Lit le choix de l'utilisateur
    
    case choice
    when "1"
      scrapper.save_as_JSON(emails_data)
    when "2"
      scrapper.save_as_csv(emails_data)
    when "3"
      scrapper.save_as_JSON(emails_data)
      scrapper.save_as_csv(emails_data)
      puts "Export complet réalisé !"
    when "4"
      puts "Au revoir !"
      break
    else
      puts "Option invalide !"
    end
  end
end

# Lance le programme
main