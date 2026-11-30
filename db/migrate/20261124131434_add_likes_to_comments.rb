class AddLikesToComments < ActiveRecord::Migration[8.1]
  def change
    add_column :comments, :likes, :integer

    add_check_constraint :comments, "likes >= 0", name: "likes_nao_negativos"
  end
end