# Pin npm packages by running ./bin/importmap

pin "application"
pin "tailwindcss-stimulus-components" # @6.1.3
pin "@hotwired/stimulus", to: "@hotwired--stimulus.js" # @3.2.2
pin "@hotwired/stimulus-loading", to: "stimulus-loading.js"
pin_all_from "app/javascript/controllers", under: "controllers"
pin "el-transition" # @0.0.7
pin "@hotwired/turbo-rails", to: "turbo.min.js"
pin "font-awesome", to: "https://kit.fontawesome.com/475d26a4b1.js", preload: true
pin "@stimulus-components/notification", to: "@stimulus-components--notification.js" # @3.0.0
pin "stimulus-use" # @0.52.3
pin "@stimulus-components/dialog", to: "@stimulus-components--dialog.js" # @1.0.1
