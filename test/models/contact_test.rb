require "test_helper"

class ContactTest < ActiveSupport::TestCase
  test "should be valid with valid attributes" do
    contact = Contact.new(
      name: "Carlos Mendoza",
      email: "carlos@example.com",
      phone: "88881234",
      company: "Empresa ABC"
    )

    assert contact.valid?
  end

  test "should require a name" do
    contact = Contact.new(
      name: "",
      email: "carlos@example.com",
      phone: "88881234"
    )

    assert_not contact.valid?
  end

  test "should require an email" do
    contact = Contact.new(
      name: "Carlos Mendoza",
      email: "",
      phone: "88881234"
    )

    assert_not contact.valid?
  end

  test "should require a valid email format" do
    contact = Contact.new(
      name: "Carlos Mendoza",
      email: "invalid-email",
      phone: "88881234"
    )

    assert_not contact.valid?
  end

  test "should require a phone with exactly 8 digits" do
    contact = Contact.new(
      name: "Carlos Mendoza",
      email: "carlos@example.com",
      phone: "123456789"
    )

    assert_not contact.valid?
  end
end
