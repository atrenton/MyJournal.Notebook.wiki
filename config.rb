# encoding: utf-8
require 'rubygems'
require 'gollum/app'

# REF: https://github.com/gollum/gollum/blob/master/lib/gollum/app.rb#L35
wiki_options = {
  :css => true,
  :emoji => true,
  :h1_title => false,
  :universal_toc => false,
  :mathjax => false,
  :js => true
}

Precious::App.set(:default_markup, :markdown)
Precious::App.set(:wiki_options, wiki_options)

# Set Author
class Precious::App
    before do
        session['gollum.author'] = {
            :name => ENV['GOLLUM_AUTHOR_USERNAME'],
            :email => ENV['GOLLUM_AUTHOR_EMAIL'],
        }
    end
end
