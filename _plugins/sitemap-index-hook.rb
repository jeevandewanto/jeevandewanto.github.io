# frozen_string_literal: true

# Publishes the generated sitemap as sitemap_index.xml, the address given in
# robots.txt. jekyll-sitemap can only write sitemap.xml, so this copies it after
# each build. sitemap.xml stays, because it was already submitted to Google.

require "fileutils"

Jekyll::Hooks.register :site, :post_write do |site|
  sitemap = File.join(site.dest, "sitemap.xml")
  FileUtils.cp(sitemap, File.join(site.dest, "sitemap_index.xml")) if File.file?(sitemap)
end
