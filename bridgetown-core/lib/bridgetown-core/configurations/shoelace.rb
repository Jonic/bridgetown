# frozen_string_literal: true

say_status :shoelace, "Installing Shoelace..."
say_status :alert, "Shoelace has been superceded by Web Awesome (https://webawesome.com)", :red

Bridgetown::Commands::Configure.start(["webawesome"])
