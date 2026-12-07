# Longabia, Justine C.

### INF-247

### 2024-1003624

## Lab Activity 1: File Structuring | Design Pattern

**Discussion:**
For the image, I changed the `hasImage` true/false in `newsfeed_card.dart` into an `imagePath` instead. If I give a post an image path, it shows the picture using `Image.asset`. If I don't, the card just skips the image part so there's no empty space. This makes the card dynamic because I only need to add or remove the image path in `newsfeed_screen.dart` to decide if a post has a picture or not. I also added an `errorBuilder` so if the image can't load, it shows a placeholder instead of crashing.

For the profile picture, I made a separate `ProfileAvatar` widget using `CircleAvatar`. It shows the user's photo if there is one, and if there's none, it shows their initials instead.

Lastly, I moved the Like, Comment and Share buttons into their own widget called `PostActions`, and each button uses a reusable `ActionButton` widget. Tapping Like turns it blue and adds one to the count. If you long-press Like, a small picker shows up with Like, Love and Haha reactions, and the button changes to whichever one you pick.

## Lab Activity 2: List Widgets

**Discussion:**
To keep the posts and notifications manageable, I moved all the sample data into one file, `data/dummy_data.dart`. It has a `Post` class and an `AppNotification` class, plus a list of 10 posts and a list of 20 notifications. The screens don't hardcode any cards anymore. `NewsFeedScreen` uses `ListView.builder` and `NotificationScreen` uses `ListView.separated`, and both just loop over the list. The builder only creates the items that are visible on screen, so it stays fast even with more data. If I want to add a post or a notification, I only add one entry to the list.

**Enhancement 1 – Dynamic posts:** Each post has its own number of likes and comments. For the date, every post has a `daysAgo` value, and the app subtracts it from today's date. A small `formatPostDate` function turns it into "Today", "Yesterday" or something like "November 27", so the dates stay correct whenever the app runs. For images there are three cases: a post with an `imagePath` shows the picture, a post with `hasPlaceholder: true` shows a `Placeholder` box, and a post with neither shows only text.

**Enhancement 2 – Dynamic AppBar title:** `HomeScreen` keeps a list of titles, one per page, and picks one with `_selectedIndex`. On Home it shows the app name in the Klavika logo font. On the other pages it shows the page name, and the Friends and Notifications titles also show the count, e.g. "Notifications (20)", which is computed from the list length.

**Enhancement 3 – More BottomNavigationBarItems:** I added Friends and Profile, so there are now 4 tabs: Home, Friends, Notifications and Profile. Each tab has its own screen inside the `PageView`.

**Enhancement 4 – App name:** I renamed the app to **tropahan** (from "tropa", Filipino slang for a group of friends), both in the AppBar and in `main.dart`.

**Enhancement 5 – Color palette:** I picked one of the palettes from the sample color palettes link given in the lab instructions (the Uxintace palette) and used it to replace the Facebook blue. It has six colors: #03122F (midnight navy) for titles and icons, #19305C (navy) as the main color for the logo, selected tab and Like button, #413B61 (dusky purple) as the secondary color, #AE7DAC (soft plum) for avatars and placeholders, #F3DADF (blush pink) for the background, and #F1916D (coral) as the accent for buttons. I put all of them in `constants.dart` and renamed the constants from `FB_` to `APP_` so they're no longer tied to Facebook.

**Challenges:**
- Flutter already has a class called `Notification`, so my widget clashed with it. I fixed this by importing my file with `as notif` and using `notif.Notification`.
- A long notification description overflowed the row. I wrapped the text column in `Expanded` so the text wraps.
- With 4 bottom nav items, `BottomNavigationBar` switches to "shifting" mode and the icons turn white. Setting `type: BottomNavigationBarType.fixed` fixed it.
- Hardcoded dates like "October 11" go out of date, so I compute each date from `daysAgo` instead.

## Lab Activity 3: Layout Widgets

**Discussion:**
For this lab I added a Profile screen. I renamed `newsfeed_card.dart` to `post_card.dart` and `notification.dart` to `custom_info.dart` since they're not just for the newsfeed and notifications anymore. I also added `custom_button.dart`, which can be an elevated, outlined or text button, and I used it for the Follow and Message buttons.

**How I integrated the widgets into another screen:** The profile has a `TabBar` with Posts, About and Photos, and each tab has its own method. Instead of making new widgets, I reused the ones I already had: the Posts tab uses `PostCard` (same as the newsfeed), the About tab uses `CustomInformation` (same as the notifications), and the pictures use my `AppImage` and `ProfileAvatar` widgets. Everything still gets its data from `data/dummy_data.dart`.

**Enhancement 1 – My name and images:** The profile shows my name from `MY_NAME` in `constants.dart`. I made an `AppImage` widget that uses `Image.network` if the value starts with `http`, `Image.asset` if it's a file path, and shows a fallback if it's empty or fails to load. Profile pictures fall back to initials and post images fall back to a `Placeholder`.

**Enhancement 2 – Followers and following:** I set `myFollowers` and `myFollowing` to 1,000, and a `formatCount` function shows them as "1K".

**Enhancement 3 – Wall posts:** The Posts tab reuses `PostCard` and only shows posts where `userName == MY_NAME`.

**Enhancement 4 – About tab:** It shows rows about me using `CustomInformation`: my school (with a photo of the NU building), where I live, my interests and my birthday. I added an optional `icon` so a row can show an icon instead of a picture.

**Enhancement 5 – Photos tab:** I used `GridView.count` with 3 columns for my photos. Most are assets, two are from the internet, and one is empty to show the fallback. Tapping a photo opens it bigger.

**Challenges:**
- The starter code put the `TabBarView` in a box that was 2000 pixels tall, so I could scroll forever into empty space. I fixed it by saving the selected tab with `setState` and only showing that tab, and I gave the `GridView` `shrinkWrap: true`.
- Facebook photo links didn't work with `Image.network`, so I saved my photos in `assets/images` instead.
- After renaming files, hot reload didn't pick up the changes, so I had to stop and run the app again.

**AI use:** I used Claude (an AI assistant) as a coding helper for this lab, mainly to plan the structure and write parts of the code. I chose and customized the content myself (my name, About details, follower counts, photos and posts), ran and tested the app on the emulator, and took all the screenshots.
