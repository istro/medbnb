# README

### MedBnB - like a traditional bed & breakfast, but for medical care

Basic POC app for managing admissions / discharges of patients.

## Project tracking

[Trello](https://trello.com/invite/b/68e70b85fc76f9fa0312766a/ATTI7b29e0db00b2b86eb0de0f16b20b7eb27E46B9C9/medbnb)

## Stack

Rails backed by Postgres db

## Local installation on MacOS

TL;DR - Use Homebrew for installing postgres & rbenv, then rbenv to install ruby, bundler to install dependencies - and off you go!

1. Get [homebrew](https://brew.sh/)

```
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

2. Get [postgres](https://wiki.postgresql.org/wiki/Homebrew)

```
brew install postgresql
```

3. Get [rbenv](https://github.com/rbenv/rbenv)

```
brew install rbenv
```

4. Get [ruby 3.4.7](https://www.ruby-lang.org/en/downloads/releases/)

```
rbenv install 3.4.7
```

5. Clone this repo, change directories into it

```
git clone git@github.com:istro/medbnb.git && cd medbnb
```

6. Install dependencies

```
bundle install
```

7. Create & seed the database

```
bin/rails db:create && bin/rails db:seed
```

8. Start local server, head to localhost port 3000

```
rails s
```

View app on [http://localhost:3000/](http://localhost:3000/)