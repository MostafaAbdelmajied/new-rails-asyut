# Clear existing data
PostEditor.destroy_all
Post.destroy_all
User.destroy_all

# Users
ahmed = User.create!(
  name: "Ahmed",
  email: "ahmed@example.com"
)

ali = User.create!(
  name: "Ali",
  email: "ali@example.com"
)

mostafa = User.create!(
  name: "Mostafa",
  email: "mostafa@example.com"
)

# Posts
post1 = Post.create!(
  title: "Rails Associations",
  body: "Learning Active Record associations",
  creator: ahmed
)

post2 = Post.create!(
  title: "Ruby Basics",
  body: "Variables, methods, and classes",
  creator: ali
)

# Editors
PostEditor.create!(
  post: post1,
  editor: ali
)

PostEditor.create!(
  post: post1,
  editor: mostafa
)

PostEditor.create!(
  post: post2,
  editor: ahmed
)

puts "Seed data created successfully!"
puts "Users: #{User.count}"
puts "Posts: #{Post.count}"
puts "Post Editors: #{PostEditor.count}"