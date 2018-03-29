Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f1U0l-0000zD-Te
	for mharc-grub-devel@gnu.org; Thu, 29 Mar 2018 05:38:23 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39859)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <alexander.boettcher@genode-labs.com>)
	id 1f1U0h-0000xi-My
	for grub-devel@gnu.org; Thu, 29 Mar 2018 05:38:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <alexander.boettcher@genode-labs.com>)
	id 1f1U0d-00009v-Ho
	for grub-devel@gnu.org; Thu, 29 Mar 2018 05:38:19 -0400
Received: from genode.genode-labs.com ([94.130.141.228]:48148)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <alexander.boettcher@genode-labs.com>)
	id 1f1U0d-00008S-2K
	for grub-devel@gnu.org; Thu, 29 Mar 2018 05:38:15 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=genode-labs.com; s=2018-03;
	h=Content-Type:MIME-Version:Date:Message-ID:
	Subject:From:To:Sender:Reply-To:Cc:Content-Transfer-Encoding:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=nYzouS7pCv9ZpJQVZDxCY+y6OnLnrkFxX2HVOm35pEU=;
	b=krcpXK/oszTVg2+vMtpS3b3BAT
	TdCnzB3SBBBXx0apgX9+NY1/m7Ncq3qHxWANH86PR7DR5oCDE3T3ZG9kP7NHIORwjda8MbY+gmiiV
	zocHd3HO6/I5rGTzbYsNEH1c8C6yoodkwJKCx7O3eYUBugRJmu9bvzVbQMIENB9cztvYdh9N9ygeO
	JE/TrN2+D72CeBqAwGcrOhzkhvpwcE8snWJnWIIu+x/KL13MCYtMH1PC7uQJPCRiTNStKSaktwjlm
	t7dBRgggH9lvjFQH1gyGzT95jDhAAMIz4MvMBc2ufYu7heB+/FHa7DSJTLNEar51wmj9DQtUsX6rS
	JRASCwZg==;
Received: by genode.genode-labs.com (Exim 4.89) with esmtpsa
	(TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
	(envelope-from <alexander.boettcher@genode-labs.com>)
	id 1f1Tjg-0002xQ-M6 for grub-devel@gnu.org;
	Thu, 29 Mar 2018 11:20:45 +0200
To: grub-devel@gnu.org
From: Alexander Boettcher <alexander.boettcher@genode-labs.com>
Subject: Multiboot ELF segment handling patch
Message-ID: <bff37177-f1b5-d1b2-aef4-622634d9d7fc@genode-labs.com>
Date: Thu, 29 Mar 2018 11:20:37 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.6.0
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="------------EB9AB1264CD2B873A2DCCB07"
Content-Language: en-US
X-Spam_score: 0.0
X-Spam_score_int: 0
X-Spam_bar: /
X-Spam_report: NO_RELAYS=-0.001,URIBL_BLOCKED=0.001
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 94.130.141.228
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
X-List-Received-Date: Thu, 29 Mar 2018 09:38:23 -0000

This is a multi-part message in MIME format.
--------------EB9AB1264CD2B873A2DCCB07
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Hello,

our project uses various (micro)kernels booted via GRUB2 using the
Multiboot & Multiboot2 protocol. Some of the kernels have several ELF
segments which are not necessarily placed close together.

When booting such kernels with GRUB2 in BIOS legacy mode we observed
that the screen shows colored blinking scrambled output, until the
graphic drivers takes over. (Looks very fancy, but our customers don't
like it ;-) ). We could track down the issue and have a fix for GRUB2,
which is attached.

Can you please have a look and check regarding what should/could be
changed to get it upstream? We did not test the dynamic relocation part,
since we have no such (kernel) setup. Thanks in advance.

Regards,

Alex.

-- 
Alexander Boettcher
Genode Labs

http://www.genode-labs.com - http://www.genode.org -
https://github.com/genodelabs/genode

Genode Labs GmbH - Amtsgericht Dresden - HRB 28424 - Sitz Dresden
Geschäftsführer: Dr.-Ing. Norman Feske, Christian Helmuth

--------------EB9AB1264CD2B873A2DCCB07
Content-Type: text/x-patch;
 name="0001-multiboot-use-per-segment-a-separate-relocator-chunk.patch"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: attachment;
 filename*0="0001-multiboot-use-per-segment-a-separate-relocator-chunk.pa";
 filename*1="tch"

=46rom 605ca41045f97f92fb698ea49d7267e1cb29f40c Mon Sep 17 00:00:00 2001
From: Alexander Boettcher <alexander.boettcher@genode-labs.com>
Date: Tue, 20 Mar 2018 09:21:06 +0100
Subject: [PATCH] multiboot: use per segment a separate relocator chunk

If the segments are not dense packed, the original code set up a huge
relocator chunk comprising all segments.

During the final relocation in grub_relocator_prepare_relocs, the chunk
is moved to its desired place and overrides memory which are actually not=

covered/touched by the specified segments.

The overridden memory may contain reserved memory
(vga text mode, acpi tables e.g.), which leads to strange boot behaviour.=

---
 grub-core/loader/multiboot_elfxx.c | 59 +++++++++++++++++++-------------=
------
 1 file changed, 29 insertions(+), 30 deletions(-)

