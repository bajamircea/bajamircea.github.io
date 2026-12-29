#!/usr/bin/env ruby

require 'fileutils'

class Svg
  def initialize(name, attrs={}, nodes=[], text=[])
    @name = name
    @attrs = attrs
    @nodes = nodes
    @text = text
  end

  def render(indent = 0, block = true)
    result = []

    if block
      result.push(element_indent(indent))
    end
    result.push("<#{@name}")
    rendered_attrs = render_attrs()
    result.push(" ") unless rendered_attrs.empty?
    result.push(rendered_attrs)
    if @text.empty? && @nodes.empty?
      result.push("/>")
    else
      result.push(">")
      block_children = block
      if block_children
        unless @text.empty?
          unless @text.first.end_with?("\n") || @text.last.end_with?("\n")
            block_children = false
          end
        end
      end
      result.push(render_contents(indent, block_children))
      if block_children && (!@nodes.empty? || (!@text.empty? && @text.last.end_with?("\n")))
        result.push(element_indent(indent))
      end
      result.push("</#{@name}>")
    end

    result.join()
  end

  def add_node(name, attrs={}, &block)
    name = name.to_s.tr("_", "-")
    node = Svg.new(name, attrs)
    @nodes.push(node)
    node.build(&block) if block_given?
    node
  end

  def method_missing(method_name, *args, &block)
    add_node(method_name, *args, &block)
  end

  def respond_to_missing?(method_name, include_private = false)
    true
  end

  def add_text(text)
    @text.push(text)
    self
  end

  def build(&block)
    self.instance_eval(&block)
  end

  private

  def element_indent(indent)
    " " * (2 * indent)
  end

  def render_attrs
    result = @attrs.map do |key, value|
      key = key.to_s.tr("_", "-")
      "#{key}=\"#{value}\""
    end

    result.join(" ")
  end

  def render_contents(indent, block_children)
    result = []
    unless @text.empty?
      result.push("\n") if @text.first.end_with?("\n")
      lines = @text[0...-1].map { |t| t.chomp } + [@text.last]
      result.push(lines.join("\n"))
    end

    unless @nodes.empty?
      if block_children
        cont = (!@text.empty? && @text.last.end_with?("\n")) ? [] : [""]
        cont.concat(@nodes.map{|item| item.render(indent + 1)})
        cont.push("")
        result.push(cont.join("\n"))
      else
        result.push(@nodes.map{|item| item.render(0, false)}.join())
      end
    end

    result.join()
  end
end

def svg(attrs={}, &block)
  node = Svg.new("svg", {
    xmlns: "http://www.w3.org/2000/svg"
    }.merge(attrs))
  node.build(&block) if block_given?
  node
end

def save_to_file(folder, file, contents)
  FileUtils.mkdir_p(folder)
  path = File.join(folder, file)
  puts(path)
  File.write(path, contents)
end

