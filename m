Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VVl13-0006XK-EX
	for mharc-grub-devel@gnu.org; Mon, 14 Oct 2013 12:29:09 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43444)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VVl0t-0006Ui-KX
	for grub-devel@gnu.org; Mon, 14 Oct 2013 12:29:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VVl0l-000249-7H
	for grub-devel@gnu.org; Mon, 14 Oct 2013 12:28:59 -0400
Received: from mail-lb0-x229.google.com ([2a00:1450:4010:c04::229]:61569)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VVl0k-000242-Uz
	for grub-devel@gnu.org; Mon, 14 Oct 2013 12:28:51 -0400
Received: by mail-lb0-f169.google.com with SMTP id z5so6009931lbh.0
	for <grub-devel@gnu.org>; Mon, 14 Oct 2013 09:28:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=from:to:subject:date:message-id;
	bh=A+StHaP79RCPmGXTd7QlVMDV9krRi3EUrQLkq5J3Qt0=;
	b=lFhnigKCmaLtkt/mojD7nf3kGRjEuXYhdEjGx1F+LxIz7FFO+ZikALvr59hxoZ1YN2
	mxAbj/PXOB3hJhnizW08SMVk/e9pWZnjrC6fmN3AQR5PL9lQyC/sPUYX9mv3nHx9JvES
	D7akJtembRePJXnWXrF/mZi7jZaU8afcsunbgoz3mnRJLYnh4p5DnvYy0OI8w8aDav7E
	/SS+YCXHXwoZjpYWwlh54UiD41bpAAjoySxvYjZy8ZEh3sQ8QUopYosj35vNlb8bMlmD
	pm/xrKVhAaQrNuTjMXHHw9vEdoxKMHXzEAH3xBb3jiHw8LoQWr8hreaBc8oTtrHnpSFx
	P4wg==
X-Received: by 10.112.198.39 with SMTP id iz7mr30947723lbc.24.1381768129849;
	Mon, 14 Oct 2013 09:28:49 -0700 (PDT)
Received: from localhost.localdomain (ppp91-76-150-246.pppoe.mtu-net.ru.
	[91.76.150.246])
	by mx.google.com with ESMTPSA id w10sm44342624lbv.6.1969.12.31.16.00.00
	(version=TLSv1.2 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 14 Oct 2013 09:28:49 -0700 (PDT)
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: [PATCH] add osdep/*/init.c to EXTRA_DIST
Date: Mon, 14 Oct 2013 20:28:46 +0400
Message-Id: <1381768126-23027-1-git-send-email-arvidjaar@gmail.com>
X-Mailer: git-send-email 1.8.1.4
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::229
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
X-List-Received-Date: Mon, 14 Oct 2013 16:29:08 -0000

gcc -E -DHAVE_CONFIG_H -I.  -Wall -W -I./include -DGRUB_UTIL=1 -DGRUB_LIBDIR=\"/usr/local/lib64/grub\" -DLOCALEDIR=\"/usr/local/share/locale\" -DGRUB_FILE=\"util/grub-fstest.c\" -I. -I. -I. -I. -I./include -I./include -I./grub-core/lib/libgcrypt-grub/include -I./grub-core/lib/libgcrypt-grub/src/ -I./grub-core/gnulib -I./grub-core/gnulib   \
  -D'GRUB_MOD_INIT(x)=@MARKER@x@' util/grub-fstest.c grub-core/kern/emu/hostfs.c grub-core/disk/host.c grub-core/osdep/init.c > grub_fstest.pp || (rm -f grub_fstest.pp; exit 1)
grub-core/osdep/init.c:4:24: fatal error: basic/init.c: No such file or directory
compilation terminated.

Signed-off-by: Andrey Borzenkov <arvidjaar@gmail.com>

---
 conf/Makefile.extra-dist | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/conf/Makefile.extra-dist b/conf/Makefile.extra-dist
index 237473b..666efc6 100644
--- a/conf/Makefile.extra-dist
+++ b/conf/Makefile.extra-dist
@@ -72,6 +72,9 @@ EXTRA_DIST += grub-core/osdep/linux/hostdisk.c
 EXTRA_DIST += grub-core/osdep/windows/hostdisk.c
 EXTRA_DIST += grub-core/osdep/sun/hostdisk.c
 
+EXTRA_DIST += grub-core/osdep/basic/init.c
+EXTRA_DIST += grub-core/osdep/windows/init.c
+
 EXTRA_DIST += grub-core/osdep/apple/getroot.c
 EXTRA_DIST += grub-core/osdep/aros/getroot.c
 EXTRA_DIST += grub-core/osdep/basic/getroot.c
-- 
tg: (bdea331..) u/extra_dist (depends on: master)

