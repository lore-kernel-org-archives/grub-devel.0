Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UQJjv-0007Rh-V7
	for mharc-grub-devel@gnu.org; Thu, 11 Apr 2013 11:48:44 -0400
Received: from eggs.gnu.org ([208.118.235.92]:36481)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <vladimir.testov@rosalab.ru>) id 1UQJjs-0007LH-8a
	for grub-devel@gnu.org; Thu, 11 Apr 2013 11:48:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <vladimir.testov@rosalab.ru>) id 1UQJjq-0003kL-LD
	for grub-devel@gnu.org; Thu, 11 Apr 2013 11:48:40 -0400
Received: from collab.rosalab.ru ([217.199.216.181]:46021)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <vladimir.testov@rosalab.ru>) id 1UQJjq-0003k0-9Y
	for grub-devel@gnu.org; Thu, 11 Apr 2013 11:48:38 -0400
Received: from localhost (localhost.localdomain [127.0.0.1])
	by collab.rosalab.ru (Postfix) with ESMTP id 649E529C265
	for <grub-devel@gnu.org>; Thu, 11 Apr 2013 19:48:36 +0400 (MSK)
X-Virus-Scanned: amavisd-new at rosalab.ru
Received: from collab.rosalab.ru ([127.0.0.1])
	by localhost (collab.rosalab.ru [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id 4k-jv5eE-8bc for <grub-devel@gnu.org>;
	Thu, 11 Apr 2013 19:48:36 +0400 (MSK)
Received: from icedphoenix.localnet (unknown [10.168.1.56])
	by collab.rosalab.ru (Postfix) with ESMTPSA id 02D6529C255
	for <grub-devel@gnu.org>; Thu, 11 Apr 2013 19:48:36 +0400 (MSK)
From: Vladimir Testov <vladimir.testov@rosalab.ru>
To: grub-devel@gnu.org
Subject: Re: [3/4] [PATCH] start angle (option of circular_progress) is
	measured in unusual quantities
Date: Thu, 11 Apr 2013 19:48:35 +0400
Message-ID: <3795956.oYbqbziuJu@icedphoenix>
User-Agent: KMail/4.9.5 (Linux/3.5.0-26-generic; KDE/4.9.5; x86_64; ; )
In-Reply-To: <1777262.HjMq9z6GjJ@icedphoenix>
References: <1777262.HjMq9z6GjJ@icedphoenix>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="nextPart1883481.xX7eIXfsSK"
Content-Transfer-Encoding: 7Bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 217.199.216.181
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
X-List-Received-Date: Thu, 11 Apr 2013 15:48:42 -0000

This is a multi-part message in MIME format.

--nextPart1883481.xX7eIXfsSK
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="us-ascii"

Like that? :)

use
start_angle = "XXX degree"
or start_angle = "XXX degrees"
for setting angle in degrees

use
start_angle = "XXX rad"
or start_angle = "XXX rads"
for setting angle int rads

or use
start_angle = XXX
for setting angle in "parrots", like it was before

-- 
With best regards,
_______________________________
Vladimir Testov, ROSA Laboratory.
www.rosalab.ru
--nextPart1883481.xX7eIXfsSK
Content-Disposition: attachment; filename="grub-2.00-angle-translation.patch"
Content-Transfer-Encoding: 7Bit
Content-Type: text/x-patch; charset="UTF-8"; name="grub-2.00-angle-translation.patch"

diff -Naur grub-2.00/grub-core/gfxmenu/gui_circular_progress.c grub-new/grub-core/gfxmenu/gui_circular_progress.c
--- grub-2.00/grub-core/gfxmenu/gui_circular_progress.c	2010-12-01 17:45:43.000000000 +0300
+++ grub-new/grub-core/gfxmenu/gui_circular_progress.c	2013-04-11 17:51:33.242196806 +0400
@@ -223,6 +223,32 @@
   self->end = end;
 }
 
+static int
+parse_angle (const char *value)
+{
+  int pos = 0;
+  int len = grub_strlen (value);
+  int angle = grub_strtol (value, 0, 10);
+  /* Find space symbol */
+  while (pos < len && value[pos] != ' ')
+    pos++;
+  /* Skip spaces */
+  while (pos < len && value[pos] == ' ')
+    pos++;
+  if (pos < len)
+    {
+      char *unit = grub_new_substring (value, pos, len);
+      if ((grub_strcmp (unit, "degree") == 0)
+          || (grub_strcmp (unit, "degrees") == 0))
+        angle = angle * 64 / 90;
+      else if ((grub_strcmp (unit, "rad") == 0)
+               || grub_strcmp (unit, "rads") == 0)
+        angle = angle * 64 / 100;
+      grub_free (unit);
+    }
+  return angle;
+}
+
 static grub_err_t
 circprog_set_property (void *vself, const char *name, const char *value)
 {
@@ -233,7 +259,7 @@
     }
   else if (grub_strcmp (name, "start_angle") == 0)
     {
-      self->start_angle = grub_strtol (value, 0, 10);
+      self->start_angle = parse_angle(value);
     }
   else if (grub_strcmp (name, "ticks_disappear") == 0)
     {

--nextPart1883481.xX7eIXfsSK--


