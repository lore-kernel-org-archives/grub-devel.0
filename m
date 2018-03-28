Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f1EF8-0004ez-P8
	for mharc-grub-devel@gnu.org; Wed, 28 Mar 2018 12:48:10 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46257)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mike.travis@hpe.com>) id 1f1EF5-0004es-IT
	for grub-devel@gnu.org; Wed, 28 Mar 2018 12:48:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mike.travis@hpe.com>) id 1f1EEz-00060b-Qe
	for grub-devel@gnu.org; Wed, 28 Mar 2018 12:48:07 -0400
Received: from relay3.sgi.com ([192.48.152.1]:36059 helo=relay.sgi.com)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <mike.travis@hpe.com>) id 1f1EEz-0005z4-IG
	for grub-devel@gnu.org; Wed, 28 Mar 2018 12:48:01 -0400
Received: from stormcage.americas.sgi.com (stormcage.americas.sgi.com
	[128.162.236.70])
	by relay3.corp.sgi.com (Postfix) with ESMTP id 7D4B7AC001;
	Wed, 28 Mar 2018 09:47:53 -0700 (PDT)
Received: by stormcage.americas.sgi.com (Postfix, from userid 5508)
	id 13E31200FB792; Wed, 28 Mar 2018 11:47:53 -0500 (CDT)
Message-Id: <20180328164217.181868854@stormcage.americas.sgi.com>
References: <20180328164217.055369533@stormcage.americas.sgi.com>
User-Agent: quilt/0.46-1
Date: Wed, 28 Mar 2018 11:42:18 -0500
From: <mike.travis@hpe.com>
To: grub-devel <grub-devel@gnu.org>, Daniel Kiper <dkiper@net-space.pl>,
	Michael Chang <mchang@suse.com>, Tony Ernst <tony.ernst@hpe.com>
Subject: [PATCH 1/1] Fix PCIe LER when GRUB2 accesses non-enabled MMIO data
	from VGA
Content-Disposition: inline; filename=skip-non-vga-devices
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x [fuzzy]
X-Received-From: 192.48.152.1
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
X-List-Received-Date: Wed, 28 Mar 2018 16:48:10 -0000

A GPU inserted into a PCIe I/O slot disappears during system startup.
The problem centers around GRUB and a specific VGA init function in
efi_uga.c.  This causes an LER (link error recorvery) because the MMIO
memory has not been enabled before attempting access.

The fix is to add the same coding used in other VGA drivers, specifically
to add a check to insure that it is indeed a VGA controller.  And then
enable the MMIO address space with the specific bits.

Signed-off-by: Mike Travis <mike.travis@hpe.com>
Reviewed-by: Michael Chang <mchang@suse.com>
Reviewed-by: Daniel Kiper <dkiper@net-space.pl>
---
v1:change class to subclass, remove parens around "enable mem" code
---
 grub-2.02/grub-core/video/efi_uga.c |   15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

Index: grub-2.02/grub-core/video/efi_uga.c
===================================================================
--- grub-2.02.orig/grub-core/video/efi_uga.c
+++ grub-2.02/grub-core/video/efi_uga.c
@@ -95,9 +95,18 @@ find_card (grub_pci_device_t dev, grub_p
 {
   struct find_framebuf_ctx *ctx = data;
   grub_pci_address_t addr;
+  grub_pci_address_t rcaddr;
+  grub_uint32_t subclass;
 
   addr = grub_pci_make_address (dev, GRUB_PCI_REG_CLASS);
-  if (grub_pci_read (addr) >> 24 == 0x3)
+  subclass = (grub_pci_read (addr) >> 16) & 0xffff;
+  if (subclass != GRUB_PCI_CLASS_SUBCLASS_VGA)
+    return 0;
+
+  /* Enable MEM address spaces */
+  rcaddr = grub_pci_make_address (dev, GRUB_PCI_REG_COMMAND);
+  grub_pci_write_word (rcaddr, grub_pci_read_word (rcaddr) | GRUB_PCI_COMMAND_MEM_ENABLED);
+
     {
       int i;
 

-- 


