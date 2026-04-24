require "test_helper"

class SupportRecordsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @support_record = support_records(:one)
  end

  test "should get index" do
    get support_records_url
    assert_response :success
  end

  test "should get new" do
    get new_support_record_url
    assert_response :success
  end

  test "should create support_record" do
    assert_difference("SupportRecord.count") do
      post support_records_url, params: { support_record: { category: @support_record.category, child_id: @support_record.child_id, content: @support_record.content, next_action: @support_record.next_action, result: @support_record.result, staff_name: @support_record.staff_name, support_date: @support_record.support_date } }
    end

    assert_redirected_to support_record_url(SupportRecord.last)
  end

  test "should show support_record" do
    get support_record_url(@support_record)
    assert_response :success
  end

  test "should get edit" do
    get edit_support_record_url(@support_record)
    assert_response :success
  end

  test "should update support_record" do
    patch support_record_url(@support_record), params: { support_record: { category: @support_record.category, child_id: @support_record.child_id, content: @support_record.content, next_action: @support_record.next_action, result: @support_record.result, staff_name: @support_record.staff_name, support_date: @support_record.support_date } }
    assert_redirected_to support_record_url(@support_record)
  end

  test "should destroy support_record" do
    assert_difference("SupportRecord.count", -1) do
      delete support_record_url(@support_record)
    end

    assert_redirected_to support_records_url
  end
end
