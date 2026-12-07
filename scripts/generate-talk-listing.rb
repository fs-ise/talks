#!/usr/bin/env ruby

require "yaml"
require "date"

talks = Dir.glob("talks/*/presentation.qmd").sort.map do |source|
  contents = File.read(source, encoding: "UTF-8")
  frontmatter = contents.match(/\A---\r?\n(.*?)\r?\n---(?:\r?\n|\z)/m)
  abort "Missing YAML front matter in #{source}" unless frontmatter

  metadata = YAML.safe_load(frontmatter[1], permitted_classes: [Date, Time], aliases: false) || {}
  title = metadata["title"]
  abort "Missing title in #{source}" unless title.is_a?(String) && !title.empty?

  item = { "title" => title }
  item["subtitle"] = metadata["subtitle"] if metadata.key?("subtitle")

  raw_authors = metadata["author"]
  author_list = raw_authors.is_a?(Array) ? raw_authors : [raw_authors]
  author_names = author_list.compact.map do |author|
    author.is_a?(Hash) ? author["name"] : author
  end
  item["author"] = author_names.compact.join(", ") unless author_names.empty?

  item["path"] = File.join(File.dirname(source), "index.html")
  item
end

File.write("talk-listing.yml", YAML.dump(talks), encoding: "UTF-8")
