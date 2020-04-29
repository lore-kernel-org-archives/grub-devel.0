Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jTkLM-00073d-4U
	for mharc-grub-devel@gnu.org; Wed, 29 Apr 2020 06:53:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:43580)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <MChang@suse.com>) id 1jTkLJ-0006zH-Nd
 for grub-devel@gnu.org; Wed, 29 Apr 2020 06:53:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.90_1)
 (envelope-from <MChang@suse.com>) id 1jTkLF-0007t3-A5
 for grub-devel@gnu.org; Wed, 29 Apr 2020 06:53:29 -0400
Received: from m4a0073g.houston.softwaregrp.com ([15.124.2.131]:52947)
 by eggs.gnu.org with esmtps (TLS1.2:DHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <MChang@suse.com>) id 1jTkLE-0007lw-OG
 for grub-devel@gnu.org; Wed, 29 Apr 2020 06:53:24 -0400
Received: FROM m4a0073g.houston.softwaregrp.com (15.120.17.146) BY
 m4a0073g.houston.softwaregrp.com WITH ESMTP FOR grub-devel@gnu.org;
 Wed, 29 Apr 2020 10:51:14 +0000
Received: from M4W0334.microfocus.com (2002:f78:1192::f78:1192) by
 M4W0334.microfocus.com (2002:f78:1192::f78:1192) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA256_P256) id
 15.1.1591.10; Wed, 29 Apr 2020 10:47:40 +0000
Received: from NAM11-DM6-obe.outbound.protection.outlook.com (15.124.8.11) by
 M4W0334.microfocus.com (15.120.17.146) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA256_P256) id
 15.1.1591.10 via Frontend Transport; Wed, 29 Apr 2020 10:47:40 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Z5/h+DWNUyro6TgKCCUMO0JkeH3PN+cgN6PwMBWZBe/KgJv79adtSMOcXjxe0gWPrKdnjCdFMuYKr5cIN7obkRDVU+TCwSWbB2GCBYbfT9PwtxPMHF8/QWl7fohsqnyYHEqVOBRyegqRl06X7Cbb2dWQy7w2v8E+rS/VP8xYyz2cN/ia9vdrUdo2M2Ayz8klFnOraNl6RoJP2yv3O/VBPQf2MmW5pBTBAHsUyyzZMGn51L5lnn9mtHAkTGlx+ilKbuOcewApGDYRoo+IW2sMveZBVWOD5HnEE9lHYKUdkjAgEkPZzdh1/XiX7EsjdIZ9BE2/2uBK0ZmEbh2E13ZuiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xIMRgNZYzIahkY41+dnaa39gCA22KEdP20tGCok9Pmw=;
 b=NcJm+aOHioFGHgRDAVO2ljwItFVwbUL7aX7exKfFWBtxbzoryLd0GNq8uC/k5Srv9sCjTdFL179APpj2selQroMJVdmRfao6npqZa6KD9RtkKhGcEeHgieN7pE+NxAyBZuE7TrLLnmoaWkqEtcg+13uCEf6quH8cKYmqhoMuuGY4WkLBqtxL8G7myEg/fgZ8oxS/ymvS5gK34X0QL1saMGlQUVOkK6Sde9uM6eOGD2lY8dftk8JWl5MUpwMJQanSXsql6zioCfTSMS3rux0ErRHyQRsnE/GjU/yB/1Wza388Y3TNC27p7DdmTCzKgmV+KhaFGPPdc8jd9FL/9AtqRg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=suse.com;
Received: from CH2PR18MB3142.namprd18.prod.outlook.com (2603:10b6:610:24::12)
 by CH2PR18MB3269.namprd18.prod.outlook.com (2603:10b6:610:27::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.2937.22; Wed, 29 Apr
 2020 10:47:38 +0000
Received: from CH2PR18MB3142.namprd18.prod.outlook.com
 ([fe80::7166:12c3:1972:ea43]) by CH2PR18MB3142.namprd18.prod.outlook.com
 ([fe80::7166:12c3:1972:ea43%7]) with mapi id 15.20.2937.020; Wed, 29 Apr 2020
 10:47:37 +0000
Date: Wed, 29 Apr 2020 18:47:24 +0800
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
CC: Anthony Iliopoulos <ailiopoulos@suse.com>, Egbert Eich <eich@suse.com>,
 Jan Kara <jack@suse.cz>, Qu Wenruo <wqu@suse.de>
Subject: [PATCH] grub-install: force journal draining to ensure data integrity
Message-ID: <20200429104724.GA10152@mercury>
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
User-Agent: Mutt/1.10.1 (2018-07-13)
X-ClientProxiedBy: LO2P123CA0006.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:a6::18) To CH2PR18MB3142.namprd18.prod.outlook.com
 (2603:10b6:610:24::12)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from mercury (2001:b400:e209:3320:a736:2e12:7da6:3e33) by
 LO2P123CA0006.GBRP123.PROD.OUTLOOK.COM (2603:10a6:600:a6::18) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.2958.20 via Frontend Transport; Wed, 29 Apr 2020 10:47:34 +0000
