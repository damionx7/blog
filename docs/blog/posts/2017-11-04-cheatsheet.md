---
title: Cheatsheet
date: 2017-11-25
authors: [dax7]
slug: cheatsheet
categories: [Hacking, Advice]
---

1. **Add new user and database to Mysql**

    ```sql
    Create database ‘<database>’;
    CREATE USER '<user>'@'localhost' IDENTIFIED BY 'password';
    GRANT ALL PRIVILEGES ON <database>.* TO <user>@‘localhost';
    FLUSH PRIVILEGES;
    ```
<!-- more -->
- Enable logging without restarting

    ```bash
    SET GLOBAL general_log = 'ON';
    SET GLOBAL slow_query_log = 'ON';
    ```

- Disable runtime logging

    ```bash
    SET GLOBAL general_log = 'OFF';
    SET GLOBAL slow_query_log = 'OFF';
    ```

- <https://www.pontikis.net/blog/how-and-when-to-enable-mysql-logs>

2. **List listening ports**

   ```bash
   netstat -plntu | grep -i "listen"
   ```

3. **Docker**

    - Update after files change

      ```bash
      docker-compose up -d --build
      ```

    - Logs

      ```bash
      docker-compose logs -f -t
      ```

    - Destroy all docker images

      ```bash
      docker stop $(docker ps -a -q) 
      docker rm $(docker ps -a -q)
      docker rmi $(docker images -q) 
      docker exec <name> <command>
      ```

5. **Mailgun Setup**

    ```bash
    apt-get update 
    apt-get install postfix libsasl2-modules
    ```

   - Add to /etc/postfix/main.cf

      ```bash
      smtp_sasl_auth_enable = yes
      relayhost = smtp.mailgun.org        
      smtp_sasl_security_options = noanonymous
      smtp_sasl_password_maps=hash:/etc/postfix/sasl_passwd
     ```

    ```bash
    echo 'smtp.mailgun.org <mail>:<password>' > /etc/postfix/sasl_passwd
    chmod 600 /etc/postfix/sasl_passwd
    postmap /etc/postfix/sasl_passwd
    service postfix restart
    sudo apt-get install -y mailutils
    echo "Mail test" | mail -s "Subject" root
    echo "This is testing SMTP Relay." | mail -s "Postfix Mailgun" $MAIL
    ```

6. **Send mail on every sudo command**
    ```bash
    visudo -f /etc/sudoers.d/my_sudoers
    Defaults mail_always
    Defaults mailerpath=/usr/sbin/sendmail
    Defaults mailto="root"
    Defaults mailerflags="-t"
    ```

7. [**Hibernate Mac**](https://computers.tutsplus.com/tutorials/how-to-hibernate-a-mac--cms-23235)

9. **Find blogger feed url - add this to end**
   ```html
   /feeds/posts/default?alt=rss
   ```

10. **Download all files in directory**
   ```bash
   wget - r - np -nH cut-dirs -R index.html http://hostname/aaa/bbb/ccc/ddd
   ```

11. **Generate dhparam**

   ```bash
   openssl dhparam -dsaparam -out /etc/ssl/private/dhparam.pem 4096
   ```

12. **Check system logs for a service**

    ```bash
    journalctl -u <service.name> -f
    ```

13. **Remove commited directories from git remote branch**

    ```bash
    git rm -r --cached some-directory
    git commit -m 'Remove the now ignored directory "some-directory"'
    git push origin master
     ```

14. **Setup rTorrent with ruTorrent**
    - [Click here](https://jes.sc/kb/rTorrent-ruTorrent-Seedbox-Guide.php)
15. **Jekyll**
    - Run on custom host

       ```bash
       bundle exec jekyll serve -H 10.8.0.1
       ```

16. **Nmap**
    - Scan for open ports

      ```bash
      nmap -sS -sU -PN -p 1-65535 thedoc.eu.org
      ```

17. **Open port on SSH**

    ```bash
    ssh -L <localPort>:127.0.0.1:<remotePort> sshConfig
    ```

18. **UFW**
    - Allow from specific subnet

      ```bash
      sudo ufw allow from <subnet/24> to any port <port-no>
      ```

    - Delete rule

      ```bash
      sudo ufw delete allow <port>
      ```

    - <https://www.digitalocean.com/community/tutorials/ufw-essentials-common-firewall-rules-and-commands>

19. **To add users to a group**

    ```bash
    sudo usermod -aG <grp_toadd> user
    sudo chmod g+rw <folder>
    ```

20. **Forward SSH port to localhost**

    ```bash
    ssh -L <localPort>:localhost:<remotePort> <server_config>
    ```

21. **Change text in any file using bash/sed**

    ```bash
    sed -i 's/original/new/g' file.txt
    ```

22. **Repeat a command in bash every n seconds**

    ```bash
    while :; do clear; <command> ; sleep < n seconds >; done
    ```

23. **Adb commands to control package manager**

    ```bash
    pm list packages
    pm path package.name
    adb install -r package.apk
    pm disable --user 10 package.name
    ```

24. **Android Studio : Solve support library issue**
    - Execute in Terminal
    `./gradlew -q dependencies app:dependencies`
    - Then search for conflicting dependencies version
    - add the latest version for conflicting dependencies explicitly in build.gradle
