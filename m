Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fdY4n-0004B4-Ro
	for mharc-grub-devel@gnu.org; Thu, 12 Jul 2018 05:39:53 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53139)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <anath.amd@gmail.com>) id 1fdY4l-0004Ax-NM
	for grub-devel@gnu.org; Thu, 12 Jul 2018 05:39:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <anath.amd@gmail.com>) id 1fdY4h-0007G5-Ov
	for grub-devel@gnu.org; Thu, 12 Jul 2018 05:39:51 -0400
Received: from mail-pl0-x243.google.com ([2607:f8b0:400e:c01::243]:39367)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <anath.amd@gmail.com>) id 1fdY4h-0007FC-Gt
	for grub-devel@gnu.org; Thu, 12 Jul 2018 05:39:47 -0400
Received: by mail-pl0-x243.google.com with SMTP id s24-v6so10444704plq.6
	for <grub-devel@gnu.org>; Thu, 12 Jul 2018 02:39:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=sender:from:to:cc:subject:date:message-id:in-reply-to:references
	:reply-to; bh=rBNFYEzTAT2bxjvz2BzRwgeN2nSEWO3oTmU1DiUB0so=;
	b=cV06S0UbbKPJjg+c6k12ZTOijAjdEXGilRMFG/3uus2vdyyxiaORtJLvBWTWnrZ2YV
	MVDLeOkgChCz+/9v3J6wUCs7vu0xA8YGE3JxB+6aGeg53Mj5aXcGPxHHwy1UqPqls1dO
	IYZ962MrjJ0Pyt/dZR0t3ZMeWrOY5wjMmFJIHfNTBpFVTq7gxAV3J1HyYlJr1ADXkHzv
	gYy89fGCKlEll3ojYGUMOcQi9ALOecDasF8J217OvbPtwGuAJ5fHOTiU2lgXEQwThxHI
	4DemjQoIFZCBkBlmwvEDOWLPT3gRY4PTUT+2CVWQwIArRHTw2YbuMXacUkOWEBFeoINw
	zz3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:sender:from:to:cc:subject:date:message-id
	:in-reply-to:references:reply-to;
	bh=rBNFYEzTAT2bxjvz2BzRwgeN2nSEWO3oTmU1DiUB0so=;
	b=s1qSZJ7tEN6pL2AE0xY2ZngpQxNwolq10Q3ui3pzrqonPBg6iLUw9Z+Ad5DBWYQpOg
	n9SDOf0lGI2zJNDWCyYYRQf6p+DfmLP9okWOi3om0Dr0bpLIkk4wS0Btnl8tXMy/5Tdm
	n0wQje5w+Et9SooMDTQKwTHNXZs6IhXJ+p36mzJj5Bzyqk3dvk2TpqlTiVQx4yPEs0VP
	7kCUaSzc1zHQFT48imqJ5bEOgjgNLNrjFDoZETgshZfVJZvz4puaVsfsab/pvX8LlGOf
	jwwN2wDY5e1pQDiO+teg7vVcgM9TPm2OECT4513JqlY/uxlScDLlkqWuanV9M5oXTy/s
	n/7g==
X-Gm-Message-State: AOUpUlGr3KWhmHLjRobGrB7hBFiDuVxIchIC86Hr3tZX7cDGgOSOqNzs
	lIiFy7SrAgN6xIRGvkTooTaS2Lmn
X-Google-Smtp-Source: AAOMgpckEeEBd/BVxD1zXxGt8HtsTs+1mMjjhqcBgJ6NqpUZpUbwr3d6BWVTmrs7scFa0GUwEQe3WQ==
X-Received: by 2002:a17:902:7790:: with SMTP id
	o16-v6mr1466851pll.130.1531388386235; 
	Thu, 12 Jul 2018 02:39:46 -0700 (PDT)
Received: from emb-Wallaby.amd.com ([202.56.249.162])
	by smtp.gmail.com with ESMTPSA id
	z90-v6sm27021413pfk.85.2018.07.12.02.39.44
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 12 Jul 2018 02:39:45 -0700 (PDT)
Sender: Arindam Nath <anath.amd@gmail.com>
From: Arindam Nath <arindam.nath@amd.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, Arindam Nath <arindam.nath@amd.com>,
	Arindam Nath <anath.amd@gmail.com>
