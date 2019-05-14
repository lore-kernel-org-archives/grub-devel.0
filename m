Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hQTqj-0005RE-VX
	for mharc-grub-devel@gnu.org; Tue, 14 May 2019 05:35:54 -0400
Received: from eggs.gnu.org ([209.51.188.92]:40791)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Ovidiu.Panait@windriver.com>) id 1hQTqh-0005OP-CY
	for grub-devel@gnu.org; Tue, 14 May 2019 05:35:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Ovidiu.Panait@windriver.com>) id 1hQTqf-0006Q5-Ar
	for grub-devel@gnu.org; Tue, 14 May 2019 05:35:50 -0400
Received: from mail5.windriver.com ([192.103.53.11]:36896 helo=mail5.wrs.com)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <Ovidiu.Panait@windriver.com>)
	id 1hQTqf-0006Lj-0A
	for grub-devel@gnu.org; Tue, 14 May 2019 05:35:49 -0400
Received: from ALA-HCB.corp.ad.wrs.com (ala-hcb.corp.ad.wrs.com
	[147.11.189.41])
	by mail5.wrs.com (8.15.2/8.15.2) with ESMTPS id x4E8ftFe013255
	(version=TLSv1 cipher=AES128-SHA bits=128 verify=FAIL)
	for <grub-devel@gnu.org>; Tue, 14 May 2019 01:42:20 -0700
Received: from otp-opanait-l1.corp.ad.wrs.com (128.224.124.169) by
	ALA-HCB.corp.ad.wrs.com (147.11.189.41) with Microsoft SMTP Server id
	14.3.439.0; Tue, 14 May 2019 01:42:13 -0700
From: Ovidiu Panait <ovidiu.panait@windriver.com>
To: <grub-devel@gnu.org>
Subject: [PATCH] grub-mkconfig: Use -c instead of --printf for stat
Date: Tue, 14 May 2019 11:40:55 +0300
Message-ID: <20190514084055.12123-1-ovidiu.panait@windriver.com>
X-Mailer: git-send-email 2.17.1
MIME-Version: 1.0
Content-Type: text/plain
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 192.103.53.11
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
X-List-Received-Date: Tue, 14 May 2019 09:35:52 -0000

"--printf" only works with the stat variant provided by coreutils.

With busybox, stat will fail with the following error:
stat: unrecognized option '--printf=%T'

Usage: stat [OPTIONS] FILE...

Signed-off-by: Ovidiu Panait <ovidiu.panait@windriver.com>
---
 util/grub-mkconfig.in | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/util/grub-mkconfig.in b/util/grub-mkconfig.in
index 33332360e..9f477ff05 100644
--- a/util/grub-mkconfig.in
+++ b/util/grub-mkconfig.in
@@ -145,7 +145,7 @@ GRUB_DEVICE_BOOT_UUID="`${grub_probe} --device ${GRUB_DEVICE_BOOT} --target=fs_u
 GRUB_FS="`${grub_probe} --device ${GRUB_DEVICE} --target=fs 2> /dev/null || echo unknown`"
 
 if [ x"$GRUB_FS" = xunknown ]; then
-    GRUB_FS="$(stat -f --printf=%T / || echo unknown)"
+    GRUB_FS="$(stat -f -c %T / || echo unknown)"
 fi
 
 # Provide a default set of stock linux early initrd images.
-- 
2.20.1


