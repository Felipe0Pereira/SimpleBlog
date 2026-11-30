class SetDefaultLikesOnComments < ActiveRecord::Migration[8.1]
  def change
    change_column_default :comments, :likes, 0

    Comment.update_all(likes: 0)
  end
end