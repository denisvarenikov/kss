require 'kss/comment_parser'
require 'kss/modifier'
require 'kss/parser'
require 'kss/section'
require 'kss/version'

module Kss
  STYLEGUIDE_PATTERN    = (/(?<!No )Styleguide [[:alnum:]]/i).freeze
  COMPATIBILITY_PATTERN = (/Compatib(?:le in |ility )(untested|.*)/i).freeze
end
