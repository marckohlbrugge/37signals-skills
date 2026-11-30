require "bundler/setup"
require "commonmarker"
require "digest"
require "erb"
require "fileutils"
require "json"
require "net/http"
require "open3"
require "tmpdir"
require "yaml"

ROOT = File.expand_path("..", __dir__)
OUT = File.join(ROOT, "_site")
SITE_URL = "https://marc.md"
REPO = "marckohlbrugge/skills"
OG_W = 2400
OG_H = 1260
OG_PAD_X = 160
OG_SAFE_BOTTOM = 140
FONT_REGULAR = File.join(__dir__, "fonts", "IBMPlexMono-Regular.ttf")
FONT_SEMIBOLD = File.join(__dir__, "fonts", "IBMPlexMono-SemiBold.ttf")

GROUPS = [
  { key: "rails", title: "Rails", match: /\Arails-/,
    blurb: "General Rails practice for any team." },
  { key: "37signals", title: "37signals", match: /\A(37signals-|dhh\z)/,
    blurb: "How 37signals and DHH write Rails, including the opinions other Rails developers may disagree with. Unofficial, based on their public code and writing.",
    note: "How 37signals and DHH write Rails, opinions included. Unofficial, based on their public code and writing." },
  { key: "design", title: "Design", match: /\Adesign-/,
    blurb: "Product and interface judgment, much of it learned from how Linear's design team works." },
  { key: "workflow", title: "Workflow", match: /\Apr-/,
    blurb: "How I like agents to hand work back to me." },
  { key: "x", title: "X", match: /\Asearch-x\z/,
    blurb: "Read a post or a profile, and search X. x.com blocks ordinary fetches." }
]

# Promotions shown in the footer. Empty means none.
PROMOS = [
  # { title: "Domain Book", url: "https://getdomainbook.com", text: "More skills, for finding and buying domains." }
]

Skill = Struct.new(:name, :description, :summary, :body, :invocation, :phase, :group, :source, keyword_init: true)

def github_stars
  request = Net::HTTP::Get.new(URI("https://api.github.com/repos/#{REPO}"))
  request["Authorization"] = "Bearer #{ENV["GITHUB_TOKEN"]}" if ENV["GITHUB_TOKEN"]
  response = Net::HTTP.start("api.github.com", 443, use_ssl: true, open_timeout: 5, read_timeout: 5) { |http| http.request(request) }
  JSON.parse(response.body)["stargazers_count"] if response.is_a?(Net::HTTPSuccess)
rescue StandardError => error
  warn "Could not fetch GitHub stars: #{error.message}"
end

def compact_number(number)
  number >= 1000 ? format("%.1fk", number / 1000.0).sub(".0k", "k") : number.to_s
end

