# frozen_string_literal: true

# Gives Home and the menu pages (_tabs/) a real "last updated" date for
# sitemap.xml: the last commit that changed the page or the content it shows.
# Without this, every menu page would be dated to the latest build.
# Posts are handled by posts-lastmod-hook.rb.

require "open3"

# Content that a page shows from other files. A page not listed here is dated
# by its own file only.
PAGE_CONTENT = {
  "index.md"              => %w[_data/profile.yml _data/works.yml _data/photos.yml _research _posts],
  "_tabs/research.md"     => %w[_research _data/works.yml],
  "_tabs/publications.md" => %w[_data/works.yml],
  "_tabs/cv.md"           => %w[_data/cv.yml _data/profile.yml],
  "_tabs/blog.md"         => %w[_posts],
  "_tabs/photos.md"       => %w[_data/photos.yml]
}.freeze

Jekyll::Hooks.register :site, :post_read do |site|
  pages = site.pages.select { |page| page.relative_path == "index.md" }
  pages += site.collections["tabs"].docs

  pages.each do |page|
    next if page.data["last_modified_at"]

    paths = [page.relative_path, *PAGE_CONTENT[page.relative_path]]
    date, status = Open3.capture2("git", "log", "-1", "--format=%cI", "--", *paths, chdir: site.source)
    page.data["last_modified_at"] = date.strip if status.success? && !date.strip.empty?
  end
end
