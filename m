Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gZd74-0000DM-7K
	for mharc-grub-devel@gnu.org; Wed, 19 Dec 2018 09:46:18 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53790)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jeff@math.tntech.edu>) id 1gZVhC-0004aq-1G
	for grub-devel@gnu.org; Wed, 19 Dec 2018 01:51:07 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jeff@math.tntech.edu>) id 1gZVh8-00039I-Qq
	for grub-devel@gnu.org; Wed, 19 Dec 2018 01:51:05 -0500
Received: from mta.tntech.edu ([149.149.2.87]:31379)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <jeff@math.tntech.edu>)
	id 1gZVh8-000285-JH
	for grub-devel@gnu.org; Wed, 19 Dec 2018 01:51:02 -0500
Received: from norden.math.tntech.edu (unknown [149.149.136.15])
	by mta.tntech.edu (Postfix) with ESMTP id EDFFD300004E
	for <grub-devel@gnu.org>; Wed, 19 Dec 2018 00:50:21 -0600 (CST)
Received: by norden.math.tntech.edu (Postfix, from userid 742)
	id C3D5F2572B73; Wed, 19 Dec 2018 00:50:21 -0600 (CST)
From: Jeff Norden <jeff@math.tntech.edu>
To: grub-devel@gnu.org
Subject: Proposed PATCH to allow control of the kernel ordering in grub.cfg
Date: Wed, 19 Dec 2018 00:50:21 -0600
Message-ID: <fd1s6eypqq.fsf@norden.math.tntech.edu>
MIME-Version: 1.0
Content-Type: text/plain
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 149.149.2.87
X-Mailman-Approved-At: Wed, 19 Dec 2018 09:46:15 -0500
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 19 Dec 2018 06:51:07 -0000

Greetings.

The small patch below adds a new variable (for use by 10_linux) that
allows you to tweak the ordering of kernels in grub.cfg

When the 10_linux script finds more than one installed kernel, it orders
them by version number.  If you have several kernels, the one with the
highest version might be one you are trying out, but not the one that
you want to use most of the time.

The patch below adds a new /etc/default/grub variable for use by 10_linux.
The line
  GRUB_PREFERRED_KERNEL="4.14"
will cause the 4.14 kernel to be listed before any others.  In particular,
4.14 will be the kernel used for the top-level "simple" menu entry.  If
GRUB_PREFERRED_KERNEL is not set, then the behavior of 10_linux isn't changed.

Background: I've been trying out manjaro lately, which has a nice gui
for installing multiple kernels.  I discovered that 4.19 wasn't
interacting well with my video card.  I got tired of having to
drill-down to the 4.14 kernel entry on each re-boot.  But I wanted to
keep 4.19 installed so that I could try it out after updates (and maybe
try to isolate the problem in my "spare" time).

I could have used the GRUB_DEFAULT variable, but that would mean
disabling GRUB_SAVEDEFAULT, and another member of my household uses the
windows partition on this computer :-(.  Also, GRUB_DEFAULT would need
to be adjusted if/when other kernels are added/deleted.

I've been using the attached patch for a month or so with no problems
(the kernel has been updated and grub.cfg has been re-build several
times).  Right now, I've have the GRUB_PREFERRED_KERNEL="4.14" line
commented out (the video problem is fixed - not by me), and the modified
10_linux works fine in this mode as well.

Thanks,
-Jeff Norden

==== cut here ====x snip x=====

diff --git a/util/grub.d/10_linux.in b/util/grub.d/10_linux.in
index 4532266be..f2dea11e9 100644
--- a/util/grub.d/10_linux.in
+++ b/util/grub.d/10_linux.in
@@ -193,7 +193,14 @@ submenu_indentation=""
 
 is_top_level=true
 while [ "x$list" != "x" ] ; do
-  linux=`version_find_latest $list`
+  linux=""
+  if [ "x${GRUB_PREFERRED_KERNEL}" != "x" ]; then
+    linux=`echo $list | tr ' ' '\n' | grep "${GRUB_PREFERRED_KERNEL}" | tr '\n' ' '`
+  fi
+  if [ "x$linux" = "x" ]; then
+    linux=$list
+  fi
+  linux=`version_find_latest $linux`
   gettext_printf "Found linux image: %s\n" "$linux" >&2
   basename=`basename $linux`
   dirname=`dirname $linux`

diff --git a/util/grub-mkconfig.in b/util/grub-mkconfig.in
index 33332360e..8d6aecf22 100644
--- a/util/grub-mkconfig.in
+++ b/util/grub-mkconfig.in
@@ -238,7 +238,8 @@ export GRUB_DEFAULT \
   GRUB_ENABLE_CRYPTODISK \
   GRUB_BADRAM \
   GRUB_OS_PROBER_SKIP_LIST \
-  GRUB_DISABLE_SUBMENU
+  GRUB_DISABLE_SUBMENU \
+  GRUB_PREFERRED_KERNEL
 
 if test "x${grub_cfg}" != "x"; then
   rm -f "${grub_cfg}.new"

diff --git a/docs/grub.texi b/docs/grub.texi
index ecaba9d5c..ac07a453f 100644
--- a/docs/grub.texi
+++ b/docs/grub.texi
@@ -1502,6 +1502,24 @@ and @samp{default} (@pxref{default}) environment variables as well as saved
 default entry using @command{grub-set-default} and value used with
 @command{grub-reboot}.
 
+@item GRUB_PREFERRED_KERNEL
+If this option is set, @command{grub-mkconfig} will list kernels that
+match its value before others.  In particular, the ``top-level'' menu
+entry (assuming submenus are enabled) will be the one with the highest
+version number that matches @samp{GRUB_PREFERRED_KERNEL}.  For
+example, @verb{|GRUB_PREFERRED_KERNEL="4.14"|} will put the 4.14 kernel
+first in @file{grub.cfg}, even if newer kernel(s) are found.
+
+Matching is done via @command{grep} against the file name of the
+kernel, so regular expressions can be used.  For example:
+@verb{|GRUB_PREFERRED_KERNEL='4\.1[0-6]'|} will put any kernels matching
+4.10 thru 4.16 first, starting with the highest version number. Or,
+@verb{|GRUB_PREFERRED_KERNEL='vmlinuz-3\.16-x86_64'|} would match a
+specific kernel file.  Note that the simple example in the previous
+paragraph can be written more carefully as
+@verb{|GRUB_PREFERRED_KERNEL='4\.14'|} to force the @samp{.} to match
+a period instead of an arbitrary character.
+
 @item GRUB_ENABLE_CRYPTODISK
 If set to @samp{y}, @command{grub-mkconfig} and @command{grub-install} will
 check for encrypted disks and generate additional commands needed to access

=====x snip x====x snip x====

