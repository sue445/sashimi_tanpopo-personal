def indent(content, amount)
  result = ""
  content.each_line do |line|
    result << " " * amount + line
  end
  result
end
