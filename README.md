# README

### MedBnB - like a traditional bed & breakfast, but for medical care

Basic POC app for managing admissions / discharges of patients.

![homer](https://media1.tenor.com/m/GowLj6fyrHEAAAAC/the-simpsons-homer-simpson.gif)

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

## DB structure

### Minimal version

```mermaid
erDiagram
    Patient }|--|| PatientStatus : "has one"
    Patient }|--|| Admission : "has many"
    Patient |o--o| Bed : "has zero or one"

    Patient {
        integer id
        string first_name
        string last_name
        %% string gender
        date dob
        integer patient_status_id
    }
    
    PatientStatus {
        integer id
        string name
    }

    Bed {
        integer id
        integer patient_id
        %% integer room_id    
    }

    Admission {
        integer id
        integer patient_id
        integer bed_id
        timestamp discharge_time
    }
```

---

### Future state
```mermaid
erDiagram
    Patient }|--|| PatientStatus : "has one"
    Patient }|--|| Admission : "has many"
    Patient |o--o| Bed : "has zero or one"
    Bed }|--|| Room : "belongs to"
    Room }|--|| Location : "belongs to"
    Location ||--|{ LocationsCareTypes : "has many"
    LocationsCareTypes }|--|| CareType : "has many"
    Room ||--|{ RoomsCareTypes : "has many"
    RoomsCareTypes }|--|| CareType : "has many"

    Patient {
        integer id
        string first_name
        string last_name
        string gender
        date dob
        integer patient_status_id
    }
    
    PatientStatus {
        integer id
        string name
    }

    Bed {
        integer id
        integer patient_id
        integer room_id    
    }

    Admission {
        integer id
        integer patient_id
        integer bed_id
        timestamp discharge_time
    }

    Room {
        integer id
        string gender
        integer location_id
    }

    Location {
        integer id
        string name
    }

    CareType {
        integer id
        string name
    }

    RoomsCareTypes {
        integer id
        integer room_id
        integer care_type_id
    }

    LocationsCareTypes {
        integer id
        integer location_id
        integer care_type_id
    }
```

## Api docs

TBD

## Demo site

https://medbnb-10beaf2fdd15.herokuapp.com/
