Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VVfoc-0007Zp-LB
	for mharc-grub-devel@gnu.org; Mon, 14 Oct 2013 06:55:58 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44701)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VVfoS-0007ZM-UK
	for grub-devel@gnu.org; Mon, 14 Oct 2013 06:55:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VVfoK-0002ba-H5
	for grub-devel@gnu.org; Mon, 14 Oct 2013 06:55:48 -0400
Received: from mail-la0-x22c.google.com ([2a00:1450:4010:c03::22c]:40637)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VVfoK-0002bO-5a
	for grub-devel@gnu.org; Mon, 14 Oct 2013 06:55:40 -0400
Received: by mail-la0-f44.google.com with SMTP id eo20so5630180lab.3
	for <grub-devel@gnu.org>; Mon, 14 Oct 2013 03:55:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=from:to:subject:date:message-id;
	bh=M7zqmspVOsRyga2wd/MoEcDUwBklIa4ljmJZLTh3Bjs=;
	b=0JsAh1Yk5NPqzFnM7r+iaZUIlOTyHLitNbX0H/tJ/UigU41xZNmzDMpNVEG96Ro9ZW
	diNdKrUW/zijtHsrkOmR0epslIdr5qJK9NunSANpprWcgYynOkR0LeZrD3uGoDSkdr4s
	4RxyN+3j6t4GPcwfdNcx4ghRKK8c0CVCtOfewyxtOTl86xWaCsEYaCWiN2l3bOiB7XsZ
	Stq1rut03vtgabsZWZcPmi3EhRrzuD8dOKTOtg5bClfqc8kQ4/6GfeqZsZljtrUr3oCS
	JCr+9DkH+7XxWBtClmjUd+cA3TaU1XvfBKBg8PrGXObYDo4Zm9wFNMhfJpa/vOXZCQot
	S3yw==
X-Received: by 10.112.51.166 with SMTP id l6mr30240772lbo.5.1381748138862;
	Mon, 14 Oct 2013 03:55:38 -0700 (PDT)
Received: from localhost.localdomain (ppp91-76-150-246.pppoe.mtu-net.ru.
	[91.76.150.246]) by mx.google.com with ESMTPSA id
	ua4sm43415675lbb.17.1969.12.31.16.00.00
	(version=TLSv1.2 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 14 Oct 2013 03:55:38 -0700 (PDT)
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: [PATCH] add osdep/init.c to grub-mount files
Date: Mon, 14 Oct 2013 14:55:35 +0400
Message-Id: <1381748135-2303-1-git-send-email-arvidjaar@gmail.com>
X-Mailer: git-send-email 1.8.1.4
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::22c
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
X-List-Received-Date: Mon, 14 Oct 2013 10:55:57 -0000

util/grub_mount-grub-mount.o: In function `main':
grub-mount.c:(.text+0x1043): undefined reference to `grub_util_host_init'

Signed-off-by: Andrey Borzenkov <arvidjaar@gmail.com>

---
 Makefile.util.def | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Makefile.util.def b/Makefile.util.def
index 6146445..5008193 100644
--- a/Makefile.util.def
+++ b/Makefile.util.def
@@ -267,6 +267,7 @@ program = {
   common = util/grub-mount.c;
   common = grub-core/kern/emu/hostfs.c;
   common = grub-core/disk/host.c;
+  common = grub-core/osdep/init.c;
 
   ldadd = libgrubmods.a;
   ldadd = libgrubgcry.a;
-- 
tg: (9586912..) u/grub-mount_osdep-init (depends on: master)

