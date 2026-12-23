# A Markdown post can start with a single "# Title" instead of YAML.
Jekyll::Hooks.register :site, :post_read do |site|
  site.posts.docs.each do |post|
    next unless %w[.md .markdown].include?(post.extname.downcase)
    next unless post.data['title'] == Jekyll::Utils.titleize_slug(post.data['slug'])

    heading = post.content.match(/\A(?:[ \t]*\r?\n)* {0,3}#[ \t]+(\S[^\r\n]*)(?:\r?\n|\z)/)
    next unless heading

    post.data['title'] = heading[1].strip
    post.content = heading.post_match.sub(/\A(?:[ \t]*\r?\n)+/, '')
    # Jekyll built the default excerpt before we removed the heading.
    post.data['excerpt'] = Jekyll::Excerpt.new(post) if post.data['excerpt'].is_a?(Jekyll::Excerpt)
  end
end