X-Originating-IP: [2001:b400:e209:3320:a736:2e12:7da6:3e33]
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: fa0b8629-14da-47cc-dd4c-08d7ec2abb88
X-MS-TrafficTypeDiagnostic: CH2PR18MB3269:
X-LD-Processed: 856b813c-16e5-49a5-85ec-6f081e13b527,ExtFwd
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <CH2PR18MB3269054817C1FA861C44EC77ABAD0@CH2PR18MB3269.namprd18.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:10000;
X-Forefront-PRVS: 03883BD916
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH2PR18MB3142.namprd18.prod.outlook.com; PTR:; CAT:NONE;
 SFTY:;
 SFS:(4636009)(376002)(39860400002)(366004)(346002)(396003)(136003)(9576002)(66556008)(316002)(66946007)(66476007)(8936002)(2906002)(54906003)(33656002)(8676002)(478600001)(86362001)(186003)(5660300002)(4326008)(6916009)(1076003)(16526019)(6496006)(9686003)(52116002)(33716001)(6666004)(55016002)(2004002);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 8J1HfZi86IQFHd7HsAUzA5S88rU6EFEsBDwd+7RApjaTSTtfOcVkGXsaHgYHhjmgWu3tE3o8aeQkOEKCVPah3V8SgUoIguTl2a71Q4uNL3GBSJNLTJUgTx+IL4M9/huE6xsh7qHwrAiyvThhZRagv2fxmPhWpYsG5opd2lhte04dHktmVAfvxTEhWZDDYL4dpJAJ1zaTN9vCaFHUqhThhV6rleyMUL7jqyINGc5inNVc2aoQll3qFTW807w4nWBjSezvjsr2hv+YREtOGtHgAw2SUR6WWfQV/1H/JMl2rmmQp9goE/33cn2ZwvtPXCx+yb0xQtawz2YE31nJ/Hiko3lnJE4pXOPaL+pFPv8q2eG85v1H53dqZiM35EanlGiIzDmghCUo8W5sthPC9ZMyX6e06uJo+zqZQtkKCYC7cunzj0vUFUnOS9RYc+kL23PJ/6GbNhjhFJCV6TlJt1H/9GTl21bVaX/KZD6LO/BsUfAyPU0aCOCBtFyAndxxEOsaDkV5FcaJdOHpL3dlZd8W8GN6TSU/+Rj0qjakhVIkIt0+hnXa0bPs5oVaT6aZrZTO
