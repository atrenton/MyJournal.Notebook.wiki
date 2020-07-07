#!/usr/bin/env ruby
require 'rubygems'
require 'gollum/app'

# REF: https://github.com/gollum/gollum#config-file

Gollum::Page.send :remove_const, :FORMAT_NAMES if defined? Gollum::Page::FORMAT_NAMES

# Limit to GitHub Flavored Markdown (GFM)
Gollum::Page::FORMAT_NAMES = { :markdown  => "Markdown" }

=begin
Valid formats are:
{ :markdown  => "Markdown",
  :textile   => "Textile",
  :rdoc      => "RDoc",
  :org       => "Org-mode",
  :creole    => "Creole",
  :rest      => "reStructuredText",
  :asciidoc  => "AsciiDoc",
  :mediawiki => "MediaWiki",
  :pod       => "Pod" }
=end

# REF: https://github.com/gollum/gollum#configuration
wiki_options = {
  :css => true,
  :display_metadata => false,
  :emoji => true,
  :h1_title => true,
  :js => true,
  :version => true
}
Precious::App.set(:wiki_options, wiki_options)
Precious::App.set(:environment, :production)
