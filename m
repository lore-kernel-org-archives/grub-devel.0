Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ou25Y-0008Fe-Jl
	for mharc-grub-devel@gnu.org; Fri, 10 Sep 2010 07:48:16 -0400
Received: from [140.186.70.92] (port=51007 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ou25W-0008FZ-7n
	for grub-devel@gnu.org; Fri, 10 Sep 2010 07:48:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <blusseau@zetam.org>) id 1Ou25V-0005HN-0M
	for grub-devel@gnu.org; Fri, 10 Sep 2010 07:48:14 -0400
Received: from smtpout01s1.x-echo.com ([193.252.149.37]:59796)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <blusseau@zetam.org>) id 1Ou25U-0005H2-Nx
	for grub-devel@gnu.org; Fri, 10 Sep 2010 07:48:12 -0400
Received: from colinux.localdomain (localhost.localdomain [127.0.0.1])
	by colinux.localdomain (SMTP Server) with ESMTP id 6CA97120CC
	for <grub-devel@gnu.org>; Fri, 10 Sep 2010 13:47:45 +0200 (CEST)
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary=MIMEBOUNDARY
To: grub-devel@gnu.org
From: Yves Blusseau <blusseau@zetam.org>
Date: Fri, 10 Sep 2010 13:47:44 +0200
Message-ID: <20100910114744.13974.1167.stgit@colinux.localdomain>
User-Agent: StGit/0.15-97-g9680
X-AV-Checked: ClamAV using ClamSMTP
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: [PATCH] * Makefile.util.def: Put the generated scripts nearby
 sources
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 10 Sep 2010 11:48:15 -0000

This is a MIME message.

--MIMEBOUNDARY
Content-Disposition: inline
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit


---
 ChangeLog         |    4 ++++
 Makefile.util.def |   20 ++++++++++----------
 2 files changed, 14 insertions(+), 10 deletions(-)

--MIMEBOUNDARY
Content-Disposition: attachment; filename=script-nearby-sources.patch
MIME-Version: 1.0
Content-Type: text/plain; name=script-nearby-sources.patch; charset="utf-8"
Content-Transfer-Encoding: 7bit

diff --git a/ChangeLog b/ChangeLog
index fb6b19b..e9d0903 100644
--- a/ChangeLog
+++ b/ChangeLog
@@ -1,3 +1,7 @@
+2010-09-10  Yves Blusseau  <blusseau@zetam.org>
+
+	* Makefile.util.def: Put the generated scripts nearby sources
+
 2010-09-10  Robert Millan  <rmh@gnu.org>
 
 	* util/grub.d/10_kfreebsd.in: Fix ${kfreebsd_device} initialization
diff --git a/Makefile.util.def b/Makefile.util.def
index 5ef33c5..fcd749c 100644
--- a/Makefile.util.def
+++ b/Makefile.util.def
@@ -264,67 +264,67 @@ data = {
 };
 
 script = {
-  name = '00_header';
+  name = 'util/grub.d/00_header';
   common = util/grub.d/00_header.in;
   installdir = grubconf;
 };
 
 script = {
-  name = '10_windows';
+  name = 'util/grub.d/10_windows';
   common = util/grub.d/10_windows.in;
   installdir = grubconf;
   condition = COND_HOST_WINDOWS;
 };
 
 script = {
-  name = '10_hurd';
+  name = 'util/grub.d/10_hurd';
   common = util/grub.d/10_hurd.in;
   installdir = grubconf;
   condition = COND_HOST_HURD;
 };
 
 script = {
-  name = '10_kfreebsd';
+  name = 'util/grub.d/10_kfreebsd';
   common = util/grub.d/10_kfreebsd.in;
   installdir = grubconf;
   condition = COND_HOST_KFREEBSD;
 };
 
 script = {
-  name = '10_netbsd';
+  name = 'util/grub.d/10_netbsd';
   common = util/grub.d/10_netbsd.in;
   installdir = grubconf;
   condition = COND_HOST_NETBSD;
 };
 
 script = {
-  name = '10_linux';
+  name = 'util/grub.d/10_linux';
   common = util/grub.d/10_linux.in;
   installdir = grubconf;
   condition = COND_HOST_LINUX;
 };
 
 script = {
-  name = '20_linux_xen';
+  name = 'util/grub.d/20_linux_xen';
   common = util/grub.d/20_linux_xen.in;
   installdir = grubconf;
   condition = COND_HOST_LINUX;
 };
 
 script = {
-  name = '30_os-prober';
+  name = 'util/grub.d/30_os-prober';
   common = util/grub.d/30_os-prober.in;
   installdir = grubconf;
 };
 
 script = {
-  name = '40_custom';
+  name = 'util/grub.d/40_custom';
   common = util/grub.d/40_custom.in;
   installdir = grubconf;
 };
 
 script = {
-  name = '41_custom';
+  name = 'util/grub.d/41_custom';
   common = util/grub.d/41_custom.in;
   installdir = grubconf;
 };

--MIMEBOUNDARY--

