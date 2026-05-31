# Ruby Site Template
#      By Zoda © 2026
# ----------------------------------------- 
# [EN] Licensed Under MIT License
# [TR] MIT Lisansı ile korunmaktadır
#
# Usefull commands:
# bundle exec rake db:create_migration NAME=<migration>
# bundle exec rake db:migrate
# restart -f rb ruby main.rb -e development
# set RACK_ENV=production
require 'sinatra'
require 'sinatra/activerecord'
require 'rack/protection'
require 'erb'
require 'json'
require 'uri'
require 'redcarpet'
require 'dotenv/load'
require 'sinatra/reloader' if development?
require_relative 'config.rb'
require_relative 'rst.rb'

@VERSION = "0.1"

enable :sessions
set :session_secret, ENV["SESSION_SECRET"]
set :database_file, 'config/database.yml'

include ERB::Util
use Rack::Protection::AuthenticityToken

=begin
require './models/message'
require './models/ban'
require './models/mod'
=end

configure :production do
  set :show_exceptions, false
end

configure :development do
  also_reload './models/*.rb'
  also_reload './config.rb'
  set :show_exceptions, true
  set :dump_errors, true
  set :logging, true
end

#-- helpers --#
helpers do
  def partial(template, locals = {})
    erb "_#{template}".to_sym, layout: false, locals: locals
  end

  def csrf_token_input_html
    %{<input name="authenticity_token" type="hidden" value="#{session[:csrf]}">}
  end

  def csrf_token_meta_html
    %{<meta name="csrf-token" content="#{session[:csrf]}">}
  end
end

#-- end helpers --#

before do
  @config = CONFIG
  @rst_info = RST_INFO
end

get "/sys" do
  erb :'sys/index'
end

get "/" do
  erb :index
end

#-- errors --#
not_found do
  status 404
  erb :'errors/default', locals: { error_title: '404', error_content: "404 Not Founded" }
end
