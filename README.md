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

### Reach goal - didn't get to it, but for reference for "nice to have" future state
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

_You might also need to create postgres user? My mac already had postgres installed, but if it's a fresh installation you might need to also do the following -_

```
createuser -s postgres
brew services restart postgresql
````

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

## Considerations / comments / future improvements

### Basic functionality

- CRUD operations on patients
- List and search patients
- List, add, delete beds
- Admit/discharge patients

### Edge cases

- Patient can be re-admitted after discharge
- Patient can not be deleted if they had been admitted (need to keep admission records for X years for compliance)
- Bed can not be deleted if it's occupied

### General considerations

- Plan things out first - I jotted down notes in a [trello board](https://trello.com/invite/b/68e70b85fc76f9fa0312766a/ATTI7b29e0db00b2b86eb0de0f16b20b7eb27E46B9C9/medbnb)
- Start with documentation - write the README first (including db structure and basic api reference)
- Use off the shelf frameworks/libraries to speed up development (rails, bootstrap, aasm)
- Aim for high standards - bake api documentation into the app (didn't complete that)
- I'm no designer, so don't spend too much time trying to make things pretty - stick with the boilerplate, focus on functionality first

### Specific questions

1. Scaling this to millions of beds?

DB structure would expand a bit to organize things (by location, services, some other metadata) to facilitate better UI and more appropriate routing. From purely technical standpoint can't think of limiting factors just for bed count. Massive traffic might justify things like read-only replicas or sharding of the database, but I haven't worked on infra side of things enough to make a case for that.

2. Real-time bed updates across multiple users?

[AR transactions](https://api.rubyonrails.org/classes/ActiveRecord/Transactions/ClassMethods.html) already in place for state transitions _should_ handle race conditions. If we were to be bouncing off full capacity, perhaps some realtime availability updates to all clients via websockets could be put in place to minimize attempts to admit patients when all beds are in fact occupied

3. Given more time, what would you change?

Obviously first of all finish things I had set out to do:
- Add unit and integration tests (maybe with an AI agent help haha)
- Generate OpenAPI spec docs with Swagger gem
- Maybe add a front-end framework (though for this simple app, I'm super impressed with how well rails does out of the box)
- Expand functionality to have more flexibility - beds could have a ton of metadata (solo vs shared room, gender, care type, food preference for shared rooms (e.g. vegetarian)), locations could be added, filters on all different things to select correct bed before admitting a patient so they would get appropriate care
- Add a basic auth layer

4. How about authentication?

Definitely integrate with a third-party service, perhaps [auth0](https://auth0.com/). Similar to sentiment expressed earlier - using existing solutions (like frameworks/libraries) provides both quicker turnaround time as well as better support and stability in the long term. Authentication is a distinct domain with specific boundaries - there are SaaS services which have whole teams focusing on solving problems within these boundaries, so a lot more cost-effective to leverage their work than invent a bicycle anew.
