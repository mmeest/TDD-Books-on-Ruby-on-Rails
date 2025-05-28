require 'rails_helper'

RSpec.describe 'Book', type: :feature do
    context 'context' do
        before do
            book = Book.create(title:'The Lord of the Rings', author:'Tolkien')
            visit root_path
        click_link('New Book')
        end

        it 'page to create a new book' do
            puts page.html
            expect(page).to have_field('Title')
            expect(page).to have_field('Author')
        end
    end
end