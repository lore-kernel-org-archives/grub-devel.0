Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fujlX-0002Yy-4L
	for mharc-grub-devel@gnu.org; Tue, 28 Aug 2018 15:35:03 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45017)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dannf@dannf.org>) id 1fujlR-0002Wr-OW
	for grub-devel@gnu.org; Tue, 28 Aug 2018 15:34:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dannf@dannf.org>) id 1fujlO-0001en-B1
	for grub-devel@gnu.org; Tue, 28 Aug 2018 15:34:57 -0400
Received: from complete.lackof.org ([198.49.126.79]:56352)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <dannf@dannf.org>) id 1fujlO-0001aW-2g
	for grub-devel@gnu.org; Tue, 28 Aug 2018 15:34:54 -0400
Received: from localhost (c-107-2-141-103.hsd1.co.comcast.net [107.2.141.103])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256
	bits)) (Client did not present a certificate)
	by complete.lackof.org (Postfix) with ESMTPSA id EDE6D33E0041;
	Tue, 28 Aug 2018 13:34:51 -0600 (MDT)
From: dann frazier <dann.frazier@canonical.com>
To: grub-devel@gnu.org,
	Leif Lindholm <leif.lindholm@linaro.org>
Subject: [RFC][PATCH 0/2] grub-install: Use arm-efi target EFI-mode QEMU virt
	machines
Date: Tue, 28 Aug 2018 13:33:46 -0600
Message-Id: <20180828193348.31676-1-dann.frazier@canonical.com>
X-Mailer: git-send-email 2.18.0
X-Virus-Scanned: clamav-milter 0.100.1 at complete.lackof.org
X-Virus-Status: Clean
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 198.49.126.79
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
X-List-Received-Date: Tue, 28 Aug 2018 19:34:59 -0000

Now that Leif has fixed up the arm-uefi target, I'm looking at adding that
support into Debian/Ubuntu for virtual machines. One issue is that
'grub-install' errors out by default when only the arm-efi flavor is
installed:

$ sudo grub-install
grub-install: error: /usr/lib/grub/arm-uboot/modinfo.sh doesn't exist. Please specify --target or --directory

This series avoids that by whitelisting EFI-based linux/virt platforms.

dann frazier (2):
  Factor out EFI detection into its own function
  arm: grub-install: Default to arm-efi target in EFI-based QEMU virt
    models

 grub-core/osdep/basic/platform.c   |  6 ++++
 grub-core/osdep/linux/platform.c   | 57 +++++++++++++++++++++++++++---
 grub-core/osdep/windows/platform.c | 16 +++++++--
 include/grub/util/install.h        |  3 ++
 util/grub-install.c                |  2 +-
 5 files changed, 77 insertions(+), 7 deletions(-)

-- 
2.18.0


