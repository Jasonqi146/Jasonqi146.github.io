---
layout: default
permalink: /blog/
title: Blog
description: Notes and essays by Zhengyang Qi.
nav: true
nav_order: 5
---

<div class="post">
  <header class="post-header blog-heading">
    <h1 class="post-title">{{ page.title }}</h1>
    <a class="text-link" href="{{ '/feed.xml' | relative_url }}" type="application/atom+xml">Subscribe via RSS</a>
  </header>

{% include blog_posts.liquid posts=site.posts %}

</div>
