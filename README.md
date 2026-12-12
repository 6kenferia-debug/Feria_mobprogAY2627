## Mobile Programming course


## Run the web app

To start the app:
1. Ctrl + Shift + D
2. Click feria_mobprog (Web:8000)
3. Press run or F5 and wait for it to load



## General Changes
LabAct 1:
1. Enhancement 1: Use widget for the area of images.
2. Enhancement 2: Use or change avatar for user profile image.
3. Enhancement 3: Change the like and comment icon button into widget based. [you can disregard the reaction just number of likes]

LabAct 2: 
1. Enhancement 1: Create a dynamic post with these considerations:
    - Assigning number of values
    - Assigning date in every post
    - Whether a post has a placeholder or none.
2. Enhancement 2: Create a dynamic Appbar title
3. Enhancement 3: Add more BottomNaviagationBar Item
4. Enhancement 4: Change the App name into your own social media application name.
5. Enhancement 5: Change the color palette based on your prefeerence. You can use color palette link as your reference

LabAct 3:
1. Enhancement 1: Customize the profile name into your name (Ken Feria). make the newsfeed_screen and notification_screen can handle asset image and network image. Make sure it has fallback when the value is empty.
2. Enhancement 2: Customize the number of followers and number of following.
3. Enhancement 3: Reuse the formerly known newsfeed_card to recreate wall post or profile post
4. Enhancement 4: Create an about tab, (Relatively about you). Can be based on your facebook as well
5. Enhancement 5: using GridView class - widgets library - dart API to create the photos tab

LabAct4:
1. Enhancement 1: Make your PostCard clickable [same as the Notification]
2. Enhancement 2; Revise your Notification icon as image [person icon if no image]
3. Enhancement 3: Number of likes on DetailScreen will increment when like button was clicked.

## Discussions:
## Lab Activity 1: Discussion
I updated the newsfeed with the requested posts and profile pictures. The post
card displays each user's profile image and has Like and Comment buttons.
The like number is shown beside the Like button. and each post has a profile beside the write a comment to distinguish whose account it is currently using.

I used Flutter's `Image` widget to show a post image. Each post can have its own
image path, such as `assets/images/food_date.jpg`. The `hasImages` value tells
the card whether to show the image. If it is true, the card shows the image
from its path. If it is false or not set, no image is shown. This lets the
newsfeed display posts have images or not.

## Lab Activity 2: Discussion
I created a reusable NewsfeedCard and pass each post’s author, text, date, likes, and optional image paths into it. The newsfeed_screen.dart builds the cards in a scrollable list, so adding another post doesn’t require duplicating its layout. Posts without images or profile photos use conditional display and a default avatar. But the likes update locally in the card which they aren’t saved to a backend.

The notification_screen.dart supplies each notification’s name, description, related post, and time to the reusable NotificationWidget. This keeps notifications visually consistent and makes the list easy to extend. The current notification content is sample data.

## Lab Activity 3: Discussion
I imported the widgets on another screen so that I can use and added them to that screen’s layout, such as placing NewsfeedCard widgets in a ListView or NotificationWidget items in the notifications list. I passed each widget the details it needs, like the name, post text, date, and image path, so the same widget can display different content on different screens. I updated the profile name to Ken Feria and set the follower and following counts to 1.2K and 340. The newsfeed and notifications can show asset or online profile images, with a default icon when an image is missing. I reused the NewsfeedCard widget to display posts on the profile, added an About tab with personal details, and used a two-column GridView to show photos.

The main challenge was supporting different image sources without breaking the layout when a path was empty or invalid. I handled that by distinguishing URLs from asset paths and displaying a fallback icon for missing or failed images. And another challenge was showing different posts in the feed and profile without building the same card twice. I reused the post card and gave it the right details for each screen. I also made the profile tabs scroll smoothly while keeping the tab bar visible.

## Lab Activity 4: Discussion
How I integrated the widgets and the challenges I encountered:
I integrated the widgets by importing them into the screen and adding them to the layout, then passing the required values such as name, post text, date, and image path. The main challenge was making each widget reusable while still showing different content on different screens. I addressed this by using constructor parameters, allowing the feed and profile to provide their own data while using the same post card.
