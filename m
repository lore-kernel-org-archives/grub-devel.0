Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VyHZu-0000LP-8a
	for mharc-grub-devel@gnu.org; Wed, 01 Jan 2014 03:55:02 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40376)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VyHZj-0000K3-HY
	for grub-devel@gnu.org; Wed, 01 Jan 2014 03:54:59 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VyHZb-0007fM-2t
	for grub-devel@gnu.org; Wed, 01 Jan 2014 03:54:51 -0500
Received: from mail-la0-x22c.google.com ([2a00:1450:4010:c03::22c]:52042)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VyHZa-0007f7-Q2
	for grub-devel@gnu.org; Wed, 01 Jan 2014 03:54:43 -0500
Received: by mail-la0-f44.google.com with SMTP id ep20so6665364lab.17
	for <grub-devel@gnu.org>; Wed, 01 Jan 2014 00:54:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=from:to:subject:date:message-id;
	bh=jH0A2F8fFtTZCquHmsPInAiKQmS/tPuxy06Ujzij4yc=;
	b=WRjgQpUD5pI5NeWD/UoKMTnk6p2ud6pr+iX+kVPKawtEZNuxXl9t+yo2yQOCjh/MnI
	69ja9KIujLIMZe9Zm5gR5Zipmc+UdZCKClz+iVy8z81JOX2sQ8OlZzCC4trjJrjSMhju
	UuGSpJD/Ctm6l8kgldHF4bIMAWfBuCfjLG/Urp9LzGfefv8XuIeJ02rVtx5kHPvLi9Ws
	ypNPhGRkAcnw+LHHALP8Y9qmc04PrPI3J0tRCgR5EvLCPQh04yQXZyTB1rStdErkfA/T
	Op+tB+fscKpgdZZY8LV54Q0FArmCsPNnHDIXxhzOskOeSylYs9pnj+OR7k9Dkd4D85C6
	OVZg==
X-Received: by 10.112.185.67 with SMTP id fa3mr18037264lbc.28.1388566480792;
	Wed, 01 Jan 2014 00:54:40 -0800 (PST)
Received: from localhost.localdomain (ppp91-76-134-134.pppoe.mtu-net.ru.
	[91.76.134.134])
	by mx.google.com with ESMTPSA id r10sm40919808lag.7.2014.01.01.00.54.39
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Wed, 01 Jan 2014 00:54:40 -0800 (PST)
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: [PATCH] fix name of default boot image on AArch64
Date: Wed,  1 Jan 2014 12:54:36 +0400
Message-Id: <1388566476-1312-1-git-send-email-arvidjaar@gmail.com>
X-Mailer: git-send-email 1.8.4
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
X-List-Received-Date: Wed, 01 Jan 2014 08:55:00 -0000

According to UEFI 2.4 specification, default boot file name on AArch64
is BOOTAA64.EFI (3.4.1.1 Removable Media Boot Behavior).

---
 util/grub-install.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/util/grub-install.c b/util/grub-install.c
index 8cfe0ea..d3b9db7 100644
--- a/util/grub-install.c
+++ b/util/grub-install.c
@@ -1091,7 +1091,7 @@ main (int argc, char *argv[])
 	      efi_file = "BOOTARM.EFI";
 	      break;
 	    case GRUB_INSTALL_PLATFORM_ARM64_EFI:
-	      efi_file = "BOOTAARCH64.EFI";
+	      efi_file = "BOOTAA64.EFI";
 	      break;
 	    default:
 	      grub_util_error ("%s", _("You've found a bug"));
-- 
tg: (668add2..) u/aarch64-default-boot (depends on: master)

