require "test_helper"

class ClassroomsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @classroom = classrooms(:one)
    @user = users(:one)
    sign_in @user
  end

  # test GET /classrooms
  test "should get index" do
    get classrooms_url
    assert_response :success
    assert_select "h1", "My Classrooms"
  end

  # test GET /classrooms/new
  test "should get new" do
    get new_classroom_url
    assert_response :success
  end

  # test POST /classrooms
  test "should create classroom" do
    assert_difference("Classroom.count") do
      post classrooms_url, params: {
        classroom: {
          name: "New Test Classroom",
          user_id: @user.id
        }
      }
    end

    # after creation, redirect to the newly created classroom page
    assert_redirected_to classroom_url(Classroom.last)
  end

  # test GET /classrooms/:id
  test "should show classroom" do
    get classroom_url(@classroom)
    assert_response :success
    assert_select "h1", /#{@classroom.name}/
  end

  # test GET /classrooms/:id/edit
  test "should get edit" do
    get edit_classroom_url(@classroom)
    assert_response :success
  end

  # test PATCH /classrooms/:id
  test "should update classroom" do
    patch classroom_url(@classroom), params: {
      classroom: {
        name: "Updated Classroom Name",
        user_id: @classroom.user_id
      }
    }
    assert_redirected_to classroom_url(@classroom)

    # verify the changes
    @classroom.reload
    assert_equal "Updated Classroom Name", @classroom.name
  end

  # test DELETE /classrooms/:id
  test "should destroy classroom" do
    assert_difference("Classroom.count", -1) do
      delete classroom_url(@classroom)
    end

    assert_redirected_to classrooms_url
  end

  # test that classroom assignments are displayed on classroom page
  test "should display classroom assignments" do
    get classroom_url(@classroom)
    assert_response :success
    # Check that assignments are displayed
    @classroom.assignments.each do |assignment|
      assert_select "div", text: /#{assignment.title}/
    end
  end
end
