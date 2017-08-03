Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ddD1g-0000HD-FU
	for mharc-grub-devel@gnu.org; Thu, 03 Aug 2017 06:06:44 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45613)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1ddD1c-0000F2-Bu
	for grub-devel@gnu.org; Thu, 03 Aug 2017 06:06:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1ddD1a-00045x-5J
	for grub-devel@gnu.org; Thu, 03 Aug 2017 06:06:40 -0400
Received: from mail-wm0-x22f.google.com ([2a00:1450:400c:c09::22f]:33499)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1ddD1Z-000459-W4
	for grub-devel@gnu.org; Thu, 03 Aug 2017 06:06:38 -0400
Received: by mail-wm0-x22f.google.com with SMTP id k20so3354636wmg.0
	for <grub-devel@gnu.org>; Thu, 03 Aug 2017 03:06:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=from:to:cc:subject:date:message-id:in-reply-to:references;
	bh=32S8GFOcbnzTlkBrAHmsW7W0VBoxuYyyyJoVcJReO+I=;
	b=ku91cuMJv7xOyux13LBvGNTyAIp3WA4yUEYbt/ntalcw/m5j7hexbz2Dq7HcHa7+rY
	ptBi6ZiYPtncfSYXJwwXYkN7MI8tL5ocGBLQ2a3Ygp/sK8L7RA9GVAp4Q4JzWdNJCcSQ
	ZWUzOtIZomBoDhLCkmUsZWIW5r1i0ofzKBOLU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
	:references;
	bh=32S8GFOcbnzTlkBrAHmsW7W0VBoxuYyyyJoVcJReO+I=;
	b=Vr3u3GldLCnue8Np+hsIyFktjEbeQ6wAOi43sXJr41A1c1mbKgK8TRhi4gKAusSKzF
	DnPyWVhjV+DHXOvLL8LB56mfVBUEqy4sIrUY7FNRYv1hTHFYL7FDRnchwp3m+oMOCKv8
	GiDW3rlEocxGuWZdm8t1ulLjV54SD1VUjcIPSfPE6FnLZkW7VI58QNc1Jn2TO6dYjQ36
	mwfjUKmDBV3nJZTZieXM65BKgX9Uf39bR61GcLEftgqMaXDErytpQ1yfSmINYwfSn29q
	Aqpp3jpWZhTcGQJLrwMqi5EXC30U4Zz2bAfVA6pnBQjwgqFz2fpy7NdTkWUCJf+qCm8P
	9YHg==
X-Gm-Message-State: AIVw113XzDZLv0mrzmw3rE+4IFjp/kl/iQmZhPz2xqaANUEUsO8kCUrq
	aZrYKTuo8XGhfUIYhHvCuQ==
X-Received: by 10.28.31.197 with SMTP id f188mr761287wmf.62.1501754796659;
	Thu, 03 Aug 2017 03:06:36 -0700 (PDT)
Received: from vanye.hemma.eciton.net
	(cpc92316-cmbg19-2-0-cust118.5-4.cable.virginm.net. [82.12.0.119])
	by smtp.gmail.com with ESMTPSA id e5sm2274543wre.24.2017.08.03.03.06.35
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 03 Aug 2017 03:06:36 -0700 (PDT)
From: Leif Lindholm <leif.lindholm@linaro.org>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>
Subject: [PATCH v2 02/14] efi: add central copy of grub_efi_find_mmap_size
Date: Thu,  3 Aug 2017 11:04:20 +0100
Message-Id: <20170803100432.29913-3-leif.lindholm@linaro.org>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20170803100432.29913-1-leif.lindholm@linaro.org>
References: <20170803100432.29913-1-leif.lindholm@linaro.org>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::22f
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
X-List-Received-Date: Thu, 03 Aug 2017 10:06:42 -0000

There are several implementations of this function in the tree.
Add a central version in grub-core/efi/mm.c.

Taken from grub-core/loader/i386/linux.c, changing some hard-coded constants
to use macros from efi/memory.h.

Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
---
 grub-core/kern/efi/mm.c | 44 ++++++++++++++++++++++++++++++++++++++++++++
 include/grub/efi/efi.h  |  1 +
 2 files changed, 45 insertions(+)

diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
index 20a47aaf5..31ca703ec 100644
--- a/grub-core/kern/efi/mm.c
+++ b/grub-core/kern/efi/mm.c
@@ -217,6 +217,50 @@ grub_efi_finish_boot_services (grub_efi_uintn_t *outbuf_size, void *outbuf,
   return GRUB_ERR_NONE;
 }
 
+grub_efi_uintn_t
+grub_efi_find_mmap_size (void)
+{
+  static grub_efi_uintn_t mmap_size = 0;
+
+  if (mmap_size != 0)
+    return mmap_size;
+
+  mmap_size = 1 * GRUB_EFI_PAGE_SIZE;
+  while (1)
+    {
+      int ret;
+      grub_efi_memory_descriptor_t *mmap;
+      grub_efi_uintn_t desc_size;
+      grub_efi_uintn_t cur_mmap_size = mmap_size;
+
+      mmap = grub_malloc (cur_mmap_size);
+      if (! mmap)
+	return 0;
+
+      ret = grub_efi_get_memory_map (&cur_mmap_size, mmap, 0, &desc_size, 0);
+      grub_free (mmap);
+
+      if (ret < 0)
+	{
+	  grub_error (GRUB_ERR_IO, "cannot get memory map");
+	  return 0;
+	}
+      else if (ret > 0)
+	break;
+
+      if (mmap_size < cur_mmap_size)
+	mmap_size = cur_mmap_size;
+      mmap_size += GRUB_EFI_PAGE_SIZE;
+    }
+
+  /* Increase the size a bit for safety, because GRUB allocates more on
+     later, and EFI itself may allocate more.  */
+  mmap_size += 3 * GRUB_EFI_PAGE_SIZE;
+
+  mmap_size = ALIGN_UP (mmap_size, GRUB_EFI_PAGE_SIZE);
+  return mmap_size;
+}
+
 /* Get the memory map as defined in the EFI spec. Return 1 if successful,
    return 0 if partial, or return -1 if an error occurs.  */
 int
diff --git a/include/grub/efi/efi.h b/include/grub/efi/efi.h
index e9c601f34..3984de083 100644
--- a/include/grub/efi/efi.h
+++ b/include/grub/efi/efi.h
@@ -42,6 +42,7 @@ EXPORT_FUNC(grub_efi_allocate_pages) (grub_efi_physical_address_t address,
 				      grub_efi_uintn_t pages);
 void EXPORT_FUNC(grub_efi_free_pages) (grub_efi_physical_address_t address,
 				       grub_efi_uintn_t pages);
+grub_efi_uintn_t EXPORT_FUNC(grub_efi_find_mmap_size) (void);
 int
 EXPORT_FUNC(grub_efi_get_memory_map) (grub_efi_uintn_t *memory_map_size,
 				      grub_efi_memory_descriptor_t *memory_map,
-- 
2.11.0


