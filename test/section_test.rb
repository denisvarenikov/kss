require 'test/helper'

class SectionTest < Kss::Test

  def setup
    @comment_text = <<comment
# Form Button

Your standard form button.

:hover    - Highlights when hovering.
:disabled - Dims the button when disabled.
.primary  - Indicates button is the primary action.
.smaller  - A smaller button

Styleguide 2.1.1.
comment

    @mixin_comment_text = <<comment
@mixin

A mixin to apply border-radius.

Usage:
@include border-radius(5px);
@include border-radius(2px 4px 2px 4px);

Styleguide Mixins.BorderRadius.
comment

    @section = Kss::Section.new(@comment_text, 'example.css')
    @mixin_section = Kss::Section.new(@mixin_comment_text, 'mixin_example.css')
  end

  test "parses the description" do
    assert_equal "# Form Button\n\nYour standard form button.", @section.description
  end

  test "parses the modifiers" do
    assert_equal 4, @section.modifiers.size
  end

  test "parses a modifier's names" do
    assert_equal ':hover', @section.modifiers.first.name
  end

  test "parses a modifier's description" do
    assert_equal 'Highlights when hovering.', @section.modifiers.first.description
  end

  test "parses the styleguide reference" do
    assert_equal '2.1.1', @section.section
  end

  test "parses word phrases as styleguide references" do
    @comment_text.gsub!('2.1.1', 'Buttons - Truly Lime')
    section = Kss::Section.new(@comment_text, 'example.css')
    assert_equal 'Buttons - Truly Lime', @section.section
  end

  # tests for the mixin_section example

  test "parses the section type as the first line prefixed with @" do
    assert_equal "@mixin", @mixin_section.type
  end

  test "parses the section usage examples" do
    assert_equal ["@include border-radius(5px);", "@include border-radius(2px 4px 2px 4px);"], @mixin_section.usage
  end

  test "parses the description for the mixin example" do
    assert_equal "A mixin to apply border-radius.", @mixin_section.description
  end

  test "parses the styleguide reference for the mixin example" do
    assert_equal 'Mixins.BorderRadius', @mixin_section.section
  end
end
