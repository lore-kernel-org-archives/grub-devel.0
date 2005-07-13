Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DsqzV-0001xO-SC
	for mharc-grub-devel@gnu.org; Wed, 13 Jul 2005 19:50:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Dsqsz-00081a-EP
	for grub-devel@gnu.org; Wed, 13 Jul 2005 19:43:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DsqcQ-0003YO-1J
	for grub-devel@gnu.org; Wed, 13 Jul 2005 19:26:22 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DsqcP-0003WG-Kr
	for grub-devel@gnu.org; Wed, 13 Jul 2005 19:26:21 -0400
Received: from [205.158.62.67] (helo=webmail-outgoing.us4.outblaze.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Dsqe8-0002VJ-76
	for grub-devel@gnu.org; Wed, 13 Jul 2005 19:28:08 -0400
Received: from unknown (unknown [192.168.9.180])
	by webmail-outgoing.us4.outblaze.com (Postfix) with QMQP id
	54039180012E
	for <grub-devel@gnu.org>; Wed, 13 Jul 2005 23:19:56 +0000 (GMT)
X-OB-Received: from unknown (205.158.62.49)
	by wfilter.us4.outblaze.com; 13 Jul 2005 23:19:56 -0000
Received: by ws1-1.us4.outblaze.com (Postfix, from userid 1001)
	id 4BF914BEAD; Wed, 13 Jul 2005 23:19:56 +0000 (GMT)
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
MIME-Version: 1.0
Received: from [84.53.201.210] by ws1-1.us4.outblaze.com with http for
	nruslan@mail.com; Wed, 13 Jul 2005 18:19:56 -0500
From: "Ruslan Nikolaev" <nruslan@mail.com>
To: grub-devel@gnu.org
Date: Wed, 13 Jul 2005 18:19:56 -0500
X-Originating-Ip: 84.53.201.210
X-Originating-Server: ws1-1.us4.outblaze.com
Message-Id: <20050713231956.4BF914BEAD@ws1-1.us4.outblaze.com>
Subject: ELF64 patch
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 13 Jul 2005 23:49:53 -0000

Hi all!=20
=20
I'm developing free x86_64 (amd64) operation system now. I decided to make =
the kernel=20
=20
multiboot-complient and use grub2 as a boot loader.=20
Of course I have some problems:=20
=20
1. AMD64 processor require to enable paging and to fill page tables before =
entering=20
long=20=20
mode (64-bit mode).=20
   In that case bootloader should leave processor in 32-bit protected mode.=
=20
   All switching to 64-bit mode should be done by the kernel.=20
   =3D> we can use usual i386 boot loader=20
=20
2. It's better to have kernel and modules as ELF64 executables for amd64.=
=20
   The patch below adds ELF64 support for multiboot (grub2):=20
=20
patch for file grub2/loader/i386/pc/multiboot.c:=20
-----------------------------------------------=20
=20
diff -urN old/multiboot.c new/multiboot.c=20
--- old/multiboot.c     Wed Jul  6 04:25:16 2005=20
+++ new/multiboot.c     Fri Jul  8 02:38:12 2005=20
@@ -81,6 +81,45 @@=20
   return GRUB_ERR_NONE;=20
 }=20
=20=20
+/* the following routine allows to load x86_64 ELF */=20
+static void=20
+x86_elf64to32(char *buffer)=20
+{=20
+  register int i;=20
+  union=20
+    {=20
+      Elf32_Ehdr *addr32;=20
+      Elf64_Ehdr *addr64;=20
+    } ehdr;=20
+  union=20
+    {=20
+      Elf32_Phdr *addr32;=20
+      Elf64_Phdr *addr64;=20
+    } phdr;=20
+=20
+  /* convert header */=20
+  ehdr.addr64 =3D (Elf64_Ehdr *)buffer;=20
+  ehdr.addr32->e_entry =3D ehdr.addr64->e_entry;=20
+  ehdr.addr32->e_phoff =3D ehdr.addr64->e_phoff;=20
+  ehdr.addr32->e_shoff =3D ehdr.addr64->e_shoff;=20
+  memcpy(&ehdr.addr32->e_flags, &ehdr.addr64->e_flags, 16);=20
+=20
+  /* convert program header table */=20
+  for (i =3D 0; i < ehdr.addr32->e_phnum; i++)=20
+    {=20
+      register Elf32_Word flags;=20
+      phdr.addr64 =3D (Elf64_Phdr *)(buffer + ehdr.addr32->e_phoff + i * e=
hdr.addr32-=20
>e_phentsize);=20
+      flags =3D phdr.addr64->p_flags;=20
+      phdr.addr32->p_offset =3D phdr.addr64->p_offset;=20
+      phdr.addr32->p_vaddr =3D phdr.addr64->p_vaddr;=20
+      phdr.addr32->p_paddr =3D phdr.addr64->p_paddr;=20
+      phdr.addr32->p_filesz =3D phdr.addr64->p_filesz;=20
+      phdr.addr32->p_memsz =3D phdr.addr64->p_memsz;=20
+      phdr.addr32->p_align =3D phdr.addr64->p_align;=20
+      phdr.addr32->p_flags =3D flags;=20
+    }=20
+}=20
+=20
 void=20
 grub_rescue_cmd_multiboot (int argc, char *argv[])=20
 {=20
@@ -140,8 +179,20 @@=20
=20=20
   ehdr =3D (Elf32_Ehdr *) buffer;=20
=20=20
-  if (grub_dl_check_header (ehdr, sizeof(*ehdr)))=20
+  /* convert ELF64 for x86_64 to ELF32 for i386 */=20
+  if (ehdr->e_ident[EI_CLASS] =3D=3D ELFCLASS64)=20
+    {=20
+      ehdr->e_ident[EI_CLASS] =3D ELFCLASS32;=20
+      if (ehdr->e_machine =3D=3D EM_X86_64)=20
+          ehdr->e_machine =3D EM_386;=20
+      if (grub_dl_check_header(ehdr, sizeof(*ehdr)))=20
+          goto bad_header;=20
+      x86_elf64to32(buffer);=20
+    }=20
+  /* usual ELF32 for i386 */=20
+  else if (grub_dl_check_header (ehdr, sizeof(*ehdr)))=20
     {=20
+      bad_header:=20
       grub_error (GRUB_ERR_UNKNOWN_OS, "No valid ELF header found");=20
       goto fail;=20
     }=20
=20
--------------=20
Best regards,=20
Ruslan Nikolaev=20

--=20
___________________________________________________________
Sign-up for Ads Free at Mail.com
http://promo.mail.com/adsfreejump.htm



