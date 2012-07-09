Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SoTkn-00086c-Rx
	for mharc-grub-devel@gnu.org; Tue, 10 Jul 2012 02:16:57 -0400
Received: from eggs.gnu.org ([208.118.235.92]:35842)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jslaby@suse.cz>) id 1SoKAI-0005GY-Qh
	for grub-devel@gnu.org; Mon, 09 Jul 2012 16:02:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jslaby@suse.cz>) id 1SoKAG-0006AK-0i
	for grub-devel@gnu.org; Mon, 09 Jul 2012 16:02:38 -0400
Received: from mail.pripojeni.net ([178.22.112.14]:36825
	helo=smtp.pripojeni.net) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jslaby@suse.cz>) id 1SoKAF-00069p-Pc
	for grub-devel@gnu.org; Mon, 09 Jul 2012 16:02:35 -0400
Received: from anemoi.localdomain ([178.22.113.142])
	by smtp.pripojeni.net (Kerio Connect 7.2.2);
	Mon, 9 Jul 2012 22:02:31 +0200
From: Jiri Slaby <jslaby@suse.cz>
To: grub-devel@gnu.org
Subject: [PATCH 1/5] search for fonts in /usr/share/fonts/uni
Date: Mon,  9 Jul 2012 22:02:26 +0200
Message-Id: <1341864150-9588-1-git-send-email-jslaby@suse.cz>
X-Mailer: git-send-email 1.7.10.4
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 1)
X-Received-From: 178.22.112.14
X-Mailman-Approved-At: Tue, 10 Jul 2012 02:16:56 -0400
Cc: Jiri Slaby <jirislaby@gmail.com>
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
X-List-Received-Date: Mon, 09 Jul 2012 20:02:40 -0000

From: Jiri Slaby <jirislaby@gmail.com>

Location of the fonts in Suse is /usr/share/fonts/uni. We have to use
this patch when packaging grub2. Instead, it would be great to have
this upstream so others may leverage that.

Signed-off-by: Jiri Slaby <jirislaby@gmail.com>
---
 configure.ac |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/configure.ac b/configure.ac
index 3a95b04..5ea7ffe 100644
--- a/configure.ac
+++ b/configure.ac
@@ -242,7 +242,7 @@ fi
 FONT_SOURCE=
 
 for ext in pcf pcf.gz bdf bdf.gz ttf ttf.gz; do
-  for dir in . /usr/src /usr/share/fonts/X11/misc /usr/share/fonts/unifont; do
+  for dir in . /usr/src /usr/share/fonts/X11/misc /usr/share/fonts/unifont /usr/share/fonts/uni; do
     if test -f "$dir/unifont.$ext"; then
       FONT_SOURCE="$dir/unifont.$ext"
       break 2
-- 
1.7.10.4



