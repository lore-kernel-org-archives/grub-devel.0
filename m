Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fSPd1-0004sM-VF
	for mharc-grub-devel@gnu.org; Mon, 11 Jun 2018 12:25:11 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39012)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1fSPcy-0004mb-C8
	for grub-devel@gnu.org; Mon, 11 Jun 2018 12:25:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1fSPcx-0007py-B3
	for grub-devel@gnu.org; Mon, 11 Jun 2018 12:25:08 -0400
Received: from mail-wm0-x241.google.com ([2a00:1450:400c:c09::241]:35530)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1fSPcx-0007oT-4k
	for grub-devel@gnu.org; Mon, 11 Jun 2018 12:25:07 -0400
Received: by mail-wm0-x241.google.com with SMTP id j15-v6so17770718wme.0
	for <grub-devel@gnu.org>; Mon, 11 Jun 2018 09:25:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=from:to:cc:subject:date:message-id:in-reply-to:references;
	bh=/YwM2Z09XUQVu/6R87lc86GC7IeE3aIH8FxE1PaAFzo=;
	b=ajOPLPxoQU54JEtcko0frmzsbtRJo67glMWnzgzlvSWG2bpvIzSJAXl63l1BMlJxf/
	oGmJy2F+bBucyz6zfM1kmBDiurZlLxY8Kg8tLmx9sh3b5Sjn+GYD0VmzdU8GdX7T3EWL
	t7vQKYhPNGJjHdwEC3idOm2wl+1UeQMz0VZI4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
	:references;
	bh=/YwM2Z09XUQVu/6R87lc86GC7IeE3aIH8FxE1PaAFzo=;
	b=gyKalppELF+dtpQqVye7XNskHO2QqVKuIH7wJEapSsDHW1lMvPwXvhl+h5GD68Az2N
	2UwRkiYMUmu3O1iwXiNFvkqT9XQydRXwQFELlxfVLXNpm0Ha3j2vL0BJQ+Zi2VfGi0ft
	8hmJdPldpz3OxSGRgOExC+CjR+5ENXAL8UWZAzGeNVxFo86g3hNWrpuYRswCNkTF8XGl
	/vpA4t1rMQM37NuaxwGZ3q9ihyt6+tzwLHJ+MLMzM41g8MA9a3l2n8vSvbARtNq2vFQq
	TXT+8H2GC3/XpWjQ6l6Ygv36IfIgH9560c9ATVcmvaCtN6/2qqy4VpNI/IJx/AfKB0nZ
	Ktcg==
X-Gm-Message-State: APt69E3Tso66yMo1EFt+7SGQ5As4FPYi3rG83mZ16B/TGRoC61PM1tit
	NN8mNiESYa0Fu2k8ocGr40EaHwnYB3g=
X-Google-Smtp-Source: ADUXVKKXtI3ZxERi3/X6znhGAZxRjxF3PtvUFigEcgRyUBF8O9XAt7/KWZ14xFvlft1Go4uQ2RwQAA==
X-Received: by 2002:a1c:454f:: with SMTP id
	s76-v6mr8357650wma.16.1528734305895; 
	Mon, 11 Jun 2018 09:25:05 -0700 (PDT)
Received: from vanye.hemma.eciton.net
	(cpc92302-cmbg19-2-0-cust304.5-4.cable.virginm.net. [82.1.209.49])
	by smtp.gmail.com with ESMTPSA id
	s191-v6sm16460925wmd.27.2018.06.11.09.25.04
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Mon, 11 Jun 2018 09:25:04 -0700 (PDT)
From: Leif Lindholm <leif.lindholm@linaro.org>
To: grub-devel@gnu.org
Cc: Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH 2/2] efi/fdt: set address/size cells to 2 for empty tree
Date: Mon, 11 Jun 2018 17:24:59 +0100
Message-Id: <20180611162459.9178-3-leif.lindholm@linaro.org>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20180611162459.9178-1-leif.lindholm@linaro.org>
References: <20180611162459.9178-1-leif.lindholm@linaro.org>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::241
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
X-List-Received-Date: Mon, 11 Jun 2018 16:25:09 -0000

When booting an arm* system on UEFI with an empty device tree (currently
only when hardware description comes from ACPI), we don't currently set
default to 1 cell (32 bits).

Set both of these properties, to 2 cells (64 bits), to resolve issues
with kexec on some platforms.

This change corresponds with linux kernel commit ae8a442dfdc4
("efi/libstub/arm*: Set default address and size cells values for an empty dtb")
and ensures booting through grub does not behave differently from booting
the stub loader directly.

See also https://patchwork.kernel.org/patch/9561201/

Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
---
 grub-core/loader/efi/fdt.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/grub-core/loader/efi/fdt.c b/grub-core/loader/efi/fdt.c
index c0c6800f7..477ef7485 100644
--- a/grub-core/loader/efi/fdt.c
+++ b/grub-core/loader/efi/fdt.c
@@ -29,6 +29,12 @@
 static void *loaded_fdt;
 static void *fdt;
 
+#define FDT_ADDR_CELLS_STRING "#address-cells"
+#define FDT_SIZE_CELLS_STRING "#size-cells"
+#define FDT_ADDR_SIZE_EXTRA ((2 * grub_fdt_prop_entry_size (sizeof(grub_uint32_t))) + \
+                             sizeof (FDT_ADDR_CELLS_STRING) + \
+                             sizeof (FDT_SIZE_CELLS_STRING))
+
 void *
 grub_fdt_load (grub_size_t additional_size)
 {
@@ -46,8 +52,14 @@ grub_fdt_load (grub_size_t additional_size)
   else
     raw_fdt = grub_efi_get_firmware_fdt();
 
-  size =
-    raw_fdt ? grub_fdt_get_totalsize (raw_fdt) : GRUB_FDT_EMPTY_TREE_SZ;
+  if (raw_fdt)
+    {
+      size = grub_fdt_get_totalsize (raw_fdt);
+    }
+  else
+    {
+      size =  GRUB_FDT_EMPTY_TREE_SZ + FDT_ADDR_SIZE_EXTRA;
+    }
   size += additional_size;
 
   grub_dprintf ("linux", "allocating %d bytes for fdt\n", size);
@@ -63,6 +75,8 @@ grub_fdt_load (grub_size_t additional_size)
   else
     {
       grub_fdt_create_empty_tree (fdt, size);
+      grub_fdt_set_prop32 (fdt, 0, FDT_ADDR_CELLS_STRING, 2);
+      grub_fdt_set_prop32 (fdt, 0, FDT_SIZE_CELLS_STRING, 2);
     }
   return fdt;
 }
-- 
2.11.0


