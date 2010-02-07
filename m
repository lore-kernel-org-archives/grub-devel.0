Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NeByD-0000WV-JJ
	for mharc-grub-devel@gnu.org; Sun, 07 Feb 2010 13:34:57 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NeByA-0000WD-By
	for grub-devel@gnu.org; Sun, 07 Feb 2010 13:34:54 -0500
Received: from [199.232.76.173] (port=34843 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NeBy9-0000W5-1M
	for grub-devel@gnu.org; Sun, 07 Feb 2010 13:34:53 -0500
Received: from Debian-exim by monty-python.gnu.org with spam-scanned (Exim
	4.60) (envelope-from <cjwatson@ubuntu.com>) id 1NeBy7-0000EF-1B
	for grub-devel@gnu.org; Sun, 07 Feb 2010 13:34:52 -0500
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:41583)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjwatson@ubuntu.com>) id 1NeBy6-0000Dz-Mr
	for grub-devel@gnu.org; Sun, 07 Feb 2010 13:34:50 -0500
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1NeBy5-0004Au-LU
	for grub-devel@gnu.org; Sun, 07 Feb 2010 18:34:49 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1NeBy5-0004FU-00; Sun, 07 Feb 2010 18:34:49 +0000
Date: Sun, 7 Feb 2010 18:34:48 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20100207183448.GF4409@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: NEWS updates
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 07 Feb 2010 18:34:55 -0000

I took the urge to update NEWS a bit in trunk, with various things I
could identify as important from ChangeLog.  Omissions are probably just
because I didn't understand the change in question, so please fill
anything in that I missed!

=== modified file 'NEWS'
--- NEWS	2009-12-21 21:15:38 +0000
+++ NEWS	2010-02-07 18:27:03 +0000
@@ -1,5 +1,20 @@
 New in 1.98:
 
+* Graphical menu support.
+
+* MIPS support.
+
+* Saved default menu entry support, with new utilities `grub-reboot' and
+  `grub-set-default'.
+
+* Unit testing framework.
+
+* Support for multiple terminals.
+
+* Encrypted password support, with a new utility `grub-mkpasswd-pbkdf2'.
+
+* `grub-mkfloppy' removed; use `grub-mkrescue' to create floppy images.
+
 * Add grub-probe support for GNU/Hurd.
 
 * Add support for gettext.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


