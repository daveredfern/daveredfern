# Wraps each h2 and what follows it in a section, so the heading can sit in
# its own column and stay in view while its section scrolls past.
#
# Use {{ html | sections }} in a layout.

module Sections
  def sections(html)
    intro, *rest = html.split(/(?=<h2[ >])/)
    rest.map! { |part| part.sub(%r{\A(<h2.*?</h2>)(.*)\z}m, '<section>\1<div>\2</div></section>') }
    [intro, *rest].join
  end
end

Liquid::Template.register_filter(Sections)
