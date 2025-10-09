# README

### MedBnB - like a traditional bed & breakfast, but for medical care

Basic POC app for managing admissions / discharges of patients.

![homer](https://media1.tenor.com/m/GowLj6fyrHEAAAAC/the-simpsons-homer-simpson.gif)

## Project tracking

[Trello](https://trello.com/invite/b/68e70b85fc76f9fa0312766a/ATTI7b29e0db00b2b86eb0de0f16b20b7eb27E46B9C9/medbnb)

## Stack

TL;DR - Rails backed by Postgres db

Additional gems used and impetus:

- [aasm](https://github.com/aasm/aasm?tab=readme-ov-file#activerecord) - aka `acts_as_state_machine` - allows easy definition of state transitions, enforcing defined guardrails and giving syntactic sugar to initiate transitions
- [annotaterb](https://github.com/drwl/annotaterb) - generates schema annotations to conveniently see what the table looks like
- [rswag](https://github.com/rswag/rswag) - api documentation gem to simplify doc generation in OpenApi spec (and maybe even show the UI?)

## API endpoints

- `POST    /patients` - takes first/last name & dob, creates patient
- `GET     /patients.json` - returns all patients (at scale would add pagination)
- `GET     /patients?q=smith` - returns all patients with search term matching part of name
- `UPDATE  /patient/:id` - updates patient by id
- `DELETE  /patient/:id` - deletes patient by id

- `GET /beds` - returns a list of all beds
- `GET /beds?status=[status]` - returns a list of available/occupied beds

- `POST /admissions` - admits a patient eligible for admission to an available bed
- `POST /admissions/:id/discharge` - transitions patient to `discharged` state, sets releases the bed

Swagger link - TBD

## DB structure

### Minimal version

```mermaid
erDiagram
    Patient }|--|| Admission : "has many"
    Patient |o--o| Bed : "has zero or one"

    Patient {
        integer id
        string first_name
        string last_name
        string state
        date dob
    }

    Bed {
        integer id
        integer patient_id
    }

    Admission {
        integer id
        integer patient_id
        integer bed_id
        timestamp discharge_time
    }
```

---

### Reach goal - if I get everything else done before it's bedtime haha
```mermaid
erDiagram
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
        string state
        string gender
        date dob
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

## Demo site

https://medbnb2-8885501937ad.herokuapp.com/
