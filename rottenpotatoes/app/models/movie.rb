class Movie < ApplicationRecord
  def self.all_ratings
    %w[G PG PG-13 R]
  end

  def self.with_ratings(ratings, sort_by)
    if ratings.nil?
      all.order sort_by
    else
      where(rating: ratings.map(&:upcase)).order sort_by
    end
  end

  # Find every *other* movie directed by the same director as this movie.
  # Raises Movie::NoDirectorError if this movie has no director recorded, so the
  # controller can surface a friendly message instead of returning garbage.
  def others_with_same_director
    raise NoDirectorError if director.blank?

    Movie.where(director: director).where.not(id: id)
  end

  class NoDirectorError < StandardError; end
end
