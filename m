Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fYE4U-0004bU-D0
	for mharc-grub-devel@gnu.org; Wed, 27 Jun 2018 13:17:34 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57570)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1fYE4P-0004aT-8d
	for grub-devel@gnu.org; Wed, 27 Jun 2018 13:17:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1fYE4M-0006KC-J3
	for grub-devel@gnu.org; Wed, 27 Jun 2018 13:17:29 -0400
Received: from mail-wr0-x244.google.com ([2a00:1450:400c:c0c::244]:34528)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1fYE4M-0006JB-Bl
	for grub-devel@gnu.org; Wed, 27 Jun 2018 13:17:26 -0400
Received: by mail-wr0-x244.google.com with SMTP id a12-v6so2823327wro.1
	for <grub-devel@gnu.org>; Wed, 27 Jun 2018 10:17:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=from:to:cc:subject:date:message-id:in-reply-to:references;
	bh=0cYpTbGsvEvA8ODG7yCjNOLULulzByq9vMajAfVdP8o=;
	b=ktmqbJ8i4lTaiRhkFA/N+5Rr6IPrLSLjvsqaRXCKCPoQHGf5U2e/kVLMvx+wKAU1rQ
	yauueL3RpY2bH0fHMNS+GKfDLGk390Ry0i5vNy0IbDIyW+oVjMQu8M8T3VhStPSYzpFS
	sOQPEvvjliABr6L4neRQTX0AsF3lBDuGtpi1U=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
	:references;
	bh=0cYpTbGsvEvA8ODG7yCjNOLULulzByq9vMajAfVdP8o=;
	b=AmsTl3cCUV7/fBwO3fvCQFJAVDW5VejAxojHWG+bxoBDAqxbIZvDwXgzQfsvvrazh0
	FTEwzaD+4RxPd3Pw7lCC8Rq4+/KfTm0KpCoCiIRaUkyuX2ondWu88oeoP11Nn2Q0ey1E
	kvv40+eXMY2JaChZjFdOQ/iNEYl88La00VJ+3lsWcDsPzK+WXOUaDnPMiRkDg+35fezX
	MvzUcBzYLM0nYdnYVN0SnTnPhh5hNkxQZB8IPEmagDqtwVuBPoeS9ogmHPZdkWAE+sNW
	MGujtfbrv0528rQ1d6jv8bQwvkj7ToSNNvTp/s7cfQE8ATOVnP9lSN/ioaIYwOP7TAib
	qluw==
X-Gm-Message-State: APt69E0inRPSGEjT21fnLjGLcpSz21nUI+zU6ldc9q2Rewpg+z/+OFLP
	akiYlLJXEjLXw+puGj2mYsrtLbXMOpY=
X-Google-Smtp-Source: AAOMgpcmfUPWsdiJxyl6asJTnXpRr+KZ/jLqtxb0OL9aAJw44T5qGp959kZat3tlM0Ihd+EH9Q/jEQ==
X-Received: by 2002:adf:8e49:: with SMTP id
	n67-v6mr5785907wrb.131.1530119843860; 
	Wed, 27 Jun 2018 10:17:23 -0700 (PDT)
Received: from vanye.hemma.eciton.net
	(cpc92302-cmbg19-2-0-cust304.5-4.cable.virginm.net. [82.1.209.49])
	by smtp.gmail.com with ESMTPSA id
	a2-v6sm3406572wmb.6.2018.06.27.10.17.22
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Wed, 27 Jun 2018 10:17:22 -0700 (PDT)
From: Leif Lindholm <leif.lindholm@linaro.org>
To: grub-devel@gnu.org
Cc: Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v3 1/6] efi: add central copy of grub_efi_find_mmap_size
Date: Wed, 27 Jun 2018 18:17:15 +0100
Message-Id: <20180627171720.27028-2-leif.lindholm@linaro.org>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20180627171720.27028-1-leif.lindholm@linaro.org>
References: <20180627171720.27028-1-leif.lindholm@linaro.org>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c0c::244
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
X-List-Received-Date: Wed, 27 Jun 2018 17:17:30 -0000

There are several implementations of this function in the tree.
Add a central version in grub-core/efi/mm.c.

Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
---
 grub-core/kern/efi/mm.c | 20 ++++++++++++++++++++
 include/grub/efi/efi.h  |  1 +
 2 files changed, 21 insertions(+)

diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
index c48e9b5c7..fd39d23b4 100644
--- a/grub-core/kern/efi/mm.c
+++ b/grub-core/kern/efi/mm.c
@@ -286,6 +286,26 @@ grub_efi_finish_boot_services (grub_efi_uintn_t *outbuf_size, void *outbuf,
   return GRUB_ERR_NONE;
 }
 
+/* To obtain the UEFI memory map, we must pass a buffer of sufficient size
+   to hold the entire map. This function returns a sane start value for
+   buffer size.  */
+grub_efi_uintn_t
+grub_efi_find_mmap_size (void)
+{
+  grub_efi_uintn_t mmap_size = 0;
+  grub_efi_uintn_t desc_size;
+
+  if (grub_efi_get_memory_map (&mmap_size, NULL, NULL, &desc_size, 0) < 0)
+    {
+      grub_error (GRUB_ERR_IO, "cannot get EFI memory map size");
+      return 0;
+    }
+
+  /* Add an extra page, since UEFI can alter the memory map itself on
+     callbacks or explicit calls, including console output. */
+  return ALIGN_UP (mmap_size + GRUB_EFI_PAGE_SIZE, GRUB_EFI_PAGE_SIZE);
+}
+
 /* Get the memory map as defined in the EFI spec. Return 1 if successful,
    return 0 if partial, or return -1 if an error occurs.  */
 int
diff --git a/include/grub/efi/efi.h b/include/grub/efi/efi.h
index c996913e5..1021273c1 100644
--- a/include/grub/efi/efi.h
+++ b/include/grub/efi/efi.h
@@ -49,6 +49,7 @@ void *
 EXPORT_FUNC(grub_efi_allocate_any_pages) (grub_efi_uintn_t pages);
 void EXPORT_FUNC(grub_efi_free_pages) (grub_efi_physical_address_t address,
 				       grub_efi_uintn_t pages);
+grub_efi_uintn_t EXPORT_FUNC(grub_efi_find_mmap_size) (void);
 int
 EXPORT_FUNC(grub_efi_get_memory_map) (grub_efi_uintn_t *memory_map_size,
 				      grub_efi_memory_descriptor_t *memory_map,
-- 
2.11.0


