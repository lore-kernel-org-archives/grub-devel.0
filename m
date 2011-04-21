Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QCuQt-0008MY-Nt
	for mharc-grub-devel@gnu.org; Thu, 21 Apr 2011 10:00:35 -0400
Received: from eggs.gnu.org ([140.186.70.92]:40121)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1QCuQs-0008MR-56
	for grub-devel@gnu.org; Thu, 21 Apr 2011 10:00:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1QCuQq-00005l-U4
	for grub-devel@gnu.org; Thu, 21 Apr 2011 10:00:34 -0400
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:38130)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1QCuQq-00005R-Pn
	for grub-devel@gnu.org; Thu, 21 Apr 2011 10:00:32 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtps
	(TLS-1.0:RSA_AES_256_CBC_SHA1:32) (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1QCuQo-0007oo-NN
	for grub-devel@gnu.org; Thu, 21 Apr 2011 14:00:30 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 4.72)
	(envelope-from <cjwatson@ubuntu.com>) id 1QCuQk-0003C7-Ah
	for grub-devel@gnu.org; Thu, 21 Apr 2011 15:00:26 +0100
Date: Thu, 21 Apr 2011 15:00:26 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Subject: Why is grub-bin2h installed?
Message-ID: <20110421140025.GX9163@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.20 (2009-06-14)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 212.23.3.142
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
X-List-Received-Date: Thu, 21 Apr 2011 14:00:35 -0000

Do we need to install grub-bin2h as part of 'make install'?  Right now
it goes in @prefix@/bin - but as far as I can see it's only used during
the build process to build ascii.h and widthspec.h.

(Noticed while wondering how on earth to document the thing properly.)

2011-04-21  Colin Watson  <cjwatson@ubuntu.com>

	* Makefile.util.def (grub-bin2h): Don't install.
	* docs/man/grub-bin2h.h2m: Remove.

=== modified file 'Makefile.util.def'
--- Makefile.util.def	2011-04-11 05:56:31 +0000
+++ Makefile.util.def	2011-04-21 13:55:25 +0000
@@ -109,7 +109,7 @@ program = {
   ldadd = libgrubkern.a;
   ldadd = grub-core/gnulib/libgnu.a;
   ldadd = '$(LIBINTL) $(LIBDEVMAPPER)';
-  mansection = 1;
+  installdir = noinst;
 };
 
 program = {

=== removed file 'docs/man/grub-bin2h.h2m'
--- docs/man/grub-bin2h.h2m	2010-06-11 21:12:16 +0000
+++ docs/man/grub-bin2h.h2m	1970-01-01 00:00:00 +0000
@@ -1,2 +0,0 @@
-[NAME]
-grub-bin2h \- convert a binary file to a C header

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

