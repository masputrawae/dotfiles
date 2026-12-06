;; extends

(call_expression
  function: (identifier) @_tag
  arguments: (template_string) @injection.content
  (#eq? @_tag "css")
  (#set! injection.language "css")
  (#set! injection.include-children))