Subject: [PATCH] i386/linux: add support for ext_lfb_base (v2)
Date: Thu, 12 Jul 2018 15:09:12 +0530
Message-Id: <20180712093912.78685-1-arindam.nath@amd.com>
X-Mailer: git-send-email 2.17.1
In-Reply-To: <20180706181210.GD14342@router-fw-old.local.net-space.pl>
References: <20180706181210.GD14342@router-fw-old.local.net-space.pl>
Reply-To: Arindam Nath <arindam.nath@amd.com>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400e:c01::243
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
X-List-Received-Date: Thu, 12 Jul 2018 09:39:53 -0000

From: Arindam Nath <anath.amd@gmail.com>

v2: changes suggested by Daniel

  - added #if defined (GRUB_MACHINE_EFI) && defined (__x86_64__)
  - moved constant definitions to the beginning of header file

v1:

The EFI Graphics Output Protocol can return a 64-bit
linear frame buffer address in some firmware/BIOS
implementations. We currently only store the lower
32-bits in the lfb_base. This will eventually be
passed to Linux kernel and the efifb driver will
incorrectly interpret the framebuffer address as
32-bit address.

The Linux kernel has already added support to handle
64-bit linear framebuffer address in the efifb driver
since quite some time now.

This patch adds the support for 64-bit linear frame
buffer address in GRUB to address the above mentioned
scenario.

Signed-off-by: Arindam Nath <arindam.nath@amd.com>
---
 grub-core/loader/i386/linux.c |  4 ++++
 include/grub/i386/linux.h     | 12 +++++++++++-
 2 files changed, 15 insertions(+), 1 deletion(-)

diff --git a/grub-core/loader/i386/linux.c b/grub-core/loader/i386/linux.c
index 083f9417c..246945abe 100644
--- a/grub-core/loader/i386/linux.c
+++ b/grub-core/loader/i386/linux.c
@@ -306,6 +306,10 @@ grub_linux_setup_video (struct linux_kernel_params *params)
   params->lfb_line_len = mode_info.pitch;
 
   params->lfb_base = (grub_size_t) framebuffer;
+#if defined (GRUB_MACHINE_EFI) && defined (__x86_64__)
+  params->ext_lfb_base = (grub_size_t) (((grub_uint64_t)(grub_size_t) framebuffer) >> 32);
+  params->capabilities |= VIDEO_CAPABILITY_64BIT_BASE;
+#endif
   params->lfb_size = ALIGN_UP (params->lfb_line_len * params->lfb_height, 65536);
 
   params->red_mask_size = mode_info.red_mask_size;
diff --git a/include/grub/i386/linux.h b/include/grub/i386/linux.h
index da0ca3b83..04d277b4e 100644
--- a/include/grub/i386/linux.h
+++ b/include/grub/i386/linux.h
@@ -43,6 +43,13 @@
 
 #define GRUB_LINUX_CL_MAGIC		0xA33F
 
+#if defined (GRUB_MACHINE_EFI) && defined (__x86_64__)
+
+#define VIDEO_CAPABILITY_SKIP_QUIRKS	(1 << 0)
+#define VIDEO_CAPABILITY_64BIT_BASE	(1 << 1)	/* Frame buffer base is 64-bit */
+
+#endif
+
 #ifdef __x86_64__
 
 #define GRUB_LINUX_EFI_SIGNATURE	\
@@ -188,8 +195,11 @@ struct linux_kernel_params
   grub_uint16_t lfb_pages;		/* 32 */
   grub_uint16_t vesa_attrib;		/* 34 */
   grub_uint32_t capabilities;		/* 36 */
+#if defined (GRUB_MACHINE_EFI) && defined (__x86_64__)
+  grub_uint32_t ext_lfb_base;		/* 3a */
+#endif
 
-  grub_uint8_t padding3[0x40 - 0x3a];
+  grub_uint8_t padding3[0x40 - 0x3e];
 
   grub_uint16_t apm_version;		/* 40 */
   grub_uint16_t apm_code_segment;	/* 42 */
-- 
2.17.1


