class CodeGenerator
  ALPHABET = ("a".."z").to_a + ("A".."Z").to_a + ("0".."9").to_a

  def self.generate(length = 6)
    loop do
      code = length.times.map { ALPHABET.sample }.join
      break code unless ShortUrl.exists?(short_code: code)
    end
  end
end