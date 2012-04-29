Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SOUwe-0007aK-58
	for mharc-grub-devel@gnu.org; Sun, 29 Apr 2012 10:17:48 -0400
Received: from eggs.gnu.org ([208.118.235.92]:36716)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mads@kiilerich.com>) id 1SOUwb-0007a3-MJ
	for grub-devel@gnu.org; Sun, 29 Apr 2012 10:17:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mads@kiilerich.com>) id 1SOUwZ-0007Dp-ON
	for grub-devel@gnu.org; Sun, 29 Apr 2012 10:17:45 -0400
Received: from mail-bk0-f41.google.com ([209.85.214.41]:41919)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mads@kiilerich.com>) id 1SOUwZ-0007DN-HH
	for grub-devel@gnu.org; Sun, 29 Apr 2012 10:17:43 -0400
Received: by bkwj4 with SMTP id j4so1687094bkw.0
	for <grub-devel@gnu.org>; Sun, 29 Apr 2012 07:17:40 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=google.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:content-type:x-gm-message-state;
	bh=KCFdSFH3jPgI9mr9rnxBs+MZ7HBI7kwJzX+EWPqIW+M=;
	b=I6wRdfXtriAes/WIix2/OGQPjqa4uuqrv4Ks6q2KF2Wv/VTwS0igX0Rrw/vBwiX9+j
	AX+GnJfYm1X6AeLL1BhRCZL4pgwS5wat0bGySzJIjW6xU1k17WKEGjo71ETAT+Ns3TVt
	slWebrr6ecE2QLWYmVlmDJddrruY/UuegnhyHUj/ESvAe3e2iSpJkVrO9rNhtaMCK9Hb
	kMw12zD426i2cT+8BYkdN+Cr7HHNWSqJWEIRImjZeRWaNY/ZoeHSACVMoJ/t/UVOSN28
	t2+PYiJniACEJzM+HUANkpQ2DbcWctWB9ODY1Jg1fbRrB4m6YUhqacNZwLHnF8dSY6jD
	XdCQ==
Received: by 10.204.156.150 with SMTP id x22mr3361248bkw.55.1335709060391;
	Sun, 29 Apr 2012 07:17:40 -0700 (PDT)
Received: from [192.168.2.4] ([77.75.167.238])
	by mx.google.com with ESMTPS id h18sm21691935bkh.8.2012.04.29.07.17.39
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sun, 29 Apr 2012 07:17:39 -0700 (PDT)
Message-ID: <4F9D4D80.8020008@kiilerich.com>
Date: Sun, 29 Apr 2012 16:17:36 +0200
From: Mads Kiilerich <mads@kiilerich.com>
User-Agent: Mozilla/5.0 (X11; Linux i686;
	rv:11.0) Gecko/20120329 Thunderbird/11.0.1
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH] Detect starfield theme font path
	/usr/share/fonts/dejavu/DejaVuSans.ttf for Fedora
Content-Type: multipart/mixed; boundary="------------040605020701000109000107"
X-Gm-Message-State: ALoCoQlKMir0kfzMa17242Hhn7o7A65G1EWa5FnxNgPnS2te3/ecNQnaE+dzfhPGE6TTleH+ZBdG
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.214.41
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 29 Apr 2012 14:17:47 -0000

This is a multi-part message in MIME format.
--------------040605020701000109000107
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit

=== modified file 'ChangeLog'
--- ChangeLog    2012-04-26 18:51:06 +0000
+++ ChangeLog    2012-04-29 14:13:52 +0000
@@ -1,3 +1,8 @@
+2012-04-29  Mads Kiilerich <mads@kiilerich.com>
+
+    * configure.ac: Detect starfield theme font path
+    /usr/share/fonts/dejavu/DejaVuSans.ttf for Fedora
+
  2012-04-26  Vladimir Serbinenko <phcoder@gmail.com>

      * grub-core/term/ieee1275/console.c (grub_console_dimensions): Use 
80x24

=== modified file 'configure.ac'
--- configure.ac    2012-04-19 09:34:43 +0000
+++ configure.ac    2012-04-29 14:11:37 +0000
@@ -940,7 +940,7 @@

  if test x"$starfield_excuse" != x; then
     for ext in pcf pcf.gz bdf bdf.gz ttf ttf.gz; do
-     for dir in . /usr/src /usr/share/fonts/X11/misc 
/usr/share/fonts/truetype/ttf-dejavu; do
+     for dir in . /usr/src /usr/share/fonts/X11/misc 
/usr/share/fonts/truetype/ttf-dejavu /usr/share/fonts/dejavu; do
          if test -f "$dir/DejaVuSans.$ext"; then
            DJVU_FONT_SOURCE="$dir/DejaVuSans.$ext"
            break 2



--------------040605020701000109000107
Content-Type: text/x-patch;
 name="deja.patch"
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment;
 filename="deja.patch"

=== modified file 'ChangeLog'
--- ChangeLog	2012-04-26 18:51:06 +0000
+++ ChangeLog	2012-04-29 14:13:52 +0000
@@ -1,3 +1,8 @@
+2012-04-29  Mads Kiilerich  <mads@kiilerich.com>
+
+	* configure.ac: Detect starfield theme font path
+	/usr/share/fonts/dejavu/DejaVuSans.ttf for Fedora
+
 2012-04-26  Vladimir Serbinenko  <phcoder@gmail.com>
 
 	* grub-core/term/ieee1275/console.c (grub_console_dimensions): Use 80x24

=== modified file 'configure.ac'
--- configure.ac	2012-04-19 09:34:43 +0000
+++ configure.ac	2012-04-29 14:11:37 +0000
@@ -940,7 +940,7 @@
 
 if test x"$starfield_excuse" != x; then
    for ext in pcf pcf.gz bdf bdf.gz ttf ttf.gz; do
-     for dir in . /usr/src /usr/share/fonts/X11/misc /usr/share/fonts/truetype/ttf-dejavu; do
+     for dir in . /usr/src /usr/share/fonts/X11/misc /usr/share/fonts/truetype/ttf-dejavu /usr/share/fonts/dejavu; do
         if test -f "$dir/DejaVuSans.$ext"; then
           DJVU_FONT_SOURCE="$dir/DejaVuSans.$ext"
           break 2


--------------040605020701000109000107--

