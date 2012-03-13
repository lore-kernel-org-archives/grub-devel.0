Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S7ITp-00037w-RZ
	for mharc-grub-devel@gnu.org; Mon, 12 Mar 2012 23:32:57 -0400
Received: from eggs.gnu.org ([208.118.235.92]:52439)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1S7ITn-00037U-Q8
	for grub-devel@gnu.org; Mon, 12 Mar 2012 23:32:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1S7ITm-0001XB-3m
	for grub-devel@gnu.org; Mon, 12 Mar 2012 23:32:55 -0400
Received: from smtp.gentoo.org ([140.211.166.183]:32807)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1S7ITl-0001Wf-UU
	for grub-devel@gnu.org; Mon, 12 Mar 2012 23:32:54 -0400
Received: from mail-yx0-f169.google.com (mail-yx0-f169.google.com
	[209.85.213.169])
	(using TLSv1 with cipher ECDHE-RSA-RC4-SHA (128/128 bits))
	(No client certificate requested) (Authenticated sender: floppym)
	by smtp.gentoo.org (Postfix) with ESMTPSA id A37211B4023
	for <grub-devel@gnu.org>; Tue, 13 Mar 2012 03:32:51 +0000 (UTC)
Received: by yenm8 with SMTP id m8so116097yen.0
	for <grub-devel@gnu.org>; Mon, 12 Mar 2012 20:32:49 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.224.203.6 with SMTP id fg6mr10747299qab.94.1331609569691; Mon,
	12 Mar 2012 20:32:49 -0700 (PDT)
Received: by 10.229.25.199 with HTTP; Mon, 12 Mar 2012 20:32:49 -0700 (PDT)
Date: Mon, 12 Mar 2012 23:32:49 -0400
Message-ID: <CAJ0EP43tibYNObqs_tjZ8=FqzP-jE7Fh=7X9n2RkzDcvK3_uWA@mail.gmail.com>
Subject: grub-mkconfig_lib fails to detect sort -V option
From: Mike Gilbert <floppym@gentoo.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 140.211.166.183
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
X-List-Received-Date: Tue, 13 Mar 2012 03:32:57 -0000

With the release of linux-3.2.10, I found grub-mkconfig is improperly
sorting my kernels.

Generating grub.cfg ...
Found linux image: /boot/vmlinuz-3.2.9
Found linux image: /boot/vmlinuz-3.2.9.old
Found linux image: /boot/vmlinuz-3.2.8
Found linux image: /boot/vmlinuz-3.2.8.old
Found linux image: /boot/vmlinuz-3.2.7
Found linux image: /boot/vmlinuz-3.2.7.old
Found linux image: /boot/vmlinuz-3.2.6
Found linux image: /boot/vmlinuz-3.2.5
Found linux image: /boot/vmlinuz-3.2.10

It looks like a simple typo in grub-mkconfig_lib. Patch below.


=== modified file 'util/grub-mkconfig_lib.in'
--- util/grub-mkconfig_lib.in	2012-03-04 22:13:16 +0000
+++ util/grub-mkconfig_lib.in	2012-03-13 03:31:29 +0000
@@ -193,7 +193,7 @@
     no)
       LC_ALL=C sort -n;;
     *)
-      if sort -v </dev/null > /dev/null 2>&1; then
+      if sort -V </dev/null > /dev/null 2>&1; then
         version_sort_sort_has_v=yes
 	LC_ALL=C sort -V
       else

