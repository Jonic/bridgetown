# frozen_string_literal: true

say_status :webawesome, "Installing Web Awesome..."

add_npm_package "@awesome.me/webawesome"

stylesheet_import = <<~CSS
  /*
    Import the base Web Awesome styles.
    To use a different theme, include your preferred theme *in addition to* the default theme.
  */
  @import "@awesome.me/webawesome/dist/styles/webawesome.css";

CSS

if File.exist?("frontend/styles/index.css")
  prepend_to_file "frontend/styles/index.css", stylesheet_import
elsif File.exist?("frontend/styles/index.scss")
  prepend_to_file "frontend/styles/index.scss", stylesheet_import
else
  say "\nPlease add the following lines to your CSS index file:"
  say stylesheet_import
end

say 'Adding Web Awesome to "frontend/javascript/index.js"...', :magenta

javascript_import do
  <<~JS

    // Example Web Awesome components. Mix 'n' match however you like!
    //
    // Web Awesome does not a provide a single import with all Web Awesome components.
    // Instead, you must "cherry pick" the components you want to use.
    //
    // See https://webawesome.com/docs/components/ for more
    import "@awesome.me/webawesome/dist/components/button/button.js"
    import "@awesome.me/webawesome/dist/components/icon/icon.js"
    import "@awesome.me/webawesome/dist/components/spinner/spinner.js"

    // Use the public icons folder:
    import { setBasePath } from "@awesome.me/webawesome/dist/webawesome.js"
    setBasePath("/webawesome-assets")
  JS
end

say "Updating frontend build commands...", :magenta

insert_into_file "package.json", before: '    "esbuild": "node' do
  <<-JS
  "webawesome:copy-assets": "mkdir -p src/webawesome-assets && cp -r node_modules/@awesome.me/webawesome/dist src/webawesome-assets",
  JS
end

gsub_file "package.json", %r{"esbuild": "node},
          '"esbuild": "npm run webawesome:copy-assets && node'
gsub_file "package.json", %r{"esbuild-dev": "node},
          '"esbuild-dev": "npm run webawesome:copy-assets && node'

if File.exist?(".gitignore")
  append_to_file ".gitignore" do
    <<~FILES

      src/webawesome-assets
    FILES
  end
end

say_status :webawesome, "Web Awesome is now configured!"

say 'For further reading, check out "https://webawesome.com"', :blue
