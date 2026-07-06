# frozen_string_literal: true

require 'rails_helper'

RSpec.describe Movie, type: :model do
  describe '.all_ratings' do
    it 'returns the list of MPAA ratings' do
      expect(Movie.all_ratings).to eq(%w[G PG PG-13 R])
    end
  end

  describe '.with_ratings' do
    before do
      Movie.create!(title: 'G movie',  rating: 'G', release_date: '1999-01-01')
      Movie.create!(title: 'R movie',  rating: 'R', release_date: '2001-01-01')
      Movie.create!(title: 'PG movie', rating: 'PG', release_date: '2000-01-01')
    end

    it 'returns every movie ordered by the sort column when ratings is nil' do
      titles = Movie.with_ratings(nil, 'title').map(&:title)
      expect(titles).to eq(['G movie', 'PG movie', 'R movie'])
    end

    it 'restricts to the requested ratings' do
      titles = Movie.with_ratings(%w[G R], 'title').map(&:title)
      expect(titles).to contain_exactly('G movie', 'R movie')
    end

    it 'orders the restricted set by the given column' do
      titles = Movie.with_ratings(%w[G R], 'release_date').map(&:title)
      expect(titles).to eq(['G movie', 'R movie'])
    end
  end

  describe '#others_with_same_director' do
    let!(:star_wars)  { Movie.create!(title: 'Star Wars',   director: 'George Lucas') }
    let!(:thx1138)    { Movie.create!(title: 'THX-1138',    director: 'George Lucas') }
    let!(:american)   { Movie.create!(title: 'American Graffiti', director: 'George Lucas') }
    let!(:alien)      { Movie.create!(title: 'Alien',       director: 'Ridley Scott') }
    let!(:no_director) { Movie.create!(title: 'Home Movie', director: nil) }

    it 'returns the other movies by the same director' do
      result = star_wars.others_with_same_director
      expect(result).to contain_exactly(thx1138, american)
    end

    it 'excludes the movie itself from the results' do
      expect(star_wars.others_with_same_director).not_to include(star_wars)
    end

    it 'returns an empty collection when no other movie shares the director' do
      expect(alien.others_with_same_director).to be_empty
    end

    it 'raises Movie::NoDirectorError when the movie has no director' do
      expect { no_director.others_with_same_director }
        .to raise_error(Movie::NoDirectorError)
    end

    it 'treats a blank-string director as no director' do
      blank = Movie.create!(title: 'Blank', director: '')
      expect { blank.others_with_same_director }
        .to raise_error(Movie::NoDirectorError)
    end
  end
end
