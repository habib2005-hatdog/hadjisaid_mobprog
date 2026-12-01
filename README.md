# hadjisaid_mobprog

## Lab Activity 2a: Discussion

I used `ListView.builder` to display the posts and notifications efficiently.
Reusable widgets keep list items consistent. I also used a selected index to
keep the navigation and page content in sync. The posts and notifications use
sample data.

## Lab Activity 3: Discussion

The profile screen is integrated into the app's existing `PageView` and bottom
navigation. The same `PostCard` widget is reused for the newsfeed and profile
posts, while `CustomInfo` is shared by the notifications and About tabs.

One challenge was supporting both local asset paths and network URLs without
breaking the layout when an image path is empty or an image fails to load. A
shared `CustomImage` widget handles both sources and displays an appropriate
fallback. The profile's Posts, About, and Photos tabs use a pinned tab bar so
each section remains accessible while scrolling.
