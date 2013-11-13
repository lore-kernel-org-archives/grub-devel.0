Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VgQAA-0000Cg-5u
	for mharc-grub-devel@gnu.org; Tue, 12 Nov 2013 21:26:38 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39536)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <josh@joshtriplett.org>) id 1VgQA1-0008VG-Gl
	for grub-devel@gnu.org; Tue, 12 Nov 2013 21:26:36 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <josh@joshtriplett.org>) id 1VgQ9u-0005C3-JB
	for grub-devel@gnu.org; Tue, 12 Nov 2013 21:26:29 -0500
Received: from relay3-d.mail.gandi.net ([217.70.183.195]:51110)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <josh@joshtriplett.org>) id 1VgQ9u-0005By-DC
	for grub-devel@gnu.org; Tue, 12 Nov 2013 21:26:22 -0500
Received: from mfilter23-d.gandi.net (mfilter23-d.gandi.net [217.70.178.151])
	by relay3-d.mail.gandi.net (Postfix) with ESMTP id 8315DA80B5
	for <grub-devel@gnu.org>; Wed, 13 Nov 2013 03:26:21 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at mfilter23-d.gandi.net
Received: from relay3-d.mail.gandi.net ([217.70.183.195])
	by mfilter23-d.gandi.net (mfilter23-d.gandi.net [10.0.15.180])
	(amavisd-new, port 10024)
	with ESMTP id qiz0DzV2lV9D for <grub-devel@gnu.org>;
	Wed, 13 Nov 2013 03:26:19 +0100 (CET)
X-Originating-IP: 50.43.14.201
Received: from leaf (static-50-43-14-201.bvtn.or.frontiernet.net
	[50.43.14.201]) (Authenticated sender: josh@joshtriplett.org)
	by relay3-d.mail.gandi.net (Postfix) with ESMTPSA id 3B4E4A808E
	for <grub-devel@gnu.org>; Wed, 13 Nov 2013 03:26:19 +0100 (CET)
Date: Tue, 12 Nov 2013 18:26:17 -0800
From: Josh Triplett <josh@joshtriplett.org>
To: grub-devel@gnu.org
Subject: [PATCH 1/4] efi: Fix firmware memory allocation to round to 4k
	pages, not 1k
Message-ID: <51f0dbdee359e22f3164b70e61ab5f274cc50746.1384309081.git.josh@joshtriplett.org>
References: <cover.1384309081.git.josh@joshtriplett.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1384309081.git.josh@joshtriplett.org>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 217.70.183.195
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 13 Nov 2013 02:26:36 -0000

EFI memory allocation operates in 4k pages, but the firmware memory
allocator used 0x3ff in several places rather than 0xfff.
---

ChangeLog entry:

2013-11-13  Josh Triplett  <josh@joshtriplett.org>

	* grub-core/mmap/efi/mmap.c (grub_mmap_register): Round up/down to
	  4k page boundaries as expected by firmware rather than 1k
	  boundaries.
	  (grub_mmap_malign_and_register): Likewise.

 grub-core/mmap/efi/mmap.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/grub-core/mmap/efi/mmap.c b/grub-core/mmap/efi/mmap.c
index 4f17c8b..a77efe8 100644
--- a/grub-core/mmap/efi/mmap.c
+++ b/grub-core/mmap/efi/mmap.c
@@ -184,8 +184,8 @@ grub_mmap_register (grub_uint64_t start, grub_uint64_t size, int type)
     return 0;
 
   b = grub_efi_system_table->boot_services;
-  address = start & (~0x3ffULL);
-  pages = (end - address  + 0x3ff) >> 12;
+  address = start & (~0xfffULL);
+  pages = (end - address + 0xfff) >> 12;
   status = efi_call_2 (b->free_pages, address, pages);
   if (status != GRUB_EFI_SUCCESS && status != GRUB_EFI_NOT_FOUND)
     {
@@ -263,7 +263,7 @@ grub_mmap_malign_and_register (grub_uint64_t align __attribute__ ((unused)),
   atype = GRUB_EFI_ALLOCATE_ANY_PAGES;
 #endif
 
-  pages = (size + 0x3ff) >> 12;
+  pages = (size + 0xfff) >> 12;
   status = efi_call_4 (b->allocate_pages, atype,
 		       make_efi_memtype (type), pages, &address);
   if (status != GRUB_EFI_SUCCESS)
-- 
1.8.4.3


