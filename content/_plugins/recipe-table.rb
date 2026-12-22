# Turns a recipe's "steps" front matter into a table, read left to right.
# Each step lists what goes into it: ingredients, or earlier steps.
#
#   steps:
#     Bake for 30 minutes:
#       - Whisk:
#           - 2 eggs
#           - 100g sugar
#       - 200g flour
#
# Use {{ page.steps | recipe }} in the article.

module RecipeTable
  def recipe(steps)
    rows = [[]]
    fill(steps, width(steps), rows)
    body = rows.reject(&:empty?).map { |cells| "<tr>#{cells.join}</tr>" }.join
    %(<div class="recipe" tabindex="0" role="region" aria-label="Recipe steps"><table>#{body}</table></div>)
  end

  private

  # Columns a step needs: its own, plus its widest input
  def width(node)
    node.is_a?(Hash) ? 1 + node.values.first.map { |n| width(n) }.max : 1
  end

  # Adds a node's cells to the rows and returns how many rows it used.
  # A node with columns to spare stretches to meet the step that uses it.
  def fill(node, columns, rows)
    unless node.is_a?(Hash)
      rows.last << %(<th scope="row" colspan="#{columns}">#{CGI.escapeHTML(node.to_s)}</th>)
      rows << []
      return 1
    end
    step, inputs = node.first
    inner = width(node) - 1
    first = rows.last
    used = inputs.sum { |n| fill(n, inner, rows) }
    first << %(<td rowspan="#{used}" colspan="#{columns - inner}">#{CGI.escapeHTML(step)}</td>)
    used
  end
end

Liquid::Template.register_filter(RecipeTable)
