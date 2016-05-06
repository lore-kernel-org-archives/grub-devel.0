Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ayox0-0004on-EM
	for mharc-grub-devel@gnu.org; Fri, 06 May 2016 19:14:26 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40153)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <elliott@hpe.com>) id 1ayowr-0004aV-Qn
	for grub-devel@gnu.org; Fri, 06 May 2016 19:14:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <elliott@hpe.com>) id 1ayowh-0001Pf-5w
	for grub-devel@gnu.org; Fri, 06 May 2016 19:14:12 -0400
Received: from g4t3426.houston.hp.com ([15.201.208.54]:42564)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <elliott@hpe.com>) id 1ayowh-0001LP-0e
	for grub-devel@gnu.org; Fri, 06 May 2016 19:14:07 -0400
Received: from G9W8455.americas.hpqcorp.net (g9w8455.houston.hp.com
	[16.216.161.94])
	(using TLSv1.2 with cipher AES256-SHA (256/256 bits))
	(No client certificate requested)
	by g4t3426.houston.hp.com (Postfix) with ESMTPS id 05F4A4B
	for <grub-devel@gnu.org>; Fri,  6 May 2016 23:13:47 +0000 (UTC)
Received: from G9W8455.americas.hpqcorp.net (2002:10d9:a0de::10d9:a0de) by
	G9W8455.americas.hpqcorp.net (2002:10d9:a0de::10d9:a0de) with Microsoft
	SMTP Server (TLS) id 15.0.1076.9; Fri, 6 May 2016 23:13:47 +0000
Received: from G4W6303.americas.hpqcorp.net (16.210.26.228) by
	G9W8455.americas.hpqcorp.net (16.216.161.94) with Microsoft SMTP Server
	(TLS)
	id 15.0.1076.9 via Frontend Transport; Fri, 6 May 2016 23:13:47 +0000
Received: from G4W3202.americas.hpqcorp.net ([169.254.2.250]) by
	G4W6303.americas.hpqcorp.net ([16.210.26.228]) with mapi id
	14.03.0169.001; Fri, 6 May 2016 23:13:47 +0000
From: "Elliott, Robert (Persistent Memory)" <elliott@hpe.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH] debug mmap: print actual ending addresses
Thread-Topic: [PATCH] debug mmap: print actual ending addresses
Thread-Index: AQHRp+yqhNjbHE/v3Uuf/iMH4WeVqJ+sibFg
Date: Fri, 6 May 2016 23:13:47 +0000
Message-ID: <94D0CD8314A33A4D9D801C0FE68B40296395ABD3@G4W3202.americas.hpqcorp.net>
References: <1462576367-2918-1-git-send-email-elliott@hpe.com>
In-Reply-To: <1462576367-2918-1-git-send-email-elliott@hpe.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [16.216.65.180]
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 15.201.208.54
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
X-List-Received-Date: Fri, 06 May 2016 23:14:24 -0000

For debug=3Dmmap, print the actual ending address of each region rather
than the address after the ending address.

This matches the lsmmap and lsefimmap command outputs.

Old:
  mmap/efi/mmap.c:66: EFI memory region 0x1680000000-0x1c80000000: 0

lsefimmap output:
  reserved  0000001680000000-0000001c7fffffff 00600000     24GiB UC WC WT W=
B NV

New:
  mmap/efi/mmap.c:66: EFI memory region 0x1680000000-0x1c7fffffff: 0
---
 grub-core/mmap/efi/mmap.c     | 2 +-
 grub-core/mmap/i386/pc/mmap.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/grub-core/mmap/efi/mmap.c b/grub-core/mmap/efi/mmap.c
index bd495a1..e358708 100644
--- a/grub-core/mmap/efi/mmap.c
+++ b/grub-core/mmap/efi/mmap.c
@@ -63,7 +63,7 @@ grub_efi_mmap_iterate (grub_memory_hook_t hook, void *hoo=
k_data,
       grub_dprintf ("mmap", "EFI memory region 0x%llx-0x%llx: %d\n",
 		    (unsigned long long) desc->physical_start,
 		    (unsigned long long) desc->physical_start
-		    + desc->num_pages * 4096, desc->type);
+		    + desc->num_pages * 4096 - 1, desc->type);
       switch (desc->type)
 	{
 	case GRUB_EFI_BOOT_SERVICES_CODE:
diff --git a/grub-core/mmap/i386/pc/mmap.c b/grub-core/mmap/i386/pc/mmap.c
index 6099945..9de3801 100644
--- a/grub-core/mmap/i386/pc/mmap.c
+++ b/grub-core/mmap/i386/pc/mmap.c
@@ -55,7 +55,7 @@ static int fill_hook (grub_uint64_t addr, grub_uint64_t s=
ize,
 		      grub_memory_type_t type, void *data)
 {
   struct grub_e820_mmap_entry **hookmmapcur =3D data;
-  grub_dprintf ("mmap", "mmap chunk %llx-%llx:%x\n", addr, addr + size, ty=
pe);
+  grub_dprintf ("mmap", "mmap chunk %llx-%llx:%x\n", addr, addr + size - 1=
, type);
   (*hookmmapcur)->addr =3D addr;
   (*hookmmapcur)->len =3D size;
   (*hookmmapcur)->type =3D type;
--=20
2.4.3


