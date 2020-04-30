Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jUE3y-0003Hj-5B
	for mharc-grub-devel@gnu.org; Thu, 30 Apr 2020 14:37:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39620)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <joonas.kylmala@iki.fi>) id 1jUE3s-0003Ce-5Y
 for grub-devel@gnu.org; Thu, 30 Apr 2020 14:37:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.90_1)
 (envelope-from <joonas.kylmala@iki.fi>) id 1jUE3r-0006F9-9L
 for grub-devel@gnu.org; Thu, 30 Apr 2020 14:37:27 -0400
Received: from mx1.riseup.net ([198.252.153.129]:49402)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <joonas.kylmala@iki.fi>)
 id 1jUE3p-0006Ev-9z
 for grub-devel@gnu.org; Thu, 30 Apr 2020 14:37:26 -0400
Received: from bell.riseup.net (unknown [10.0.1.178])
 (using TLSv1 with cipher ECDHE-RSA-AES256-SHA (256/256 bits))
 (Client CN "*.riseup.net",
 Issuer "Sectigo RSA Domain Validation Secure Server CA" (not verified))
 by mx1.riseup.net (Postfix) with ESMTPS id 49CkdF73DdzFdlK;
 Thu, 30 Apr 2020 11:37:21 -0700 (PDT)
X-Riseup-User-ID: 9A9AB55A3E24033B9054553FFE59C71562DA8F52AF55DB83FA95A40080DC455C
Received: from [127.0.0.1] (localhost [127.0.0.1])
 by bell.riseup.net (Postfix) with ESMTPSA id 49CkdD6QKvzJmw3;
 Thu, 30 Apr 2020 11:37:20 -0700 (PDT)
From: =?UTF-8?q?Joonas=20Kylm=C3=A4l=C3=A4?= <joonas.kylmala@iki.fi>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>,
 =?UTF-8?q?Joonas=20Kylm=C3=A4l=C3=A4?= <joonas.kylmala@iki.fi>
Subject: [PATCH] coreboot: Remove GRUB_PACKED from grub_linuxbios_mem_region
 struct
Date: Thu, 30 Apr 2020 21:36:51 +0300
Message-Id: <20200430183651.535-1-joonas.kylmala@iki.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: neutral client-ip=198.252.153.129;
 envelope-from=joonas.kylmala@iki.fi; helo=mx1.riseup.net
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/04/30 12:38:23
X-ACL-Warn: Detected OS   = Linux 3.11 and newer [fuzzy]
X-Received-From: 198.252.153.129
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
X-List-Received-Date: Thu, 30 Apr 2020 18:37:28 -0000

GRUB_PACKED allowed only using this struct with architectures
that use 4 byte or less aligned memory pointers. Coreboot doesn't use
the packed attribute when writing this to the coreboot table meaning
it is safe to remove GRUB_PACKED here.

This change makes it now possible to support 64 bit architectures that
expect 8 byte aligned pointers.

Signed-off-by: Joonas Kylmälä <joonas.kylmala@iki.fi>
---
 include/grub/coreboot/lbio.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/grub/coreboot/lbio.h b/include/grub/coreboot/lbio.h
index 5076d36c7..3a640fcae 100644
--- a/include/grub/coreboot/lbio.h
+++ b/include/grub/coreboot/lbio.h
@@ -97,7 +97,7 @@ struct grub_linuxbios_mem_region
   grub_uint64_t size;
 #define GRUB_MACHINE_MEMORY_AVAILABLE		1
   grub_uint32_t type;
-} GRUB_PACKED;
+};
 typedef struct grub_linuxbios_mem_region *mem_region_t;
 
 grub_err_t
-- 
2.20.1


