Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Qt5g3-0004O2-Or
	for mharc-grub-devel@gnu.org; Mon, 15 Aug 2011 18:30:35 -0400
Received: from eggs.gnu.org ([140.186.70.92]:43598)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1Qt5g1-0004Jy-7U
	for grub-devel@gnu.org; Mon, 15 Aug 2011 18:30:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1Qt5g0-0004Rh-3a
	for grub-devel@gnu.org; Mon, 15 Aug 2011 18:30:33 -0400
Received: from chiark.greenend.org.uk ([212.13.197.229]:57865)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1Qt5fz-0004Rd-TN
	for grub-devel@gnu.org; Mon, 15 Aug 2011 18:30:32 -0400
Received: from [172.20.153.9] (helo=riva.pelham.vpn.ucam.org)
	by chiark.greenend.org.uk (Debian Exim 4.69 #1) with esmtp
	(return-path cjwatson@ubuntu.com)
	id 1Qt5fy-0008Hl-0X; Mon, 15 Aug 2011 23:30:30 +0100
Received: from sarantium.wl.pelham.vpn.ucam.org
	([2001:470:95d9:0:21c:26ff:fe49:dd4d]
	helo=sarantium.pelham.vpn.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtp (Exim 4.72)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1Qt5fw-0003rR-I1; Mon, 15 Aug 2011 23:30:28 +0100
Received: from riva.dynamic.greenend.org.uk (localhost [127.0.0.1])
	by sarantium.pelham.vpn.ucam.org (Postfix) with ESMTPS id D695C3E415B; 
	Mon, 15 Aug 2011 23:30:26 +0100 (BST)
Date: Mon, 15 Aug 2011 23:30:25 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Use realpath to clean up arguments to grub-probe
Message-ID: <20110815223025.GA26144@riva.dynamic.greenend.org.uk>
References: <4E389C50.3080001@dell.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4E389C50.3080001@dell.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 212.13.197.229
Cc: Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>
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
X-List-Received-Date: Mon, 15 Aug 2011 22:30:34 -0000

On Tue, Aug 02, 2011 at 07:54:40PM -0500, Mario Limonciello wrote:
> I've found that the EFI grub-install command can fail to properly
> figure out devices when using the --root-directory command.  This
> seems to be rooted from a call to grub-probe with a ".." in the path.
> 
> This is fixed by using realpath to clean up the path passed in
> grub-probe.  Please see the attached patch.

This would also fix Debian bug #637768 ("grub-probe doesn't follow
symlinks").

However, there is no reason to use realpath in new code when
canonicalize_file_name exists (and is implemented more safely).  I've
adjusted your patch to the following and committed it:

=== modified file 'ChangeLog'
--- ChangeLog	2011-08-15 22:21:29 +0000
+++ ChangeLog	2011-08-15 22:28:45 +0000
@@ -1,3 +1,11 @@
+2011-08-15  Mario Limonciello  <mario_limonciello@dell.com>
+2011-08-15  Colin Watson  <cjwatson@ubuntu.com>
+
+	* util/grub-probe.c (probe): Canonicalise the path argument, fixing
+	use of "/path/.." as in grub-install for EFI as well as handling
+	symlinks correctly.
+	Fixes Debian bug #637768.
+
 2011-08-15  Colin Watson  <cjwatson@ubuntu.com>
 
 	* util/grub-probe.c: Remove duplicate #include.

=== modified file 'util/grub-probe.c'
--- util/grub-probe.c	2011-08-15 22:21:29 +0000
+++ util/grub-probe.c	2011-08-15 22:25:13 +0000
@@ -180,7 +180,10 @@ probe (const char *path, char *device_na
 #endif
     }
   else
-    device_name = grub_guess_root_device (path);
+    {
+      grub_path = canonicalize_file_name (path);
+      device_name = grub_guess_root_device (grub_path);
+    }
 
   if (! device_name)
     grub_util_error ("cannot find a device for %s (is /dev mounted?)", path);

Thanks,

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

