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