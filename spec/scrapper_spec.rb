# spec/scrapper_spec.rb
require 'rspec'
require './lib/app/scrapper.rb'

# Spec for MairieScrapper class
RSpec.describe MairieScrapper do
  let(:scrapper) { MairieScrapper.new }

  describe "#get_townhall_email" do
    it "récupère un e-mail depuis une page mairie" do
      url = "http://annuaire-des-mairies.com/95/ableiges.html"
      email = scrapper.get_townhall_email(url)
      
      expect(email).to be_a(String)
      expect(email).to include('@')
      expect(email).to include('.')
    end
  end
  
  describe "#get_townhall_urls" do
    it "récupère les URLs des mairies du Val d'Oise" do
      towns = scrapper.get_townhall_urls
      
      expect(towns).to be_a(Array)
      expect(towns).not_to be_empty
      expect(towns.first).to be_a(Hash)
      expect(towns.first).to have_key(:name)
      expect(towns.first).to have_key(:url)
      expect(towns.first[:name]).to be_a(String)
      expect(towns.first[:url]).to include('http')
    end
  end
end