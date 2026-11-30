require "bundler/setup"
require "commonmarker"
require "erb"
require "fileutils"
require "json"
require "net/http"
require "yaml"

ROOT = File.expand_path("..", __dir__)
OUT = File.join(ROOT, "_site")
SITE_URL = "https://marc.md"
REPO = "marckohlbrugge/skills"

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

def render(template, **locals)
  ERB.new(File.read(File.join(__dir__, "templates", "#{template}.html.erb")), trim_mode: "-")
    .result_with_hash(locals.merge(site_url: SITE_URL, repo: REPO, promos: PROMOS, stars: STARS))
end

def page(title:, description:, path:, body:)
  render("layout", title:, description:, canonical: "#{SITE_URL}#{path}", body:)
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

write "index.html", page(
  title: "marc.md · Agent skills by Marc Köhlbrugge",
  description: "The skills I give my coding agents: Rails, 37signals-style Rails, product design, pull requests, and X. Free to install.",
  path: "/",
  body: render("index", grouped:, count: skills.size)
)

skills.each do |skill|
  write "#{skill.name}.md", skill.source
  write "#{skill.name}/index.html", page(
    title: "#{skill.name} · marc.md",
    description: skill.summary.gsub("`", ""),
    path: "/#{skill.name}",
    body: render("skill", skill:, content: markdown(skill.body))
  )
end

write "404.html", page(title: "Not found · marc.md", description: "Page not found.", path: "/404", body: render("not_found"))

write "llms.txt", <<~TXT
  # marc.md

  > Agent skills by Marc Köhlbrugge. Each skill is a single SKILL.md file; install one by saving it to your agent's skills folder, e.g. ~/.claude/skills/<name>/SKILL.md.

  #{grouped.map { |group, list| "## #{group[:title]}\n\n" + list.map { |s| "- [#{s.name}](#{SITE_URL}/#{s.name}.md): #{s.summary.gsub('`', '')}" }.join("\n") }.join("\n\n")}
TXT

puts "Built #{skills.size} skills into #{OUT}"
