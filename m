Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1osDUk-0000Qg-UE
	for mharc-grub-devel@gnu.org; Mon, 07 Nov 2022 20:33:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <arsen@aarsen.me>) id 1osBS7-0007op-LG
 for grub-devel@gnu.org; Mon, 07 Nov 2022 18:22:52 -0500
Received: from mout-p-103.mailbox.org ([2001:67c:2050:0:465::103])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <arsen@aarsen.me>) id 1osBS5-0004sW-T2
 for grub-devel@gnu.org; Mon, 07 Nov 2022 18:22:51 -0500
Received: from smtp2.mailbox.org (smtp2.mailbox.org [10.196.197.2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4N5nMN3MgQz9sm6;
 Tue,  8 Nov 2022 00:22:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aarsen.me; s=MBO0001; 
 t=1667863360;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding;
 bh=Y7us0jr0gkcOC+JFuLhD/HJcSQj6QqJp3LDzX1xCZHc=;
 b=nWUauzWJTi/2UIkXO1Mo14P/NqnfErjMjIS/8AuGRz+eJRTgzh3AOVSlivOEwuoDLR65m+
 1tXnPWDX1OXzdhwXkjO+qzUT2TjABLqfTCges4oNmifnh99KcjCxSsxRmBU3VoRwYP0vHs
 hyyy6vDyV7tungCtoewuaGCzQbybceN4w91oWI3F+4pxEth7TaNwKspy3iQWX9cI25/XLQ
 NWoDrLgxpm/hU64FjH8FpS5/KvZwFfsk3k04BXmy+3AgtTD0IggVsmvx9MNDgOFOxkvAXx
 m00RLowrLgfDHYnteJl7jTgXzDjWwaOz/HWnMFn6iuoWvbecMP2OSz+RdcpNnA==
From: =?UTF-8?q?Arsen=20Arsenovi=C4=87?= <arsen@aarsen.me>
To: grub-devel@gnu.org
Cc: =?UTF-8?q?Arsen=20Arsenovi=C4=87?= <arsen@aarsen.me>
Subject: [PATCH] grub-core: Pass -P to zpool status
Date: Tue,  8 Nov 2022 00:22:36 +0100
Message-Id: <20221107232236.3693358-1-arsen@aarsen.me>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2001:67c:2050:0:465::103;
 envelope-from=arsen@aarsen.me; helo=mout-p-103.mailbox.org
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 07 Nov 2022 20:33:41 -0500
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 07 Nov 2022 23:22:54 -0000

zpool status by default prints basenames of VDEVs, which means that GRUB
would have to go around guessing to see whether a VDEV exists.  Instead,
it'd be more robust to simply tell zpool to give us full paths to VDEVs
via -P.
---
Hey there,

While setting up a new GNU+Linux install on a ZFS root, using /dev/disk/by-id/
aliases for VDEVs rather than just /dev/?d* nodes, grub-mkconfig started
failing as a result of (for instance) /dev/ata-... not existing.  This was
caused by a workaround for zfs status not printing full paths to VDEVs by
default, but this can be solved more directly by just telling zpool status to
print full paths instead.

Apologies if I missed anything, I'm writing this in a hurry during a very
hectic week.

Thanks!

 grub-core/osdep/unix/getroot.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/grub-core/osdep/unix/getroot.c b/grub-core/osdep/unix/getroot.c
index 7d2a29f31..cde821eb9 100644
--- a/grub-core/osdep/unix/getroot.c
+++ b/grub-core/osdep/unix/getroot.c
@@ -229,14 +229,15 @@ grub_util_find_root_devices_from_poolname (char *poolname)
   char name[PATH_MAX + 1], state[257], readlen[257], writelen[257];
   char cksum[257], notes[257];
   unsigned int dummy;
-  const char *argv[4];
+  const char *argv[5];
   pid_t pid;
   int fd;
 
   argv[0] = "zpool";
   argv[1] = "status";
-  argv[2] = poolname;
-  argv[3] = NULL;
+  argv[2] = "-P";
+  argv[3] = poolname;
+  argv[4] = NULL;
 
   pid = grub_util_exec_pipe (argv, &fd);
   if (!pid)
-- 
2.38.1


