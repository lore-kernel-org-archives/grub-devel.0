Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f776P-0000G2-27
	for mharc-grub-devel@gnu.org; Fri, 13 Apr 2018 18:23:29 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49086)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <alexander.boettcher@genode-labs.com>)
	id 1f776M-0000FJ-94
	for grub-devel@gnu.org; Fri, 13 Apr 2018 18:23:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <alexander.boettcher@genode-labs.com>)
	id 1f776I-0000ph-8o
	for grub-devel@gnu.org; Fri, 13 Apr 2018 18:23:26 -0400
Received: from genode.genode-labs.com ([94.130.141.228]:53628)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <alexander.boettcher@genode-labs.com>)
	id 1f776H-0000ok-PW
	for grub-devel@gnu.org; Fri, 13 Apr 2018 18:23:22 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=genode-labs.com; s=2018-03;
	h=Content-Type:In-Reply-To:MIME-Version:Date:
	Message-ID:From:References:To:Subject:Sender:Reply-To:Cc:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=I5zDt41j5b++AvxKmddApRR4WdadvHZ/zHUxWnzyYCA=;
	b=j+EjQAKq/JVziVsZLnlxt+pso
	XL3PaRxL2YZzeofzoPCpYxOmvoL+cqpYmfUUGWYCkQrfqd8GjexiWZF1OdvlYKnOo9nut1I3UmXRT
	8Envl6cgIerj94RG8cPTff6koSfPO2SwffSj5d9ovIgRspMXpyzbtPUCcNlBHZdoaXTsPjtA6tveM
	LQ5lyKPkxo7Jp4lW8OJwvT6Jql32RujXWPclcYQJwzzV4yDNwEP9ADqdhl0qAtgmwlL+VY9NVonnF
	0hFfckG/N3ETlz1ryC24JV5jnHOIa8bzpi8X5Y9BSXHPdfbEmGo3zldDQR/ROWPDJUdysNeD/you0
	LT43B8R8w==;
