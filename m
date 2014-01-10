Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W1hFJ-0005qC-3v
	for mharc-grub-devel@gnu.org; Fri, 10 Jan 2014 13:55:53 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33929)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tbberry@us.ibm.com>) id 1W1gMu-00083n-2E
	for grub-devel@gnu.org; Fri, 10 Jan 2014 12:59:49 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <tbberry@us.ibm.com>) id 1W1gMk-0004ul-WF
	for grub-devel@gnu.org; Fri, 10 Jan 2014 12:59:39 -0500
Received: from e37.co.us.ibm.com ([32.97.110.158]:41254)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tbberry@us.ibm.com>) id 1W1gMk-0004pR-Lu
	for grub-devel@gnu.org; Fri, 10 Jan 2014 12:59:30 -0500
Received: from /spool/local
	by e37.co.us.ibm.com with IBM ESMTP SMTP Gateway: Authorized Use Only!
	Violators will be prosecuted
	for <grub-devel@gnu.org> from <tbberry@us.ibm.com>;
	Fri, 10 Jan 2014 10:59:07 -0700
Received: from d03dlp02.boulder.ibm.com (9.17.202.178)
	by e37.co.us.ibm.com (192.168.1.137) with IBM ESMTP SMTP Gateway:
	Authorized Use Only! Violators will be prosecuted; 
	Fri, 10 Jan 2014 10:59:05 -0700
Received: from b03cxnp07027.gho.boulder.ibm.com
	(b03cxnp07027.gho.boulder.ibm.com [9.17.130.14])
	by d03dlp02.boulder.ibm.com (Postfix) with ESMTP id 392B33E40040
	for <grub-devel@gnu.org>; Fri, 10 Jan 2014 10:59:05 -0700 (MST)
Received: from d03av03.boulder.ibm.com (d03av03.boulder.ibm.com [9.17.195.169])
	by b03cxnp07027.gho.boulder.ibm.com (8.13.8/8.13.8/NCO v10.0) with
	ESMTP id s0AHwq0F2621858
	for <grub-devel@gnu.org>; Fri, 10 Jan 2014 18:58:52 +0100
Received: from d03av03.boulder.ibm.com (localhost [127.0.0.1])
	by d03av03.boulder.ibm.com (8.14.4/8.14.4/NCO v10.0 AVout) with ESMTP
	id s0AHx47f015911
	for <grub-devel@gnu.org>; Fri, 10 Jan 2014 10:59:04 -0700
Received: from d03nm112.boulder.ibm.com (d03nm112.boulder.ibm.com [9.63.33.70])
	by d03av03.boulder.ibm.com (8.14.4/8.14.4/NCO v10.0 AVin) with ESMTP id
	s0AHx4o5015904
	for <grub-devel@gnu.org>; Fri, 10 Jan 2014 10:59:04 -0700
To: grub-devel@gnu.org
MIME-Version: 1.0
Subject: [PATCH] Adding Bi-Endian 32-bit and 64-bit Support to the Grub ELF
	Parser
X-KeepSent: 558EC96A:626A4FF8-87257C5C:00610894;
 type=4; name=$KeepSent
X-Mailer: Lotus Notes Release 8.5.3 September 15, 2011
Message-ID: <OF558EC96A.626A4FF8-ON87257C5C.00610894-86257C5C.0062CA1C@us.ibm.com>
From: Tomohiro B Berry <tbberry@us.ibm.com>
Date: Fri, 10 Jan 2014 11:58:58 -0600
X-MIMETrack: Serialize by Router on D03NM112/03/M/IBM(Release 8.5.3FP2
	ZX853FP2HF5|February, 2013) at 01/10/2014 10:59:01,
	Serialize complete at 01/10/2014 10:59:01
Content-Type: multipart/alternative;
	boundary="=_alternative 0062CA1B86257C5C_="
X-TM-AS-MML: disable
X-Content-Scanned: Fidelis XPS MAILER
x-cbid: 14011017-7164-0000-0000-000005026882
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 32.97.110.158
X-Mailman-Approved-At: Fri, 10 Jan 2014 13:55:52 -0500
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
X-List-Received-Date: Fri, 10 Jan 2014 17:59:49 -0000

This is a multipart message in MIME format.
--=_alternative 0062CA1B86257C5C_=
Content-Type: text/plain; charset="US-ASCII"

