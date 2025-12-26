module Jekyll
  # Adiciona filtros personalizados ao Jekyll
  module DesignKitFilters
    # Remove o prefixo sl- de uma tag
    def remove_sl_prefix(input)
      input.to_s.gsub(/^sl-/, '')
    end

    # Converte nome de classe para nome de componente
    def class_name_to_component_name(input)
      # Remove 'Sl' do início e adiciona espaços antes de cada letra maiúscula
      name = input.to_s.gsub(/^Sl/, '').gsub(/([A-Z])/, ' \1').strip
      
      # Caso especial para QR Code
      name = 'QR Code' if name == 'Qr Code'
      
      name
    end

    # Remove pipes e espaços do início e fim de uma string
    def trim_pipes(input)
      input.to_s.gsub(/^(\s|\|)/, '').gsub(/(\s|\|)$/, '')
    end
  end

  # Adiciona hooks para processamento de código
  class DesignKitHooks < Jekyll::Generator
    def generate(site)
      # Adiciona dados globais
      site.config['components'] = site.data['components'] if site.data['components']
      
      # Processa páginas de componentes
      site.pages.each do |page|
        if page.data['layout'] == 'component' && page.data['tag']
          # Encontra o componente correspondente nos dados
          component = site.data['components'].find { |c| c['tagName'] == page.data['tag'] }
          page.data['component'] = component if component
        end
      end
    end
  end
end

# Registra os filtros
Liquid::Template.register_filter(Jekyll::DesignKitFilters) 