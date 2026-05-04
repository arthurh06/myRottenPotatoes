Given('I am on the RottenPotatoes home page') do
  visit movies_path
end

When('I search for {string}') do |movie|
  fill_in 'search_terms', with: movie
  click_button 'Search TMDb'
end

Then('I should see {string}') do |text|
  assert page.has_content?(text)
end

When('I add movie {string}') do |movie|
  Movie.create(title: movie, rating: 'Livre', release_date: '2020-01-01')
end

Then('I should see {string} before {string}') do |movie1, movie2|
  visit movies_path   # 🔥 ESSENCIAL

  body = page.body

  assert body.include?(movie1)
  assert body.include?(movie2)

  assert body.index(movie1) < body.index(movie2)
end

Given('the following movies exist:') do |table|
  table.hashes.each do |movie|
    Movie.create!(
      title: movie['title'],
      rating: Movie::RATINGS.first,
      release_date: '2020-01-01'
    )
  end
end
