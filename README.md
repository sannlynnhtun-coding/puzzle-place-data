**Project Name:** Puzzle Place
**Type:** Web-Based Game Application
**Tech Stack:** 
* **Frontend:** React, Tailwind CSS, Lucide React (Icons)
* **Backend:** Express.js / NestJS / ASP.NET Core Web API
* **Database:** MySQL / PostgreSQL / MSSQL

**Project Overview:**
Create a web application called "Puzzle Place". It is a platform where users can create their own "Deal or No Deal" style game events. Other users can join these events and play the game to win prizes. The prizes can be real money amounts, physical items, or "joke/gag" items.

**Core Features & Requirements:**

**1. Database Schema**
Please set up the following tables:

* **Tbl_User:** User authentication and profile information.
* `UserID`, `UserName`, `PasswordHash`, `DisplayName`, `CreatedAt`.


* **Tbl_GameEvent:** Game event templates.
* `EventID`, `CreatorUserID`, `EventName`, `Description`, `IsActive`, `CreatedAt`.


* **Tbl_EventPrizePool:** Prizes for each event.
* `PrizeID`, `EventID`, `PrizeName`, `PrizeValue` (numeric, use 0 for jokes/blanks), `DisplayOrder`, `IsBlank` (boolean).
* *Constraint:* Created prizes are stored in order from Highest Value to Lowest Value.


* **Tbl_GameHistory:** Game play history and results.
* `HistoryID`, `EventID`, `PlayerUserID`, `WonPrizeName`, `WonPrizeValue`, `PlayedAt`.



**2. Feature: Create Game Event (The Template)**

* Allow a user to create a new Event.
* **Prize Input Form:**
* User must input prizes sorted from **Highest Value to Lowest Value**.
* User can define if an item is a "Real Prize" (has value) or a "Joke/Blank" (value is 0).


* **Validation Rules:**
* Must have a minimum of **5 items**.
* Must have at least **1 non-blank** item.
* Allow unlimited maximum items.



**3. Feature: The Gameplay (The Logic)**

* When a player starts a game, fetch the `Prize_Pool` for that event.
* **Important:** The app must **Randomly Shuffle** the prizes and assign them to "Cases" (numbered 1 to N) so the player doesn't know what is inside.
* **Game Phases:**
1. **Pick Case:** Player picks their own case first.
2. **Elimination:** Player picks other cases to open. When opened, reveal the item inside and remove it from the "Remaining Board".
3. **Banker Offer (Algorithm):**
* Calculate the average value of *remaining* unopened prizes.
* Apply a progressive percentage based on how many cases are left:
* Early game: Offer 60% of the average.
* Mid game: Offer 75-85% of the average.
* Final 2 cases: Offer 100% of the average.


* Player can "Deal" (take money) or "No Deal" (continue).


4. **Final Swap:** If player reaches the last 2 cases, ask if they want to **Switch** their case with the last remaining one.
5. **Win:** Save the result to `Game_History`.



**4. Feature: Leaderboard**

* Display a "Global Leaderboard" on the home page.
* Show the **Top 1000** winners based on `won_prize_value`.
* **Filter:** Do not show winners who won items with `0` value (Jokes/Blanks).
* Columns: Rank, Player Name, Event Name, Prize Won, Date.

**5. UI/UX Design**

* **Style:** Clean, modern, and fun.
* **Color Coding:** Use Green for Low Value/Joke items, and Red/Gold for High Value items in the game board display.
* **Animations:** Add suspenseful delays (1-2 seconds) when opening a case or revealing the final prize.