def readme_summaries
  File.read(File.join(ROOT, "README.md")).scan(/^\| \[`([^`]+)`\]\([^)]+\) \| (.+?) \| [^|]+ \|$/).to_h
end

def parse_skill(path, summaries)
  raw = File.read(path)
  _, front, body = raw.split(/^---\s*$/, 3)
  meta = YAML.safe_load(front)
  name = meta.fetch("name")
  description = meta.fetch("description").strip
  phase = description[/\A(Foundational|Polish):/, 1]

  Skill.new(
    name:,
    description:,
    summary: summaries.fetch(name) { description.sub(/\A(Foundational|Polish):[^.]*\.\s*/, "")[/\A[^.]+\./] },
    body: body.strip,
    invocation: meta["disable-model-invocation"] ? "Run as /#{name}" : "Loads automatically when relevant",
    phase:,
    group: GROUPS.find { |g| g[:match].match?(name) } || raise("No group for #{name}"),
    source: raw
  )
end

def markdown(text)
  Commonmarker.to_html(text,
    options: { extension: { table: true, strikethrough: true, autolink: true, tasklist: true }, render: { unsafe: false } },
    plugins: { syntax_highlighter: nil })
end

def inline(text)
  ERB::Util.h(text).gsub(/`([^`]+)`/, '<code>\1</code>')
end

def h(text) = ERB::Util.h(text)

def plain(text) = text.gsub("`", "").gsub(/\s+/, " ").strip

def meta_description(text)
  text = plain(text)
  return text if text.length <= 160

  shortened = text[0, 160].sub(/\s+\S*\z/, "")
  "#{shortened}..."
end

def on_path?(name)
  ENV["PATH"].split(File::PATH_SEPARATOR).any? { |dir| File.executable?(File.join(dir, name)) }
end

def imagemagick
  @imagemagick ||= if on_path?("magick")
    { draw: [ "magick" ], identify: [ "magick", "identify" ] }
  elsif on_path?("convert") && on_path?("identify")
    { draw: [ "convert" ], identify: [ "identify" ] }
  else
    raise "ImageMagick is required to build share images"
  end
end

def magick!(*args)
  out, status = Open3.capture2e(*imagemagick[:draw], *args)
  raise "ImageMagick failed: #{out}" unless status.success?
end

def png_size(path)
  out, status = Open3.capture2(*imagemagick[:identify], "-format", "%w %h", path)
  raise "identify failed: #{out}" unless status.success?

  out.split.map(&:to_i)
end

def card_text(text, font:, pointsize:, fill:, width: nil, interline: 0, kerning: 0)
  key = Digest::SHA256.hexdigest([ text, font, pointsize, fill, width, interline, kerning ].join("\0"))[0, 16]
  file = File.join(@card_tmp, "#{key}.png")
  return file if File.exist?(file)

  # Text goes in the argument, not caption:@file. Ubuntu's ImageMagick policy blocks @ reads.
  args = [ "-background", "none", "-fill", fill, "-font", font, "-pointsize", pointsize.to_s ]
  args += [ "-kerning", kerning.to_s ] unless kerning.zero?
  args += width ? [ "-interline-spacing", interline.to_s, "-size", "#{width}x", "caption:#{text}" ] : [ "label:#{text}" ]
  magick!(*args, file)
  file
end

# "marc.md" is painted gray, then "marc" in black on top, so the dot and md stay gray.
def wordmark(pointsize, kerning)
  full = card_text("marc.md", font: FONT_SEMIBOLD, pointsize:, fill: "#9a9994", kerning:)
  marc = card_text("marc", font: FONT_SEMIBOLD, pointsize:, fill: "#1a1a19", kerning:)
  file = File.join(@card_tmp, "wordmark-#{pointsize}.png")
  magick!(full, marc, "-geometry", "+0+0", "-composite", file)
  file
end

def compose_card(layers, dest)
  FileUtils.mkdir_p(File.dirname(dest))
  args = [ "-depth", "8", "-size", "#{OG_W}x#{OG_H}", "xc:#fcfcfb" ]
  layers.each do |png, x, y|
    args += [ png, "-geometry", "+#{x}+#{y}", "-composite" ]
  end
  magick!(*args, "PNG24:#{dest}")
end

def place_block(heights, gaps)
  block = heights.each_with_index.sum { |height, i| height + gaps[i] }
  top = (OG_H - OG_SAFE_BOTTOM - block) / 2
  raise "Share image is taller than the card" if top < 80

  y = top
  heights.each_with_index.map do |height, i|
    here = y
    y += height + gaps[i]
    here
  end
end

def share_home(dest)
  mark = wordmark(268, (-0.04 * 268).round)
  lede = card_text("The skills I give my coding agents.\nRails, design, and how they hand work back.",
    font: FONT_REGULAR, pointsize: 58, fill: "#6b6a66", width: 2000, interline: 16)
  _, mark_h = png_size(mark)
  _, lede_h = png_size(lede)
  mark_y, lede_y = place_block([ mark_h, lede_h ], [ 72, 0 ])
  compose_card([ [ mark, OG_PAD_X, mark_y ], [ lede, OG_PAD_X + 4, lede_y ] ], dest)
end

def share_skill(name, summary, dest)
  pointsize = [ 176, (1960 * 100) / png_size(card_text(name, font: FONT_SEMIBOLD, pointsize: 100, fill: "#1a1a19")).first ].min
  title = card_text(name, font: FONT_SEMIBOLD, pointsize:, fill: "#1a1a19")
  body = card_text(summary, font: FONT_REGULAR, pointsize: 56, fill: "#6b6a66", width: OG_W - OG_PAD_X * 2, interline: 18)
  mark = wordmark(48, (-0.03 * 48).round)
  _, mark_h = png_size(mark)
  _, title_h = png_size(title)
  _, body_h = png_size(body)
  mark_y, title_y, body_y = place_block([ mark_h, title_h, body_h ], [ 64, 48, 0 ])
  compose_card([ [ mark, OG_PAD_X, mark_y ], [ title, OG_PAD_X, title_y ], [ body, OG_PAD_X, body_y ] ], dest)
end

def share_version(*parts) = Digest::SHA256.hexdigest(parts.join("\n"))[0, 8]

def render(template, **locals)
  ERB.new(File.read(File.join(__dir__, "templates", "#{template}.html.erb")), trim_mode: "-")
    .result_with_hash(locals.merge(site_url: SITE_URL, repo: REPO, promos: PROMOS, stars: STARS))
end

def page(title:, description:, path:, body:, image: nil)
  render("layout", title:, description:, canonical: "#{SITE_URL}#{path}", image:, body:)
end

def write(path, content)
  file = File.join(OUT, path)
  FileUtils.mkdir_p(File.dirname(file))
  File.write(file, content)
end

STARS = github_stars&.then { compact_number(it) }
summaries = readme_summaries
skills = Dir[File.join(ROOT, "skills", "*", "SKILL.md")].sort.map { |path| parse_skill(path, summaries) }
grouped = GROUPS.map { |group| [ group, skills.select { |s| s[:group] == group } ] }.reject { |_, list| list.empty? }

FileUtils.rm_rf(OUT)
FileUtils.mkdir_p(OUT)
FileUtils.cp_r(File.join(__dir__, "public", "."), OUT)

home_description = "The skills I give my coding agents: Rails, 37signals-style Rails, product design, pull requests, and X. Free to install."

Dir.mktmpdir("marc-md-cards") do |dir|
  @card_tmp = dir
  share_home(File.join(OUT, "og", "home.png"))

  write "index.html", page(
    title: "marc.md · Agent skills by Marc Köhlbrugge",
    description: home_description,
    path: "/",
    image: { url: "#{SITE_URL}/og/home.png?v=#{share_version(home_description)}", alt: "marc.md. The skills I give my coding agents." },
    body: render("index", grouped:, count: skills.size)
  )

  skills.each do |skill|
    summary = plain(skill.summary)
    share_skill(skill.name, summary, File.join(OUT, "og", "#{skill.name}.png"))
    write "#{skill.name}.md", skill.source
    write "#{skill.name}/index.html", page(
      title: "#{skill.name} · marc.md",
      description: meta_description(summary),
      path: "/#{skill.name}",
      image: { url: "#{SITE_URL}/og/#{skill.name}.png?v=#{share_version(skill.name, summary)}", alt: "#{skill.name}. #{summary}" },
      body: render("skill", skill:, content: markdown(skill.body))
    )
  end
ensure
  @card_tmp = nil
end

write "404.html", page(title: "Not found · marc.md", description: "Page not found.", path: "/404", body: render("not_found"))

write "llms.txt", <<~TXT
  # marc.md

  > Agent skills by Marc Köhlbrugge. Each skill is a single SKILL.md file; install one by saving it to your agent's skills folder, e.g. ~/.claude/skills/<name>/SKILL.md.

  #{grouped.map { |group, list| "## #{group[:title]}\n\n" + list.map { |s| "- [#{s.name}](#{SITE_URL}/#{s.name}.md): #{s.summary.gsub('`', '')}" }.join("\n") }.join("\n\n")}
TXT

home = File.read(File.join(OUT, "index.html"))
raise "Homepage is missing its share image" unless home.include?("summary_large_image") && home.include?("#{SITE_URL}/og/home.png")

sample = File.read(File.join(OUT, "#{skills.first.name}/index.html"))
raise "Skill page is missing its share image" unless sample.include?("#{SITE_URL}/og/#{skills.first.name}.png")

missing = File.read(File.join(OUT, "404.html"))
raise "The 404 page should be a text preview" if missing.include?("og:image") || missing.include?("summary_large_image")

puts "Built #{skills.size} skills into #{OUT}"