This patch adds bi-endian support for both 32-bit and 64-bit elf files. 

It compares the native endianness to the endianness of the elf file, and 
swaps the header bytes if necessary.  This will allow, for example, 32-bit 
Big Endian grub to load a 64-bit Little Endian kernel. 

Regards,
Tomo Berry

diff --git a/grub-core/kern/elf.c b/grub-core/kern/elf.c
index 5f99c43..3326cd7 100644
--- a/grub-core/kern/elf.c
+++ b/grub-core/kern/elf.c
@@ -28,20 +28,45 @@
 
 GRUB_MOD_LICENSE ("GPLv3+");
 
+void grub_elf32_byteswap_header (grub_elf_t elf);
+void grub_elf64_byteswap_header (grub_elf_t elf);
+grub_err_t grub_elf32_check_version (grub_elf_t elf);
+grub_err_t grub_elf64_check_version (grub_elf_t elf);
+
 /* Check if EHDR is a valid ELF header.  */
 static grub_err_t
 grub_elf_check_header (grub_elf_t elf)
 {
-  Elf32_Ehdr *e = &elf->ehdr.ehdr32;
+  /* e_ident is the same for both 64-bit and 32-bit so just load into a 
32-bit struct for now */ 
+  Elf32_Ehdr *e = &elf->ehdr.ehdr32; 
 
+  /* check if it is an ELF image at all */ 
   if (e->e_ident[EI_MAG0] != ELFMAG0
       || e->e_ident[EI_MAG1] != ELFMAG1
       || e->e_ident[EI_MAG2] != ELFMAG2
       || e->e_ident[EI_MAG3] != ELFMAG3
-      || e->e_ident[EI_VERSION] != EV_CURRENT
-      || e->e_version != EV_CURRENT)
-    return grub_error (GRUB_ERR_BAD_OS, N_("invalid arch-independent ELF 
magic"));
-
+      || e->e_ident[EI_VERSION] != EV_CURRENT)
+    return grub_error (GRUB_ERR_BAD_OS, N_("invalid arch-independent ELF 
magic")); 
+ 
+  switch (e->e_ident[EI_CLASS])
+    {
+      case ELFCLASS32:
+        if (e->e_ident[EI_DATA] != ELFDATA_NATIVE)
+          grub_elf32_byteswap_header (elf);
+        if (grub_elf32_check_version (elf) != GRUB_ERR_NONE)
+          return grub_errno;
+        break;
+      case ELFCLASS64:
+        if (e->e_ident[EI_DATA] != ELFDATA_NATIVE)
+          grub_elf64_byteswap_header (elf);
+        if (grub_elf64_check_version (elf) != GRUB_ERR_NONE)
+          return grub_errno;
+        break;
+      default:
+        return grub_error (GRUB_ERR_BAD_OS, N_("unrecognized ELF 
class"));
+        break;
+    }
+ 
   return GRUB_ERR_NONE;
 }
 
@@ -127,7 +152,16 @@ grub_elf_open (const char *name)
 #define grub_elf_is_elfXX grub_elf_is_elf32
 #define grub_elfXX_load_phdrs grub_elf32_load_phdrs
 #define ElfXX_Phdr Elf32_Phdr
+#define ElfXX_Ehdr Elf32_Ehdr
 #define grub_uintXX_t grub_uint32_t
+/* for phdr/ehdr byte swaps */
+#define byte_swap_halfXX grub_swap_bytes16
+#define byte_swap_wordXX grub_swap_bytes32
+#define byte_swap_addrXX grub_swap_bytes32
+#define byte_swap_offXX grub_swap_bytes32
+#define byte_swap_XwordXX byte_swap_wordXX /* the 64-bit phdr uses Xwords 
and the 32-bit uses words */
+#define grub_elfXX_byteswap_header grub_elf32_byteswap_header
+#define grub_elfXX_check_version grub_elf32_check_version
 
 #include "elfXX.c"
 
@@ -140,7 +174,15 @@ grub_elf_open (const char *name)
 #undef grub_elf_is_elfXX
 #undef grub_elfXX_load_phdrs
 #undef ElfXX_Phdr
+#undef ElfXX_Ehdr
 #undef grub_uintXX_t
+#undef byte_swap_halfXX
+#undef byte_swap_wordXX
+#undef byte_swap_addrXX
+#undef byte_swap_offXX
+#undef byte_swap_XwordXX
+#undef grub_elfXX_byteswap_header
+#undef grub_elfXX_check_version
 
 

 /* 64-bit */
@@ -153,6 +195,16 @@ grub_elf_open (const char *name)
 #define grub_elf_is_elfXX grub_elf_is_elf64
 #define grub_elfXX_load_phdrs grub_elf64_load_phdrs
 #define ElfXX_Phdr Elf64_Phdr
+#define ElfXX_Ehdr Elf64_Ehdr
 #define grub_uintXX_t grub_uint64_t
+/* for phdr/ehdr byte swaps */
+#define byte_swap_halfXX grub_swap_bytes16
+#define byte_swap_wordXX grub_swap_bytes32
+#define byte_swap_addrXX grub_swap_bytes64
+#define byte_swap_offXX grub_swap_bytes64
+#define byte_swap_XwordXX grub_swap_bytes64
+#define grub_elfXX_byteswap_header grub_elf64_byteswap_header
+#define grub_elfXX_check_version grub_elf64_check_version
 
 #include "elfXX.c"
+
diff --git a/grub-core/kern/elfXX.c b/grub-core/kern/elfXX.c
index 2e45449..09062ce 100644
--- a/grub-core/kern/elfXX.c
+++ b/grub-core/kern/elfXX.c
@@ -154,3 +154,47 @@ grub_elfXX_load (grub_elf_t elf, const char 
*filename,
 
   return grub_errno;
 }
+
+void 
+grub_elfXX_byteswap_header (grub_elf_t elf)
+{
+  ElfXX_Ehdr *e = &(elf->ehdr.ehdrXX);
+  ElfXX_Phdr *phdr; 
+
+  e->e_type = byte_swap_halfXX (e->e_type);
+  e->e_machine = byte_swap_halfXX (e->e_machine);
+  e->e_version = byte_swap_wordXX (e->e_version);
+  e->e_entry = byte_swap_addrXX (e->e_entry);
+  e->e_phoff = byte_swap_offXX (e->e_phoff);
+  e->e_shoff = byte_swap_offXX (e->e_shoff);
+  e->e_flags = byte_swap_wordXX (e->e_flags);
+  e->e_ehsize = byte_swap_halfXX (e->e_ehsize); 
+  e->e_phentsize = byte_swap_halfXX (e->e_phentsize); 
+  e->e_phnum = byte_swap_halfXX (e->e_phnum); 
+  e->e_shentsize = byte_swap_halfXX (e->e_shentsize); 
+  e->e_shnum = byte_swap_halfXX (e->e_shnum);
+  e->e_shstrndx = byte_swap_halfXX (e->e_shstrndx);
+
+  FOR_ELFXX_PHDRS (elf,phdr)
+    {
+      phdr->p_type = byte_swap_wordXX (phdr->p_type);
+      phdr->p_flags = byte_swap_wordXX (phdr->p_flags);
+      phdr->p_offset = byte_swap_offXX (phdr->p_offset);
+      phdr->p_vaddr = byte_swap_addrXX (phdr->p_vaddr);
+      phdr->p_paddr = byte_swap_addrXX (phdr->p_paddr);
+      phdr->p_filesz = byte_swap_XwordXX (phdr->p_filesz);
+      phdr->p_memsz = byte_swap_XwordXX (phdr->p_memsz);
+      phdr->p_align = byte_swap_XwordXX (phdr->p_align);
+    } 
+
+}
+
+grub_err_t
+grub_elfXX_check_version (grub_elf_t elf)
+{
+  if (elf->ehdr.ehdrXX.e_version != EV_CURRENT)
+    return grub_error (GRUB_ERR_BAD_OS, N_("invalid arch-independent ELF 
magic"));
+
+  return GRUB_ERR_NONE;
+}
+
diff --git a/include/grub/elf.h b/include/grub/elf.h
index 140d24d..d5adf3f 100644
--- a/include/grub/elf.h
+++ b/include/grub/elf.h
@@ -56,6 +56,13 @@ typedef grub_uint16_t Elf64_Section;
 typedef Elf32_Half Elf32_Versym;
 typedef Elf64_Half Elf64_Versym;
 
+/* Define the native endianness */ 
+
+#ifdef GRUB_CPU_WORDS_BIGENDIAN
+#define ELFDATA_NATIVE         ELFDATA2MSB
+#else
+#define ELFDATA_NATIVE         ELFDATA2LSB
+#endif
 
 /* The ELF file header.  This appears at the start of every ELF file.  */
--=_alternative 0062CA1B86257C5C_=
Content-Type: text/html; charset="US-ASCII"

<font size=2 face="sans-serif">This patch adds bi-endian support for both
32-bit and 64-bit elf files. &nbsp;<br>
<br>
It compares the native endianness to the endianness of the elf file, and
swaps the header bytes if necessary. &nbsp;This will allow, for example,
32-bit Big Endian grub to load a 64-bit Little Endian kernel. &nbsp;</font>
<br>
<br><font size=2 face="sans-serif">Regards,</font>
<br><font size=2 face="sans-serif">Tomo Berry</font>
<br>
<br><font size=2 face="sans-serif">diff --git a/grub-core/kern/elf.c b/grub-core/kern/elf.c</font>
<br><font size=2 face="sans-serif">index 5f99c43..3326cd7 100644</font>
<br><font size=2 face="sans-serif">--- a/grub-core/kern/elf.c</font>
<br><font size=2 face="sans-serif">+++ b/grub-core/kern/elf.c</font>
<br><font size=2 face="sans-serif">@@ -28,20 +28,45 @@</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp;GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">+void grub_elf32_byteswap_header (grub_elf_t
elf);</font>
<br><font size=2 face="sans-serif">+void grub_elf64_byteswap_header (grub_elf_t
elf);</font>
<br><font size=2 face="sans-serif">+grub_err_t grub_elf32_check_version
(grub_elf_t elf);</font>
<br><font size=2 face="sans-serif">+grub_err_t grub_elf64_check_version
(grub_elf_t elf);</font>
<br><font size=2 face="sans-serif">+</font>
<br><font size=2 face="sans-serif">&nbsp;/* Check if EHDR is a valid ELF
header. &nbsp;*/</font>
<br><font size=2 face="sans-serif">&nbsp;static grub_err_t</font>
<br><font size=2 face="sans-serif">&nbsp;grub_elf_check_header (grub_elf_t
elf)</font>
<br><font size=2 face="sans-serif">&nbsp;{</font>
<br><font size=2 face="sans-serif">- &nbsp;Elf32_Ehdr *e = &amp;elf-&gt;ehdr.ehdr32;</font>
<br><font size=2 face="sans-serif">+ &nbsp;/* e_ident is the same for both
64-bit and 32-bit so just load into a 32-bit struct for now */ </font>
<br><font size=2 face="sans-serif">+ &nbsp;Elf32_Ehdr *e = &amp;elf-&gt;ehdr.ehdr32;
&nbsp; &nbsp; &nbsp; &nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">+ &nbsp;/* check if it is an ELF image
at all */ </font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp;if (e-&gt;e_ident[EI_MAG0]
!= ELFMAG0</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp;|| e-&gt;e_ident[EI_MAG1]
!= ELFMAG1</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp;|| e-&gt;e_ident[EI_MAG2]
!= ELFMAG2</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp;|| e-&gt;e_ident[EI_MAG3]
!= ELFMAG3</font>
<br><font size=2 face="sans-serif">- &nbsp; &nbsp; &nbsp;|| e-&gt;e_ident[EI_VERSION]
!= EV_CURRENT</font>
<br><font size=2 face="sans-serif">- &nbsp; &nbsp; &nbsp;|| e-&gt;e_version
!= EV_CURRENT)</font>
<br><font size=2 face="sans-serif">- &nbsp; &nbsp;return grub_error (GRUB_ERR_BAD_OS,
N_(&quot;invalid arch-independent ELF magic&quot;));</font>
<br><font size=2 face="sans-serif">-</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp;|| e-&gt;e_ident[EI_VERSION]
!= EV_CURRENT)</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp;return grub_error (GRUB_ERR_BAD_OS,
N_(&quot;invalid arch-independent ELF magic&quot;)); &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp;</font>
<br><font size=2 face="sans-serif">+ &nbsp;</font>
<br><font size=2 face="sans-serif">+ &nbsp;switch (e-&gt;e_ident[EI_CLASS])</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp;{</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp;case ELFCLASS32:</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;if (e-&gt;e_ident[EI_DATA]
!= ELFDATA_NATIVE)</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;grub_elf32_byteswap_header
(elf);</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;if (grub_elf32_check_version
(elf) != GRUB_ERR_NONE)</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;return
grub_errno;</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;break;</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp;case ELFCLASS64:</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;if (e-&gt;e_ident[EI_DATA]
!= ELFDATA_NATIVE)</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;grub_elf64_byteswap_header
(elf);</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;if (grub_elf64_check_version
(elf) != GRUB_ERR_NONE)</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;return
grub_errno;</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;break;</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp;default:</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;return
grub_error (GRUB_ERR_BAD_OS, N_(&quot;unrecognized ELF class&quot;));</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;break;</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp;}</font>
<br><font size=2 face="sans-serif">+ &nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp;return GRUB_ERR_NONE;</font>
<br><font size=2 face="sans-serif">&nbsp;}</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">@@ -127,7 +152,16 @@ grub_elf_open (const
char *name)</font>
<br><font size=2 face="sans-serif">&nbsp;#define grub_elf_is_elfXX grub_elf_is_elf32</font>
<br><font size=2 face="sans-serif">&nbsp;#define grub_elfXX_load_phdrs
grub_elf32_load_phdrs</font>
<br><font size=2 face="sans-serif">&nbsp;#define ElfXX_Phdr Elf32_Phdr</font>
<br><font size=2 face="sans-serif">+#define ElfXX_Ehdr Elf32_Ehdr</font>
<br><font size=2 face="sans-serif">&nbsp;#define grub_uintXX_t grub_uint32_t</font>
<br><font size=2 face="sans-serif">+/* for phdr/ehdr byte swaps */</font>
<br><font size=2 face="sans-serif">+#define byte_swap_halfXX grub_swap_bytes16</font>
<br><font size=2 face="sans-serif">+#define byte_swap_wordXX grub_swap_bytes32</font>
<br><font size=2 face="sans-serif">+#define byte_swap_addrXX grub_swap_bytes32</font>
<br><font size=2 face="sans-serif">+#define byte_swap_offXX grub_swap_bytes32</font>
<br><font size=2 face="sans-serif">+#define byte_swap_XwordXX byte_swap_wordXX
/* the 64-bit phdr uses Xwords and the 32-bit uses words */</font>
<br><font size=2 face="sans-serif">+#define grub_elfXX_byteswap_header
grub_elf32_byteswap_header</font>
<br><font size=2 face="sans-serif">+#define grub_elfXX_check_version grub_elf32_check_version</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp;#include &quot;elfXX.c&quot;</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">@@ -140,7 +174,15 @@ grub_elf_open (const
char *name)</font>
<br><font size=2 face="sans-serif">&nbsp;#undef grub_elf_is_elfXX</font>
<br><font size=2 face="sans-serif">&nbsp;#undef grub_elfXX_load_phdrs</font>
<br><font size=2 face="sans-serif">&nbsp;#undef ElfXX_Phdr</font>
<br><font size=2 face="sans-serif">+#undef ElfXX_Ehdr</font>
<br><font size=2 face="sans-serif">&nbsp;#undef grub_uintXX_t</font>
<br><font size=2 face="sans-serif">+#undef byte_swap_halfXX</font>
<br><font size=2 face="sans-serif">+#undef byte_swap_wordXX</font>
<br><font size=2 face="sans-serif">+#undef byte_swap_addrXX</font>
<br><font size=2 face="sans-serif">+#undef byte_swap_offXX</font>
<br><font size=2 face="sans-serif">+#undef byte_swap_XwordXX</font>
<br><font size=2 face="sans-serif">+#undef grub_elfXX_byteswap_header</font>
<br><font size=2 face="sans-serif">+#undef grub_elfXX_check_version</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br>
<br><font size=2 face="sans-serif">&nbsp;/* 64-bit */</font>
<br><font size=2 face="sans-serif">@@ -153,6 +195,16 @@ grub_elf_open (const
char *name)</font>
<br><font size=2 face="sans-serif">&nbsp;#define grub_elf_is_elfXX grub_elf_is_elf64</font>
<br><font size=2 face="sans-serif">&nbsp;#define grub_elfXX_load_phdrs
grub_elf64_load_phdrs</font>
<br><font size=2 face="sans-serif">&nbsp;#define ElfXX_Phdr Elf64_Phdr</font>
<br><font size=2 face="sans-serif">+#define ElfXX_Ehdr Elf64_Ehdr</font>
<br><font size=2 face="sans-serif">&nbsp;#define grub_uintXX_t grub_uint64_t</font>
<br><font size=2 face="sans-serif">+/* for phdr/ehdr byte swaps */</font>
<br><font size=2 face="sans-serif">+#define byte_swap_halfXX grub_swap_bytes16</font>
<br><font size=2 face="sans-serif">+#define byte_swap_wordXX grub_swap_bytes32</font>
<br><font size=2 face="sans-serif">+#define byte_swap_addrXX grub_swap_bytes64</font>
<br><font size=2 face="sans-serif">+#define byte_swap_offXX grub_swap_bytes64</font>
<br><font size=2 face="sans-serif">+#define byte_swap_XwordXX grub_swap_bytes64</font>
<br><font size=2 face="sans-serif">+#define grub_elfXX_byteswap_header
grub_elf64_byteswap_header</font>
<br><font size=2 face="sans-serif">+#define grub_elfXX_check_version grub_elf64_check_version</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp;#include &quot;elfXX.c&quot;</font>
<br><font size=2 face="sans-serif">+</font>
<br><font size=2 face="sans-serif">diff --git a/grub-core/kern/elfXX.c
b/grub-core/kern/elfXX.c</font>
<br><font size=2 face="sans-serif">index 2e45449..09062ce 100644</font>
<br><font size=2 face="sans-serif">--- a/grub-core/kern/elfXX.c</font>
<br><font size=2 face="sans-serif">+++ b/grub-core/kern/elfXX.c</font>
<br><font size=2 face="sans-serif">@@ -154,3 +154,47 @@ grub_elfXX_load
(grub_elf_t elf, const char *filename,</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp;return grub_errno;</font>
<br><font size=2 face="sans-serif">&nbsp;}</font>
<br><font size=2 face="sans-serif">+</font>
<br><font size=2 face="sans-serif">+void </font>
<br><font size=2 face="sans-serif">+grub_elfXX_byteswap_header (grub_elf_t
elf)</font>
<br><font size=2 face="sans-serif">+{</font>
<br><font size=2 face="sans-serif">+ &nbsp;ElfXX_Ehdr *e = &amp;(elf-&gt;ehdr.ehdrXX);</font>
<br><font size=2 face="sans-serif">+ &nbsp;ElfXX_Phdr *phdr; &nbsp;</font>
<br><font size=2 face="sans-serif">+</font>
<br><font size=2 face="sans-serif">+ &nbsp;e-&gt;e_type = byte_swap_halfXX
(e-&gt;e_type);</font>
<br><font size=2 face="sans-serif">+ &nbsp;e-&gt;e_machine = byte_swap_halfXX
(e-&gt;e_machine);</font>
<br><font size=2 face="sans-serif">+ &nbsp;e-&gt;e_version = byte_swap_wordXX
(e-&gt;e_version);</font>
<br><font size=2 face="sans-serif">+ &nbsp;e-&gt;e_entry = byte_swap_addrXX
(e-&gt;e_entry);</font>
<br><font size=2 face="sans-serif">+ &nbsp;e-&gt;e_phoff = byte_swap_offXX
(e-&gt;e_phoff);</font>
<br><font size=2 face="sans-serif">+ &nbsp;e-&gt;e_shoff = byte_swap_offXX
(e-&gt;e_shoff);</font>
<br><font size=2 face="sans-serif">+ &nbsp;e-&gt;e_flags = byte_swap_wordXX
(e-&gt;e_flags);</font>
<br><font size=2 face="sans-serif">+ &nbsp;e-&gt;e_ehsize = byte_swap_halfXX
(e-&gt;e_ehsize); &nbsp; </font>
<br><font size=2 face="sans-serif">+ &nbsp;e-&gt;e_phentsize = byte_swap_halfXX
(e-&gt;e_phentsize); &nbsp; </font>
<br><font size=2 face="sans-serif">+ &nbsp;e-&gt;e_phnum = byte_swap_halfXX
(e-&gt;e_phnum); &nbsp; </font>
<br><font size=2 face="sans-serif">+ &nbsp;e-&gt;e_shentsize = byte_swap_halfXX
(e-&gt;e_shentsize); &nbsp; </font>
<br><font size=2 face="sans-serif">+ &nbsp;e-&gt;e_shnum = byte_swap_halfXX
(e-&gt;e_shnum);</font>
<br><font size=2 face="sans-serif">+ &nbsp;e-&gt;e_shstrndx = byte_swap_halfXX
(e-&gt;e_shstrndx);</font>
<br><font size=2 face="sans-serif">+</font>
<br><font size=2 face="sans-serif">+ &nbsp;FOR_ELFXX_PHDRS (elf,phdr)</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp;{</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp;phdr-&gt;p_type
= byte_swap_wordXX (phdr-&gt;p_type);</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp;phdr-&gt;p_flags
= byte_swap_wordXX (phdr-&gt;p_flags);</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp;phdr-&gt;p_offset
= byte_swap_offXX (phdr-&gt;p_offset);</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp;phdr-&gt;p_vaddr
= byte_swap_addrXX (phdr-&gt;p_vaddr);</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp;phdr-&gt;p_paddr
= byte_swap_addrXX (phdr-&gt;p_paddr);</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp;phdr-&gt;p_filesz
= byte_swap_XwordXX (phdr-&gt;p_filesz);</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp;phdr-&gt;p_memsz
= byte_swap_XwordXX (phdr-&gt;p_memsz);</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp;phdr-&gt;p_align
= byte_swap_XwordXX (phdr-&gt;p_align);</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp;} </font>
<br><font size=2 face="sans-serif">+</font>
<br><font size=2 face="sans-serif">+}</font>
<br><font size=2 face="sans-serif">+</font>
<br><font size=2 face="sans-serif">+grub_err_t</font>
<br><font size=2 face="sans-serif">+grub_elfXX_check_version (grub_elf_t
elf)</font>
<br><font size=2 face="sans-serif">+{</font>
<br><font size=2 face="sans-serif">+ &nbsp;if (elf-&gt;ehdr.ehdrXX.e_version
!= EV_CURRENT)</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp;return grub_error (GRUB_ERR_BAD_OS,
N_(&quot;invalid arch-independent ELF magic&quot;));</font>
<br><font size=2 face="sans-serif">+</font>
<br><font size=2 face="sans-serif">+ &nbsp;return GRUB_ERR_NONE;</font>
<br><font size=2 face="sans-serif">+}</font>
<br><font size=2 face="sans-serif">+</font>
<br><font size=2 face="sans-serif">diff --git a/include/grub/elf.h b/include/grub/elf.h</font>
<br><font size=2 face="sans-serif">index 140d24d..d5adf3f 100644</font>
<br><font size=2 face="sans-serif">--- a/include/grub/elf.h</font>
<br><font size=2 face="sans-serif">+++ b/include/grub/elf.h</font>
<br><font size=2 face="sans-serif">@@ -56,6 +56,13 @@ typedef grub_uint16_t
Elf64_Section;</font>
<br><font size=2 face="sans-serif">&nbsp;typedef Elf32_Half Elf32_Versym;</font>
<br><font size=2 face="sans-serif">&nbsp;typedef Elf64_Half Elf64_Versym;</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">+/* Define the native endianness */
</font>
<br><font size=2 face="sans-serif">+</font>
<br><font size=2 face="sans-serif">+#ifdef GRUB_CPU_WORDS_BIGENDIAN</font>
<br><font size=2 face="sans-serif">+#define ELFDATA_NATIVE &nbsp; &nbsp;
&nbsp; &nbsp; ELFDATA2MSB</font>
<br><font size=2 face="sans-serif">+#else</font>
<br><font size=2 face="sans-serif">+#define ELFDATA_NATIVE &nbsp; &nbsp;
&nbsp; &nbsp; ELFDATA2LSB</font>
<br><font size=2 face="sans-serif">+#endif</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp;/* The ELF file header. &nbsp;This
appears at the start of every ELF file. &nbsp;*/</font>
--=_alternative 0062CA1B86257C5C_=--


