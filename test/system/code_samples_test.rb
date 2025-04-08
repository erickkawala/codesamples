require "application_system_test_case"

class CodeSamplesTest < ApplicationSystemTestCase
  setup do
    @code_sample = code_samples(:one)
  end

  test "visiting the index" do
    visit code_samples_url
    assert_selector "h1", text: "Code samples"
  end

  test "should create code sample" do
    visit code_samples_url
    click_on "New code sample"

    fill_in "Author", with: @code_sample.author
    fill_in "Content", with: @code_sample.content
    fill_in "Description", with: @code_sample.description
    fill_in "Language", with: @code_sample.language
    fill_in "Published at", with: @code_sample.published_at
    fill_in "Tags", with: @code_sample.tags
    fill_in "Title", with: @code_sample.title
    click_on "Create Code sample"

    assert_text "Code sample was successfully created"
    click_on "Back"
  end

  test "should update Code sample" do
    visit code_sample_url(@code_sample)
    click_on "Edit this code sample", match: :first

    fill_in "Author", with: @code_sample.author
    fill_in "Content", with: @code_sample.content
    fill_in "Description", with: @code_sample.description
    fill_in "Language", with: @code_sample.language
    fill_in "Published at", with: @code_sample.published_at.to_s
    fill_in "Tags", with: @code_sample.tags
    fill_in "Title", with: @code_sample.title
    click_on "Update Code sample"

    assert_text "Code sample was successfully updated"
    click_on "Back"
  end

  test "should destroy Code sample" do
    visit code_sample_url(@code_sample)
    click_on "Destroy this code sample", match: :first

    assert_text "Code sample was successfully destroyed"
  end
end
