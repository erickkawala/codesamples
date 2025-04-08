class CreateCodeSamples < ActiveRecord::Migration[8.0]
  def change
    create_table :code_samples do |t|
      t.string :title
      t.string :language
      t.text :content
      t.text :description
      t.string :author
      t.datetime :published_at
      t.string :tags

      t.timestamps
    end
  end
end