X-MS-Exchange-AntiSpam-MessageData: hRWmm6nLufliPb9OH+o8ajGc8Un6Iox14qBKqry9tYl8dydsoIKbCvr3ej/YbuBXxTjci6SdSJOLaoj+nCcUNvYiBJK8CTqK3ytHZV6oV3Mgu39cK9iQPFC/9mmlwDOSW0Gpd9GUy1hr4ETidQbwYkE1aie0bVIhNHfDKFUH28Ry1pO3MOWSz71g2JSd44xw/+XXmziRgnT99GtHCFIAM2DDBsEJchosdzK65BQm6MdktrV0RXR4NrVCNRCKOBCepgSyevwNQ+MK9whTV5wZheH1DWDAt+sA/9SsX8HPJ4Z7wddBgKye/rAhD4m2Lx6ZyU0N7MY2rv7IXbYX7+oyn37BKFveNxkGtPadk+a4TEXBUqK3xVh1y3iuMGbwkLMxYJ2LL/LqNOAzff26RfHlC7lre6Mq2RYZ2XKOMaou15RAy8ZArcOg20LCETv+zH5nrSJsG2aTu3Vr9dekdoq+2ObGDAzDg/F365y04N4W87ISGykoUifkLiCTPlM1808lbJo45o2JcZnVeJF2BvEsbTY6LMUnuR4ZFMRTBXtGEiO1L+pEE2J8de4y5FYmj5k1g1itGc5wRRJ4hJzRXzU7wiPC4Uv+JxVmRAKPxvf2Jh2hGOB8nVaWTVC8lTgyOUenn1zvJeVsR9sADEv8H4kwjdKx3e1UkQRrqfGotaerFz/ccRRRBxJ//ClV762WE0cQHH/NO1cvT3ku9ABxo2IOihc2OKRWZhVO7HXj5LB3GeAG+VrYX1Nqr0vG8e7vX4ZuFH7XOFwlA1TXDN+1g5zykfyNQYvMymvZmkDmtRPN6+n2sareUVByXUWAHQFI0FHgWKmP9fyTytuaEpxGCkDu7Ak5Lad24Ypl3i6/YLTic4ibl/W2T22/D/OuDgIXKKHX
X-MS-Exchange-CrossTenant-Network-Message-Id: fa0b8629-14da-47cc-dd4c-08d7ec2abb88
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Apr 2020 10:47:37.6924 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 856b813c-16e5-49a5-85ec-6f081e13b527
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2yPFwTSRuAvg9kLF718wxKGT2LQ/BB53aTG9cTS2U3ofLpnLtpoQ42zg+a1vRrWW
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR18MB3269
X-OriginatorOrg: suse.com
Received-SPF: pass client-ip=15.124.2.131; envelope-from=MChang@suse.com;
 helo=m4a0073g.houston.softwaregrp.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/04/29 06:53:19
X-ACL-Warn: Detected OS   = Linux 3.11 and newer [fuzzy]
X-Received-From: 15.124.2.131
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 29 Apr 2020 10:53:30 -0000

In XFS, the system would end up in unbootable state if an abrupt power
off after grub-install is occuring. It can be easily reproduced with.

  grub-install /dev/vda; reboot -f

The grub error would show many different kinds of corruption in
filesystem and the problem boils down to incompleted journal transaction
which would leave pending writes behind in the on-disk journal. It is
therefore necessary to recover the system via re-mounting the filesystem
from linux system that all pending journal log can be replayed.

On the other hand if journal draining can be enforced by grub-install
then it can bring more resilience to such abrupt power loss. The fsync
is not enough here for XFS, because that only writes in-memory log to
on-disk (ie makes sure broken state can be repaired). Unfortunately
there's no designated system call to serve solely for the journal
draining, so it can only be achieved via fsfreeze system call that the
journal draining can happen as a byproduct during the process.

This patch adds fsfreeze/unfreeze at the end of grub-install to induce
journal draining on journaled file system. However btrfs is excluded
from the list as it is using fsync to drain journal and also is not
desired as reportedly having negative side effect. With this patch
applied, the boot falilure can no longer be reproduced with above
procedure.

Signed-off-by: Michael Chang <mchang@suse.com>
---
 Makefile.util.def                    |  1 +
 grub-core/osdep/basic/journaled_fs.c | 26 +++++++++++++++++++
 grub-core/osdep/journaled_fs.c       |  5 ++++
 grub-core/osdep/linux/journaled_fs.c | 48 ++++++++++++++++++++++++++++++++++++
 include/grub/util/install.h          |  2 ++
 util/grub-install.c                  | 20 +++++++++++++++
 6 files changed, 102 insertions(+)
 create mode 100644 grub-core/osdep/basic/journaled_fs.c
 create mode 100644 grub-core/osdep/journaled_fs.c
 create mode 100644 grub-core/osdep/linux/journaled_fs.c

