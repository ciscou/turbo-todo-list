# README

This is a PoC for this hotwired/turbo issue: [https://github.com/hotwired/turbo/issues/1550](https://github.com/hotwired/turbo/issues/1550).

Just `bundle install` `bin/rails db:setup`, and `bin/dev`.

Point your browser to [http://localhost:3000](http://localhost:3000)

If you click all the buttons quickly, only the last one will be eventually redrawn, as the other HTTP requests are cancelled.
