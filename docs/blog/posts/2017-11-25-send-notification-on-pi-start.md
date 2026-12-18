---
title: Send Notification on Respberry pi Start to android
date: 2017-11-25
authors: [dax7]
slug: send-notification-on-pi-start
categories: [Hacking]
---

Python Script to send notification on raspberry pi startup  

<!-- more -->
```sh
from pushover import Client
import time
import urllib2

def wait_for_internet_connection():
    while True:
        try:        
       response =    urllib2.urlopen('https://google.com',timeout=1)
          return
        except urllib2.URLError:
            pass

def main():
	Client().send_message("Started OSMC", title="Yo Master!")    

wait_for_internet_connection()
main()
```

Add following line to crontab 

```sh
@reboot python /path/to/python/script
```


* The python script will wait for the network connection to establish and then execute the command
* You need [Python-Pushover](https://github.com/Thibauth/python-pushover) pip package 
* Setup your default pushover settings in `~/.pushoverrc`` file