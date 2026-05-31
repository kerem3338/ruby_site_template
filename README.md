# *Sinatra* Ruby Site Template

A Basic site template using Ruby and Sinatra framework

## Getting Started
*(Please note i have small knowledge about Ruby ecosystem)*

**1) Clone This Repository && Change directory**
```shell
git clone https://github.com/kerem3338/ruby_site_template
cd ruby_site_template
```

**2) Install required gems**
```shell
bundle install
```

**3) Configure .env**
```shell
mv .env.example .env
```

**4) Set deployment mode**
```shell
set RACK_ENV=production
```
or
```shell
set RACK_ENV=development
```

**5) Migrate**
```shell
bundle exec rake db:migrate
```

**6) Run!**
```shell
bundle exec ruby main.rb
```

## License / Lisans
[EN] Licensed Under MIT License
[TR] MIT Lisansı ile korunmaktadır

[LICENSE](LICENSE)