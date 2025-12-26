module Jekyll
  class CodePreviewBlock < Liquid::Block
    def initialize(tag_name, markup, tokens)
      super
      @markup = markup.strip
    end

    def render(context)
      content = super
      
      # Processar blocos de código HTML com preview
      if content =~ /```html:preview\s+(.*?)\s+```/m
        code = $1
        return <<~HTML
          <div class="code-preview">
            <div class="code-preview-example">
              #{code}
            </div>
            <div class="code-preview-code">
              <pre><code class="language-html">#{code.gsub('<', '&lt;').gsub('>', '&gt;')}</code></pre>
            </div>
          </div>
        HTML
      end
      
      # Processar blocos de código JS com preview
      if content =~ /```js:preview\s+(.*?)\s+```/m
        code = $1
        return <<~HTML
          <div class="code-preview">
            <div class="code-preview-example">
              <script>#{code}</script>
            </div>
            <div class="code-preview-code">
              <pre><code class="language-js">#{code.gsub('<', '&lt;').gsub('>', '&gt;')}</code></pre>
            </div>
          </div>
        HTML
      end
      
      # Se não for um bloco de preview, retornar o conteúdo original
      content
    end
  end
end

Liquid::Template.register_tag('code_preview', Jekyll::CodePreviewBlock) 