Received: by genode.genode-labs.com (Exim 4.89) with esmtpsa
	(TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
	(envelope-from <alexander.boettcher@genode-labs.com>)
	id 1f76r9-0000ur-7W for grub-devel@gnu.org;
	Sat, 14 Apr 2018 00:07:44 +0200
Subject: Re: Multiboot ELF segment handling patch
To: grub-devel@gnu.org
References: <bff37177-f1b5-d1b2-aef4-622634d9d7fc@genode-labs.com>
	<20180406122809.GA22814@router-fw-old.local.net-space.pl>
From: Alexander Boettcher <alexander.boettcher@genode-labs.com>
Message-ID: <a2b0cff0-df48-20cc-7349-16e579f798b8@genode-labs.com>
Date: Sat, 14 Apr 2018 00:07:29 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.7.0
MIME-Version: 1.0
In-Reply-To: <20180406122809.GA22814@router-fw-old.local.net-space.pl>
Content-Type: multipart/mixed; boundary="------------5BA470115B9F5759CCC665CF"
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
X-List-Received-Date: Fri, 13 Apr 2018 22:23:27 -0000

This is a multi-part message in MIME format.
--------------5BA470115B9F5759CCC665CF
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Hello,

On 06.04.2018 14:28, Daniel Kiper wrote:
> On Thu, Mar 29, 2018 at 11:20:37AM +0200, Alexander Boettcher wrote:
>
>> Can you please have a look and check regarding what should/could be
>> changed to get it upstream? We did not test the dynamic relocation part,
> 
> Sure thing, please take a look below...
> 
>> since we have no such (kernel) setup. Thanks in advance.
> 
> You can use Xen (git://xenbits.xen.org/xen.git) for tests.
> Just compile hypervisor without any tools and use xen.gz.
> It produces nice output and you can see it is relocated or not.
> Of course you have to use Multiboot2 protocol.

Thanks, I managed to setup it. Based on your comments and on the Xen
test case I had to re-work the patch, so that it now works for
relocation and non-relocation kernels.

Please review again.
> However, this does not mean that I will not take this patch. Though
> it requires some tweaking.
> 
> First of all, lack of SOB.

What is a SOB ?

Cheers,

-- 
Alexander Boettcher
Genode Labs

http://www.genode-labs.com - http://www.genode.org

Genode Labs GmbH - Amtsgericht Dresden - HRB 28424 - Sitz Dresden
Geschäftsführer: Dr.-Ing. Norman Feske, Christian Helmuth

--------------5BA470115B9F5759CCC665CF
Content-Type: text/x-patch;
 name="0001-mbi-use-per-segment-a-separate-relocator-chunk.patch"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: attachment;
 filename*0="0001-mbi-use-per-segment-a-separate-relocator-chunk.patch"

=46rom c37727840be8aeb81ea4bbc95ac09a1b1e3d3658 Mon Sep 17 00:00:00 2001
From: Alexander Boettcher <alexander.boettcher@genode-labs.com>
Date: Fri, 13 Apr 2018 23:37:01 +0200
Subject: [PATCH] mbi: use per segment a separate relocator chunk

if elf is non relocatable.

If the segments are not dense packed, the original code set up a huge
relocator chunk comprising all segments.

During the final relocation in grub_relocator_prepare_relocs, the chunk
is moved to its desired place and overrides memory which are actually not=

covered/touched by the specified segments.

The overriden memory may contain device memory (vga text mode e.g.), whic=
h
leads to strange boot behaviour.
---
 grub-core/loader/multiboot_elfxx.c | 56 ++++++++++++++++++++++++--------=
------
 1 file changed, 35 insertions(+), 21 deletions(-)

diff --git a/grub-core/loader/multiboot_elfxx.c b/grub-core/loader/multib=
oot_elfxx.c
index 67daf59..d936223 100644
--- a/grub-core/loader/multiboot_elfxx.c
+++ b/grub-core/loader/multiboot_elfxx.c
@@ -57,9 +57,9 @@ CONCAT(grub_multiboot_load_elf, XX) (mbi_load_data_t *m=
ld)
   char *phdr_base;
   grub_err_t err;
   grub_relocator_chunk_t ch;
-  grub_uint32_t load_offset, load_size;
+  grub_uint32_t load_offset =3D 0, load_size;
   int i;
-  void *source;
+  void *source =3D NULL;
=20
   if (ehdr->e_ident[EI_MAG0] !=3D ELFMAG0
       || ehdr->e_ident[EI_MAG1] !=3D ELFMAG1
@@ -83,6 +83,7 @@ CONCAT(grub_multiboot_load_elf, XX) (mbi_load_data_t *m=
ld)
 #define phdr(i)			((Elf_Phdr *) (phdr_base + (i) * ehdr->e_phentsize))
=20
   mld->link_base_addr =3D ~0;
+  mld->load_base_addr =3D ~0;
=20
   /* Calculate lowest and highest load address.  */
   for (i =3D 0; i < ehdr->e_phnum; i++)
@@ -108,27 +109,19 @@ CONCAT(grub_multiboot_load_elf, XX) (mbi_load_data_=
t *mld)
 					      mld->min_addr, mld->max_addr - load_size,
 					      load_size, mld->align ? mld->align : 1,
 					      mld->preference, mld->avoid_efi_boot_services);
-    }
-  else
-    err =3D grub_relocator_alloc_chunk_addr (GRUB_MULTIBOOT (relocator),=
 &ch,
-					   mld->link_base_addr, load_size);
=20
-  if (err)
-    {
-      grub_dprintf ("multiboot_loader", "Cannot allocate memory for OS i=
mage\n");
-      return err;
-    }
+      if (err)
+        {
+          grub_dprintf ("multiboot_loader", "Cannot allocate memory for =
OS image\n");
+          return err;
+        }
=20
-  mld->load_base_addr =3D get_physical_target_address (ch);
-  source =3D get_virtual_current_address (ch);
+      mld->load_base_addr =3D get_physical_target_address (ch);
+      source =3D get_virtual_current_address (ch);
=20
-  grub_dprintf ("multiboot_loader", "link_base_addr=3D0x%x, load_base_ad=
dr=3D0x%x, "
-		"load_size=3D0x%x, relocatable=3D%d\n", mld->link_base_addr,
-		mld->load_base_addr, load_size, mld->relocatable);
-
-  if (mld->relocatable)
-    grub_dprintf ("multiboot_loader", "align=3D0x%lx, preference=3D0x%x,=
 avoid_efi_boot_services=3D%d\n",
-		  (long) mld->align, mld->preference, mld->avoid_efi_boot_services);
+      grub_dprintf ("multiboot_loader", "align=3D0x%lx, preference=3D0x%=
x, avoid_efi_boot_services=3D%d\n",
+		     (long) mld->align, mld->preference, mld->avoid_efi_boot_services)=
;
+    }
=20
   /* Load every loadable segment in memory.  */
   for (i =3D 0; i < ehdr->e_phnum; i++)
@@ -139,7 +132,24 @@ CONCAT(grub_multiboot_load_elf, XX) (mbi_load_data_t=
 *mld)
 	  grub_dprintf ("multiboot_loader", "segment %d: paddr=3D0x%lx, memsz=3D=
0x%lx, vaddr=3D0x%lx\n",
 			i, (long) phdr(i)->p_paddr, (long) phdr(i)->p_memsz, (long) phdr(i)->=
p_vaddr);
=20
-	  load_offset =3D phdr(i)->p_paddr - mld->link_base_addr;
+	  if (mld->relocatable)
+	    load_offset =3D phdr(i)->p_paddr - mld->link_base_addr;
+	  else
+	    {
+	      err =3D grub_relocator_alloc_chunk_addr (GRUB_MULTIBOOT (relocato=
r), &ch,
+	                                             phdr(i)->p_paddr, phdr(i)-=
>p_memsz);
+
+	      if (err)
+		{
+		  grub_dprintf ("multiboot_loader", "Cannot allocate memory for OS ima=
ge\n");
+		  return err;
+		}
+
+	      if (mld->load_base_addr > get_physical_target_address (ch))
+	        mld->load_base_addr =3D get_physical_target_address (ch);
+
+	      source =3D get_virtual_current_address (ch);
+	    }
=20
 	  if (phdr(i)->p_filesz !=3D 0)
 	    {
@@ -163,6 +173,10 @@ CONCAT(grub_multiboot_load_elf, XX) (mbi_load_data_t=
 *mld)
         }
     }
=20
+  grub_dprintf ("multiboot_loader", "link_base_addr=3D0x%x, load_base_ad=
dr=3D0x%x, "
+		"load_size=3D0x%x, relocatable=3D%d\n", mld->link_base_addr,
+		mld->load_base_addr, load_size, mld->relocatable);
+
   for (i =3D 0; i < ehdr->e_phnum; i++)
     if (phdr(i)->p_vaddr <=3D ehdr->e_entry
 	&& phdr(i)->p_vaddr + phdr(i)->p_memsz > ehdr->e_entry)
--=20
2.7.4


--------------5BA470115B9F5759CCC665CF--