diff --git a/Makefile.util.def b/Makefile.util.def
index d9e2bd84d..8461f7b20 100644
--- a/Makefile.util.def
+++ b/Makefile.util.def
@@ -652,6 +652,7 @@ program = {
   common = util/resolve.c;
   common = grub-core/kern/emu/argp_common.c;
   common = grub-core/osdep/init.c;
+  common = grub-core/osdep/journaled_fs.c;
 
   ldadd = '$(LIBLZMA)';
   ldadd = libgrubmods.a;
diff --git a/grub-core/osdep/basic/journaled_fs.c b/grub-core/osdep/basic/journaled_fs.c
new file mode 100644
index 000000000..9d8245704
--- /dev/null
+++ b/grub-core/osdep/basic/journaled_fs.c
@@ -0,0 +1,26 @@
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2010,2011,2012,2013  Free Software Foundation, Inc.
+ *
+ *  GRUB is free software: you can redistribute it and/or modify
+ *  it under the terms of the GNU General Public License as published by
+ *  the Free Software Foundation, either version 3 of the License, or
+ *  (at your option) any later version.
+ *
+ *  GRUB is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ *  GNU General Public License for more details.
+ *
+ *  You should have received a copy of the GNU General Public License
+ *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
+ */
+
+#include <grub/util/install.h>
+
+int
+grub_install_sync_fs_journal (const char *path)
+{
+  return 1;
+}
+
diff --git a/grub-core/osdep/journaled_fs.c b/grub-core/osdep/journaled_fs.c
new file mode 100644
index 000000000..fa5d0a199
--- /dev/null
+++ b/grub-core/osdep/journaled_fs.c
@@ -0,0 +1,5 @@
+#ifdef __linux__
+#include "linux/journaled_fs.c"
+#else
+#include "basic/journaled_fs.c"
+#endif
diff --git a/grub-core/osdep/linux/journaled_fs.c b/grub-core/osdep/linux/journaled_fs.c
new file mode 100644
index 000000000..0fa8360b1
--- /dev/null
+++ b/grub-core/osdep/linux/journaled_fs.c
@@ -0,0 +1,48 @@
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2010,2011,2012,2013  Free Software Foundation, Inc.
+ *
+ *  GRUB is free software: you can redistribute it and/or modify
+ *  it under the terms of the GNU General Public License as published by
+ *  the Free Software Foundation, either version 3 of the License, or
+ *  (at your option) any later version.
+ *
+ *  GRUB is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ *  GNU General Public License for more details.
+ *
+ *  You should have received a copy of the GNU General Public License
+ *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
+ */
+
+#include <fcntl.h>
+#include <linux/fs.h>
+#include <sys/ioctl.h>
+#include <errno.h>
+#include <grub/util/install.h>
+
+int
+grub_install_sync_fs_journal (const char *path)
+{
+  int fd, ret;
+
+  fd = open (path, O_RDONLY);
+
+  if (fd == -1)
+    return 1;
+
+  if (ioctl (fd, FIFREEZE, 0) == 0)
+    {
+      ioctl(fd, FITHAW, 0);
+      ret = 1;
+    }
+  else if (errno == EOPNOTSUPP)
+    ret = 1;
+  else
+    ret = 0;
+
+  close (fd);
+  return ret;
+}
+
diff --git a/include/grub/util/install.h b/include/grub/util/install.h
index 2631b1074..775c7442b 100644
--- a/include/grub/util/install.h
+++ b/include/grub/util/install.h
@@ -265,4 +265,6 @@ grub_util_get_target_name (const struct grub_install_image_target_desc *t);
 extern char *grub_install_copy_buffer;
 #define GRUB_INSTALL_COPY_BUFFER_SIZE 1048576
 
+int
+grub_install_sync_fs_journal (const char *path);
 #endif
diff --git a/util/grub-install.c b/util/grub-install.c
index 8970b73aa..843aa9fd4 100644
--- a/util/grub-install.c
+++ b/util/grub-install.c
@@ -42,6 +42,7 @@
 #include <grub/emu/config.h>
 #include <grub/util/ofpath.h>
 #include <grub/hfsplus.h>
+#include <grub/time.h>
 
 #include <string.h>
 
@@ -1962,6 +1963,25 @@ main (int argc, char *argv[])
       break;
     }
 
+  {
+    const char *journaled_fs[] = {"xfs", "ext2", NULL};
+    int i;
+
+    for (i = 0; journaled_fs[i]; ++i)
+      if (grub_strcmp (grub_fs->name, journaled_fs[i]) == 0)
+	{
+	  int retries = 10;
+
+	  /* If the fs is already frozen at that point, we could generally
+	   * expected that it will be soon unfrozen again (assuming some other
+	   * process has frozen it for snapshotting or something), so we may
+	   * as well retry a few (limited) times in a delay loop. */
+	  while (retries-- && !grub_install_sync_fs_journal (grubdir))
+	    grub_sleep (1);
+	  break;
+	}
+  }
+
   fprintf (stderr, "%s\n", _("Installation finished. No error reported."));
 
   /* Free resources.  */
-- 
2.16.4


