require "test_helper"

class ContactsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get contacts_url

    assert_response :success
  end

  test "should get new" do
    get new_contact_url

    assert_response :success
  end

  test "should create contact" do
    assert_difference("Contact.count", 1) do
      post contacts_url, params: {
        contact: {
          name: "Pedro Lopez",
          email: "pedro@example.com",
          phone: "88776655",
          company: "Empresa ABC"
        }
      }
    end

    assert_redirected_to contacts_url
  end

  test "should not create contact with invalid attributes" do
    assert_no_difference("Contact.count") do
      post contacts_url, params: {
        contact: {
          name: "",
          email: "invalid-email",
          phone: "123"
        }
      }
    end

    assert_response :unprocessable_entity
  end

  test "should update contact" do
    contact = contacts(:one)

    patch contact_url(contact), params: {
      contact: {
        name: "Pedro Lopez"
      }
    }

    assert_redirected_to contacts_url
    assert_equal "Pedro Lopez", contact.reload.name
  end

  test "should destroy contact" do
    contact = contacts(:one)

    assert_difference("Contact.count", -1) do
      delete contact_url(contact)
    end

    assert_redirected_to contacts_url
  end
end