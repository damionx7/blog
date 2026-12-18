---
title: Importing facebook birthdays in ics calendar format
date: 2020-03-15
authors: [dax7]
slug: importing-facebook-birthdays
categories: [Hacking]
---

[Facebook has removed](https://www.digitaltrends.com/news/facebook-removes-friends-birthday-export/) the ability to subscribe to ical for birthdays of your friends.. It was a really useful feature and I wanted to export facebook birthdays. So, here's what I did. 

<!-- more -->

- Go to facebook [birthdays url](https://www.facebook.com/events/birthdays/).
- Using this [python script](https://github.com/damionx7/facebook_birthday_export) export facebook birthdays in csv format.
- Then using this [website](https://manas.tungare.name/software/csv-to-ical/) convert csv to ical.
- Finally import the ical file in calendar. 

Possible alternate solutions:
<https://github.com/mobeigi/fb2cal>