diff --git a/grub-core/loader/multiboot_elfxx.c b/grub-core/loader/multib=
oot_elfxx.c
index 67daf59..0d10c64 100644
--- a/grub-core/loader/multiboot_elfxx.c
+++ b/grub-core/loader/multiboot_elfxx.c
@@ -57,7 +57,7 @@ CONCAT(grub_multiboot_load_elf, XX) (mbi_load_data_t *m=
ld)
   char *phdr_base;
   grub_err_t err;
   grub_relocator_chunk_t ch;
-  grub_uint32_t load_offset, load_size;
+  grub_uint32_t load_size;
   int i;
   void *source;
=20
@@ -99,29 +99,6 @@ CONCAT(grub_multiboot_load_elf, XX) (mbi_load_data_t *=
mld)
=20
   load_size =3D highest_load - mld->link_base_addr;
=20
-  if (mld->relocatable)
-    {
-      if (load_size > mld->max_addr || mld->min_addr > mld->max_addr - l=
oad_size)
-	return grub_error (GRUB_ERR_BAD_OS, "invalid min/max address and/or loa=
d size");
-
-      err =3D grub_relocator_alloc_chunk_align (GRUB_MULTIBOOT (relocato=
r), &ch,
-					      mld->min_addr, mld->max_addr - load_size,
-					      load_size, mld->align ? mld->align : 1,
-					      mld->preference, mld->avoid_efi_boot_services);
-    }
-  else
-    err =3D grub_relocator_alloc_chunk_addr (GRUB_MULTIBOOT (relocator),=
 &ch,
-					   mld->link_base_addr, load_size);
-
-  if (err)
-    {
-      grub_dprintf ("multiboot_loader", "Cannot allocate memory for OS i=
mage\n");
-      return err;
-    }
-
-  mld->load_base_addr =3D get_physical_target_address (ch);
-  source =3D get_virtual_current_address (ch);
-
   grub_dprintf ("multiboot_loader", "link_base_addr=3D0x%x, load_base_ad=
dr=3D0x%x, "
 		"load_size=3D0x%x, relocatable=3D%d\n", mld->link_base_addr,
 		mld->load_base_addr, load_size, mld->relocatable);
@@ -133,21 +110,44 @@ CONCAT(grub_multiboot_load_elf, XX) (mbi_load_data_=
t *mld)
   /* Load every loadable segment in memory.  */
   for (i =3D 0; i < ehdr->e_phnum; i++)
     {
-      if (phdr(i)->p_type =3D=3D PT_LOAD)
+      if (phdr(i)->p_type !=3D PT_LOAD)
+        continue;
+
+      if (mld->relocatable)
         {
+          if (load_size > mld->max_addr || mld->min_addr > mld->max_addr=
 - load_size)
+            return grub_error (GRUB_ERR_BAD_OS, "invalid min/max address=
 and/or load size");
+
+          err =3D grub_relocator_alloc_chunk_align (GRUB_MULTIBOOT (relo=
cator), &ch,
+                                                  mld->min_addr, mld->ma=
x_addr - load_size,
+                                                  phdr(i)->p_memsz, mld-=
>align ? mld->align : 1,
+                                                  mld->preference, mld->=
avoid_efi_boot_services);
+        } else {
+          err =3D grub_relocator_alloc_chunk_addr (GRUB_MULTIBOOT (reloc=
ator), &ch,
+                                                 phdr(i)->p_paddr, phdr(=
i)->p_memsz);
+        }
+
+      if (err)
+        {
+          grub_dprintf ("multiboot_loader", "Cannot allocate memory for =
OS image\n");
+          return err;
+        }
+
+      if (mld->load_base_addr > get_physical_target_address (ch))
+        mld->load_base_addr =3D get_physical_target_address (ch);
+
+      source =3D get_virtual_current_address (ch);
=20
 	  grub_dprintf ("multiboot_loader", "segment %d: paddr=3D0x%lx, memsz=3D=
0x%lx, vaddr=3D0x%lx\n",
 			i, (long) phdr(i)->p_paddr, (long) phdr(i)->p_memsz, (long) phdr(i)->=
p_vaddr);
=20
-	  load_offset =3D phdr(i)->p_paddr - mld->link_base_addr;
-
 	  if (phdr(i)->p_filesz !=3D 0)
 	    {
 	      if (grub_file_seek (mld->file, (grub_off_t) phdr(i)->p_offset)
 		  =3D=3D (grub_off_t) -1)
 		return grub_errno;
=20
-	      if (grub_file_read (mld->file, (grub_uint8_t *) source + load_off=
set, phdr(i)->p_filesz)
+	      if (grub_file_read (mld->file, (grub_uint8_t *) source, phdr(i)->=
p_filesz)
 		  !=3D (grub_ssize_t) phdr(i)->p_filesz)
 		{
 		  if (!grub_errno)
@@ -158,9 +158,8 @@ CONCAT(grub_multiboot_load_elf, XX) (mbi_load_data_t =
*mld)
 	    }
=20
           if (phdr(i)->p_filesz < phdr(i)->p_memsz)
-            grub_memset ((grub_uint8_t *) source + load_offset + phdr(i)=
->p_filesz, 0,
+            grub_memset ((grub_uint8_t *) source + phdr(i)->p_filesz, 0,=

 			 phdr(i)->p_memsz - phdr(i)->p_filesz);
-        }
     }
=20
   for (i =3D 0; i < ehdr->e_phnum; i++)
--=20
2.7.4


--------------EB9AB1264CD2B873A2DCCB07--

