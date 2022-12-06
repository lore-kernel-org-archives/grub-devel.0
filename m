Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p2SUn-0002t2-JD
	for mharc-grub-devel@gnu.org; Tue, 06 Dec 2022 02:36:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jeremy.szu@canonical.com>)
 id 1p2SUm-0002sl-LH
 for grub-devel@gnu.org; Tue, 06 Dec 2022 02:36:04 -0500
Received: from smtp-relay-canonical-1.canonical.com ([185.125.188.121])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jeremy.szu@canonical.com>)
 id 1p2SUk-0005v3-17
 for grub-devel@gnu.org; Tue, 06 Dec 2022 02:36:04 -0500
Received: from localhost (118-163-61-247.hinet-ip.hinet.net [118.163.61.247])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp-relay-canonical-1.canonical.com (Postfix) with ESMTPSA id 4588F41C9E; 
 Tue,  6 Dec 2022 07:35:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1670312155;
 bh=kMiEdr5+mU+8bO06v6kHnTXLDyc6mkUnuCa4qw8Ss3U=;
 h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
 MIME-Version;
 b=IKvb98r6iPIpx59NKI4ACHFrWNv59ABmFPh0veEXdRbQUvuz9UfynVsl7HmMKpwyK
 iuU2BeWtXwctQtICohEzofI4f1P9HKrk4qTDub4cKFt/oRcGk6W1K1W51EtJ8wOVg0
 EhOoJiN/0mj8eAhJ8xmnsZNA/0XPwtDEb3xIcQYfIBud/2OMbB2BxB0K7EvD4eWB2l
 yg5TVqgYEyUdSyrUha0EIO+KkXXNYXv+Lw7Iic39xwa43m0l8h+ljSWTfG5cegiFwD
 t3V6EVn4Byys4S1BiE6qiU4BxF7gXAwF9E2C2+KR4kTcchYkjW2LhD0VYAoDYIMG8l
 11shpEKxQVmkQ==
From: Jeremy Szu <jeremy.szu@canonical.com>
To: grub-devel@gnu.org
Cc: Jeremy Szu <jeremy.szu@canonical.com>
Subject: [PATCH 2/3] include/grub/i386/linux.h support xloadflags
Date: Tue,  6 Dec 2022 15:35:20 +0800
Message-Id: <20221206073521.14292-3-jeremy.szu@canonical.com>
X-Mailer: git-send-email 2.38.1
In-Reply-To: <20221206073521.14292-1-jeremy.szu@canonical.com>
References: <20221206073521.14292-1-jeremy.szu@canonical.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=185.125.188.121;
 envelope-from=jeremy.szu@canonical.com;
 helo=smtp-relay-canonical-1.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
X-List-Received-Date: Tue, 06 Dec 2022 07:36:04 -0000

Protocal 2.13 (Kernel 3.14) supports xloadflags to check the kernel
supported boot loader. It's also kernel recommended to use.
---
 include/grub/i386/linux.h | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/include/grub/i386/linux.h b/include/grub/i386/linux.h
index 0fd6e1212..a868d115c 100644
--- a/include/grub/i386/linux.h
+++ b/include/grub/i386/linux.h
@@ -92,7 +92,7 @@ enum
     GRUB_VIDEO_LINUX_TYPE_SIMPLE = 0x70    /* Linear framebuffer without any additional functions.  */
   };
 
-/* For the Linux/i386 boot protocol version 2.10.  */
+/* For the Linux/i386 boot protocol version 2.13.  */
 struct linux_i386_kernel_header
 {
   grub_uint8_t code1[0x0020];
@@ -138,6 +138,12 @@ struct linux_i386_kernel_header
   grub_uint32_t kernel_alignment;
   grub_uint8_t relocatable;
   grub_uint8_t min_alignment;
+  grub_uint16_t xloadflags;		/* Boot protocol option flags */
+#define LINUX_XLF_KERNEL_64                 (1 << 0)
+#define LINUX_XLF_CAN_BE_LOADED_ABOVE_4G    (1 << 1)
+#define LINUX_XLF_EFI_HANDOVER_32           (1 << 2)
+#define LINUX_XLF_EFI_HANDOVER_64           (1 << 3)
+#define LINUX_XLF_EFI_KEXEC                 (1 << 4)
   grub_uint8_t pad[2];
   grub_uint32_t cmdline_size;
   grub_uint32_t hardware_subarch;
@@ -147,7 +153,7 @@ struct linux_i386_kernel_header
   grub_uint64_t setup_data;
   grub_uint64_t pref_address;
   grub_uint32_t init_size;
-  grub_uint32_t handover_offset;
+  grub_uint32_t handover_offset;	/* Protocal 2.11 (deprecated) */
 } GRUB_PACKED;
 
 /* Boot parameters for Linux based on 2.6.12. This is used by the setup
@@ -231,7 +237,11 @@ struct linux_kernel_params
   grub_uint32_t ofw_cif_handler;	/* b8 */
   grub_uint32_t ofw_idt;		/* bc */
 
-  grub_uint8_t padding7[0x1b8 - 0xc0];
+  grub_uint32_t ext_ramdisk_image;      /* c0 */
+  grub_uint32_t ext_ramdisk_size;       /* c4 */
+  grub_uint32_t ext_cmd_line_ptr;       /* c8 */
+
+  grub_uint8_t padding7[0x1b8 - 0xcc];
 
   union
     {
@@ -315,7 +325,8 @@ struct linux_kernel_params
   grub_uint32_t initrd_addr_max;	/* Maximum initrd address */
   grub_uint32_t kernel_alignment;	/* Alignment of the kernel */
   grub_uint8_t relocatable_kernel;	/* Is the kernel relocatable */
-  grub_uint8_t pad1[3];
+  grub_uint8_t min_alignment;
+  grub_uint16_t xloadflags;		/* Boot protocol option flags */
   grub_uint32_t cmdline_size;		/* Size of the kernel command line */
   grub_uint32_t hardware_subarch;
   grub_uint64_t hardware_subarch_data;
-- 
2.38.1


