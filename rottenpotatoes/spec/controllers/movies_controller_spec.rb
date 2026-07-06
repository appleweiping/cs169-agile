# frozen_string_literal: true

require 'rails_helper'

RSpec.describe MoviesController, type: :controller do
  describe 'GET #similar' do
    let!(:star_wars) { Movie.create!(title: 'Star Wars', director: 'George Lucas') }
    let!(:thx1138)   { Movie.create!(title: 'THX-1138',  director: 'George Lucas') }
    let!(:alien)     { Movie.create!(title: 'Alien',     director: 'Ridley Scott') }

    context 'when the movie has a director' do
      it 'looks up the movie by id' do
        get :similar, params: { id: star_wars.id }
        expect(assigns(:movie)).to eq(star_wars)
      end

      it 'assigns the other movies by the same director' do
        get :similar, params: { id: star_wars.id }
        expect(assigns(:movies)).to contain_exactly(thx1138)
      end

      it 'renders the similar template' do
        get :similar, params: { id: star_wars.id }
        expect(response).to render_template(:similar)
      end

      it 'assigns an empty list when nobody shares the director' do
        get :similar, params: { id: alien.id }
        expect(assigns(:movies)).to be_empty
      end
    end

    context 'when the movie has no director' do
      let!(:orphan) { Movie.create!(title: 'Orphan', director: nil) }

      it 'redirects to the movies index' do
        get :similar, params: { id: orphan.id }
        expect(response).to redirect_to(movies_path)
      end

      it 'sets an explanatory flash notice' do
        get :similar, params: { id: orphan.id }
        expect(flash[:notice]).to match(/no director/i)
      end
    end
  end

  describe 'GET #index' do
    before do
      Movie.create!(title: 'G movie',  rating: 'G',  release_date: '1999-01-01')
      Movie.create!(title: 'R movie',  rating: 'R',  release_date: '2001-01-01')
    end

    it 'assigns all ratings for the checkboxes' do
      get :index
      expect(assigns(:all_ratings)).to eq(Movie.all_ratings)
    end

    it 'remembers the chosen ratings in the session' do
      get :index, params: { ratings: { 'G' => '1' } }
      expect(session[:ratings]).to eq(['G'])
    end

    it 'remembers the chosen sort order in the session' do
      get :index, params: { sort_by: 'release_date' }
      expect(session[:sort_by]).to eq('release_date')
    end

    it 'restricts the movies to the selected ratings' do
      get :index, params: { ratings: { 'G' => '1' } }
      expect(assigns(:movies).map(&:title)).to eq(['G movie'])
    end
  end
end
