# frozen_string_literal: true

# Parts of the core features examples can be skipped like so:
#   it_behaves_like "having working core features", skip_examples: %i[login likes]
#
# List of keywords for skipping examples:
# login, likes, profile, topics, topics:read, topics:reply, topics:create,
# search, search:quick_search, search:full_page
#
# For more details, see https://meta.discourse.org/t/-/361381
RSpec.describe "Core features" do
  before { upload_theme_or_component }

  # KUU 默认打开个人资料；core 示例重复点击已选中的标签会直接跳转并关闭菜单。
  # 下方按主题的实际入口覆盖同样的资料页流程，其他 core 示例保持原样。
  it_behaves_like "having working core features", skip_examples: %i[profile]

  describe "profile navigation" do
    fab!(:user, :active_user)
    fab!(:other_user, :user)

    before { UserStat.update_all(post_count: 1) }

    it "shows another user's profile and Activity tab to visitors" do
      visit("/u/#{other_user.username}/summary")
      expect(page).to have_content(other_user.name)
      expect(page).to have_content("Activity")
    end

    it "opens the signed-in user's summary from the default profile menu" do
      sign_in(user)
      visit("/u/#{other_user.username}/summary")
      expect(page).to have_content(other_user.name)
      expect(page).to have_content("Message")

      find(".header-dropdown-toggle.current-user").click
      expect(page).to have_css("#user-menu-button-profile[aria-selected='true']")
      find("#quick-access-profile .summary a").click
      expect(page).to have_current_path("/u/#{user.username}/summary")
      expect(page).to have_content(user.name)
      expect(page).to have_content("Preferences")
    end
  end
end
