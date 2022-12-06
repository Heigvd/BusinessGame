FROM azukiapp/ruby:1.9

RUN mkdir /appdata
WORKDIR /appdata

ADD APP/Gemfile* /appdata/
RUN gem install -v 1.10.6 bundler --no-rdoc --no-ri
RUN bundle _1.10.6_ install

COPY APP /appdata/

RUN bundle exec rake db:migrate

ENV BG_ADMIN_PASSWORD=ChangeMe

EXPOSE 80

CMD ["/usr/local/bin/bundle", "exec", "/usr/local/bin/rails", "s", "-p", "80", "-e", "production"]
