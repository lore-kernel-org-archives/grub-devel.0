Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dszEZ-0000QO-Nn
	for mharc-grub-devel@gnu.org; Fri, 15 Sep 2017 18:37:15 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42569)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <david.e.box@linux.intel.com>) id 1dszEW-0000OQ-En
	for grub-devel@gnu.org; Fri, 15 Sep 2017 18:37:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <david.e.box@linux.intel.com>) id 1dszES-0006sr-I8
	for grub-devel@gnu.org; Fri, 15 Sep 2017 18:37:12 -0400
Received: from mga01.intel.com ([192.55.52.88]:21143)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <david.e.box@linux.intel.com>)
	id 1dszES-0006sQ-AL
	for grub-devel@gnu.org; Fri, 15 Sep 2017 18:37:08 -0400
Received: from orsmga002.jf.intel.com ([10.7.209.21])
	by fmsmga101.fm.intel.com with ESMTP/TLS/DHE-RSA-AES256-GCM-SHA384;
	15 Sep 2017 15:37:06 -0700
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="5.42,399,1500966000"; d="scan'208";a="135895746"
Received: from linux.intel.com ([10.54.29.200])
	by orsmga002.jf.intel.com with ESMTP; 15 Sep 2017 15:37:06 -0700
Received: from debox1-dev.jf.intel.com (debox1-dev.jf.intel.com [10.54.75.155])
	by linux.intel.com (Postfix) with ESMTP id 003FB580392
	for <grub-devel@gnu.org>; Fri, 15 Sep 2017 15:37:05 -0700 (PDT)
From: "David E. Box" <david.e.box@linux.intel.com>
To: grub-devel@gnu.org
Subject: [PATCH v2] tsc: Change default tsc calibration method to pmtimer on
	EFI systems
Date: Fri, 15 Sep 2017 15:37:05 -0700
Message-Id: <20170915223705.20758-1-david.e.box@linux.intel.com>
X-Mailer: git-send-email 2.13.5
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 192.55.52.88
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
X-List-Received-Date: Fri, 15 Sep 2017 22:37:13 -0000

On efi systems, make pmtimer based tsc calibration the default over the
pit. This prevents Grub from hanging on Intel SoC systems that power gate
the pit.

Signed-off-by: David E. Box <david.e.box@linux.intel.com>
---
ChangeLog:

v2: Make pmtimer the default. Keep the rest in the original order.

v1: Make efi timer the default followed by the pmtimer.

 grub-core/kern/i386/tsc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/grub-core/kern/i386/tsc.c b/grub-core/kern/i386/tsc.c
index 2e85289d8..5b9da7c86 100644
--- a/grub-core/kern/i386/tsc.c
+++ b/grub-core/kern/i386/tsc.c
@@ -68,7 +68,7 @@ grub_tsc_init (void)
 #ifdef GRUB_MACHINE_XEN
   (void) (grub_tsc_calibrate_from_xen () || calibrate_tsc_hardcode());
 #elif defined (GRUB_MACHINE_EFI)
-  (void) (grub_tsc_calibrate_from_pit () || grub_tsc_calibrate_from_pmtimer () || grub_tsc_calibrate_from_efi() || calibrate_tsc_hardcode());
+  (void) (grub_tsc_calibrate_from_pmtimer () || grub_tsc_calibrate_from_pit () || grub_tsc_calibrate_from_efi() || calibrate_tsc_hardcode());
 #elif defined (GRUB_MACHINE_COREBOOT)
   (void) (grub_tsc_calibrate_from_pmtimer () || grub_tsc_calibrate_from_pit () || calibrate_tsc_hardcode());
 #else
-- 
2.13.5


