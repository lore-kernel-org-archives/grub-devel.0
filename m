Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W3WTE-0004kA-DP
	for mharc-grub-devel@gnu.org; Wed, 15 Jan 2014 14:49:48 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42887)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tbberry@us.ibm.com>) id 1W3WT3-0004Zc-9f
	for grub-devel@gnu.org; Wed, 15 Jan 2014 14:49:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <tbberry@us.ibm.com>) id 1W3WSv-0000cM-H8
	for grub-devel@gnu.org; Wed, 15 Jan 2014 14:49:37 -0500
Received: from e34.co.us.ibm.com ([32.97.110.152]:60558)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tbberry@us.ibm.com>) id 1W3WSv-0000bO-4Y
	for grub-devel@gnu.org; Wed, 15 Jan 2014 14:49:29 -0500
Received: from /spool/local
	by e34.co.us.ibm.com with IBM ESMTP SMTP Gateway: Authorized Use Only!
	Violators will be prosecuted
	for <grub-devel@gnu.org> from <tbberry@us.ibm.com>;
	Wed, 15 Jan 2014 12:49:27 -0700
Received: from d03dlp02.boulder.ibm.com (9.17.202.178)
	by e34.co.us.ibm.com (192.168.1.134) with IBM ESMTP SMTP Gateway:
	Authorized Use Only! Violators will be prosecuted; 
	Wed, 15 Jan 2014 12:49:24 -0700
Received: from b03cxnp08026.gho.boulder.ibm.com
	(b03cxnp08026.gho.boulder.ibm.com [9.17.130.18])
	by d03dlp02.boulder.ibm.com (Postfix) with ESMTP id 104A33E40040
	for <grub-devel@gnu.org>; Wed, 15 Jan 2014 12:49:24 -0700 (MST)
Received: from d03av06.boulder.ibm.com (d03av06.boulder.ibm.com [9.17.195.245])
	by b03cxnp08026.gho.boulder.ibm.com (8.13.8/8.13.8/NCO v10.0) with
	ESMTP id s0FJnCYH5898670
	for <grub-devel@gnu.org>; Wed, 15 Jan 2014 20:49:12 +0100
Received: from d03av06.boulder.ibm.com (loopback [127.0.0.1])
	by d03av06.boulder.ibm.com (8.14.4/8.13.1/NCO v10.0 AVout) with ESMTP
	id s0FJqdv1001339
	for <grub-devel@gnu.org>; Wed, 15 Jan 2014 12:52:39 -0700
Received: from d03nm112.boulder.ibm.com (d03nm112.boulder.ibm.com [9.63.33.70])
	by d03av06.boulder.ibm.com (8.14.4/8.13.1/NCO v10.0 AVin) with ESMTP id
	s0FJqdPg001336
	for <grub-devel@gnu.org>; Wed, 15 Jan 2014 12:52:39 -0700
In-Reply-To: <CAA91j0UfE0oPSURqcFK8-ngv_zWGV230jKRGhB2wGJP=OiVWWA@mail.gmail.com>
References: <OF558EC96A.626A4FF8-ON87257C5C.00610894-86257C5C.0062CA1C@us.ibm.com>	<20140110235252.2e009052@opensuse.site>
	<20140113125207.GA9599@riva.ucam.org>	<OFACD1AC8C.F99E47D2-ON87257C5F.007497A6-86257C5F.00760FEE@us.ibm.com>
	<CAA91j0UfE0oPSURqcFK8-ngv_zWGV230jKRGhB2wGJP=OiVWWA@mail.gmail.com>
To: Andrey Borzenkov <arvidjaar@gmail.com>
MIME-Version: 1.0
Subject: Re: [PATCH] Adding Bi-Endian 32-bit and 64-bit Support to the Grub ELF
	Parser
X-KeepSent: 03B67509:67387844-87257C61:006BCE88;
 type=4; name=$KeepSent
X-Mailer: Lotus Notes Release 8.5.3 September 15, 2011
Message-ID: <OF03B67509.67387844-ON87257C61.006BCE88-86257C61.006CE3C3@us.ibm.com>
From: Tomohiro B Berry <tbberry@us.ibm.com>
Date: Wed, 15 Jan 2014 13:49:19 -0600
X-MIMETrack: Serialize by Router on D03NM112/03/M/IBM(Release 8.5.3FP2
	ZX853FP2HF5|February, 2013) at 01/15/2014 12:49:20,
	Serialize complete at 01/15/2014 12:49:20
Content-Type: multipart/alternative;
	boundary="=_alternative 006CE3C186257C61_="
X-TM-AS-MML: disable
X-Content-Scanned: Fidelis XPS MAILER
x-cbid: 14011519-1542-0000-0000-000005438C64
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 32.97.110.152
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Wed, 15 Jan 2014 19:49:45 -0000

This is a multipart message in MIME format.
--=_alternative 006CE3C186257C61_=
Content-Type: text/plain; charset="US-ASCII"

PowerPC is the only architecture that I know of currently asking for this 
biendianness, so is it sufficient to include config.h in elf.c and an 
#ifdef __powerpc__ to the grub_elfXX_byteswap_header function (as shown 
below)?   That way, it will only perform the byteswap on the powerpc 
architecture, and continue to fail to load an opposite endian kernel on 
other architectures when it checks the e_version.  Or is there a better 
way to do it? 

Tomo

diff --git a/grub-core/kern/elf.c b/grub-core/kern/elf.c
index 5f99c43..2328b8e 100644
--- a/grub-core/kern/elf.c
+++ b/grub-core/kern/elf.c
@@ -17,6 +17,7 @@
  *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
  */
 
+#include <config.h>
 #include <grub/err.h>
 #include <grub/elf.h>
 #include <grub/elfload.h>
@@ -28,20 +29,45 @@
 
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
+  /* e_ident is the same for both 64-bit and 32-bit */ 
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
 
@@ -127,7 +153,16 @@ grub_elf_open (const char *name)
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
 
@@ -140,7 +175,15 @@ grub_elf_open (const char *name)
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
@@ -153,6 +196,16 @@ grub_elf_open (const char *name)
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
index 2e45449..aabfcdc 100644
--- a/grub-core/kern/elfXX.c
+++ b/grub-core/kern/elfXX.c
@@ -154,3 +154,54 @@ grub_elfXX_load (grub_elf_t elf, const char 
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
+ /* 
+  *  Swap bytes if the architecture supports bi-endian kernels.
+  *  So far the only architecture asking for it is powerpc. 
+  */
+
+#ifdef __powerpc__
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
+#endif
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



From:   Andrey Borzenkov <arvidjaar@gmail.com>
To:     The development of GNU GRUB <grub-devel@gnu.org>, 
Cc:     Tomohiro B Berry/Austin/IBM@IBMUS
Date:   01/13/2014 11:36 PM
Subject:        Re: [PATCH] Adding Bi-Endian 32-bit and 64-bit Support to 
the Grub ELF Parser



On Tue, Jan 14, 2014 at 1:29 AM, Tomohiro B Berry <tbberry@us.ibm.com> 
wrote:
> Hi Colin,
>
> After some testing, it seems that Grub is able to boot the kernel just 
fine
> with an initrd with only these changes.  The initrd is loaded into 
memory
> while still in BE mode and it looks like the jump is handled in the
> firmware, so the address and size still have to be in big endian mode 
(and
> in fact byte swapping them on the grub side breaks the boot process). So 
it
> looks like the initrd will not be a problem in this case.
>

it would still be good to explicitly restrict it to platforms known to
support it.



--=_alternative 006CE3C186257C61_=
Content-Type: text/html; charset="US-ASCII"

<font size=2 face="sans-serif">PowerPC is the only architecture that I
know of currently asking for this biendianness, so is it sufficient to
include config.h in elf.c and an #ifdef __powerpc__ to the grub_elfXX_byteswap_header
function (as shown below)? &nbsp; That way, it will only perform the byteswap
on the powerpc architecture, and continue to fail to load an opposite endian
kernel on other architectures when it checks the e_version. &nbsp;Or is
there a better way to do it? &nbsp;</font>
<br>
<br><font size=2 face="sans-serif">Tomo<br>
<br>
diff --git a/grub-core/kern/elf.c b/grub-core/kern/elf.c</font>
<br><font size=2 face="sans-serif">index 5f99c43..2328b8e 100644</font>
<br><font size=2 face="sans-serif">--- a/grub-core/kern/elf.c</font>
<br><font size=2 face="sans-serif">+++ b/grub-core/kern/elf.c</font>
<br><font size=2 face="sans-serif">@@ -17,6 +17,7 @@</font>
<br><font size=2 face="sans-serif">&nbsp; * &nbsp;along with GRUB. &nbsp;If
not, see &lt;</font><a href=http://www.gnu.org/licenses/><font size=2 face="sans-serif">http://www.gnu.org/licenses/</font></a><font size=2 face="sans-serif">&gt;.</font>
<br><font size=2 face="sans-serif">&nbsp; */</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">+#include &lt;config.h&gt;</font>
<br><font size=2 face="sans-serif">&nbsp;#include &lt;grub/err.h&gt;</font>
<br><font size=2 face="sans-serif">&nbsp;#include &lt;grub/elf.h&gt;</font>
<br><font size=2 face="sans-serif">&nbsp;#include &lt;grub/elfload.h&gt;</font>
<br><font size=2 face="sans-serif">@@ -28,20 +29,45 @@</font>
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
64-bit and 32-bit */ </font>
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
<br><font size=2 face="sans-serif">@@ -127,7 +153,16 @@ grub_elf_open (const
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
<br><font size=2 face="sans-serif">@@ -140,7 +175,15 @@ grub_elf_open (const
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
<br><font size=2 face="sans-serif">@@ -153,6 +196,16 @@ grub_elf_open (const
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
<br><font size=2 face="sans-serif">index 2e45449..aabfcdc 100644</font>
<br><font size=2 face="sans-serif">--- a/grub-core/kern/elfXX.c</font>
<br><font size=2 face="sans-serif">+++ b/grub-core/kern/elfXX.c</font>
<br><font size=2 face="sans-serif">@@ -154,3 +154,54 @@ grub_elfXX_load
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
<br><font size=2 face="sans-serif">+ /* </font>
<br><font size=2 face="sans-serif">+ &nbsp;* &nbsp;Swap bytes if the architecture
supports bi-endian kernels.</font>
<br><font size=2 face="sans-serif">+ &nbsp;* &nbsp;So far the only architecture
asking for it is powerpc. </font>
<br><font size=2 face="sans-serif">+ &nbsp;*/</font>
<br><font size=2 face="sans-serif">+</font>
<br><font size=2 face="sans-serif">+#ifdef __powerpc__</font>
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
<br><font size=2 face="sans-serif">+#endif</font>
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
<br>
<br>
<br>
<br><font size=1 color=#5f5f5f face="sans-serif">From: &nbsp; &nbsp; &nbsp;
&nbsp;</font><font size=1 face="sans-serif">Andrey Borzenkov &lt;arvidjaar@gmail.com&gt;</font>
<br><font size=1 color=#5f5f5f face="sans-serif">To: &nbsp; &nbsp; &nbsp;
&nbsp;</font><font size=1 face="sans-serif">The development of
GNU GRUB &lt;grub-devel@gnu.org&gt;, </font>
<br><font size=1 color=#5f5f5f face="sans-serif">Cc: &nbsp; &nbsp; &nbsp;
&nbsp;</font><font size=1 face="sans-serif">Tomohiro B Berry/Austin/IBM@IBMUS</font>
<br><font size=1 color=#5f5f5f face="sans-serif">Date: &nbsp; &nbsp; &nbsp;
&nbsp;</font><font size=1 face="sans-serif">01/13/2014 11:36 PM</font>
<br><font size=1 color=#5f5f5f face="sans-serif">Subject: &nbsp; &nbsp;
&nbsp; &nbsp;</font><font size=1 face="sans-serif">Re: [PATCH]
Adding Bi-Endian 32-bit and 64-bit Support to the Grub ELF Parser</font>
<br>
<hr noshade>
<br>
<br>
<br><tt><font size=2>On Tue, Jan 14, 2014 at 1:29 AM, Tomohiro B Berry
&lt;tbberry@us.ibm.com&gt; wrote:<br>
&gt; Hi Colin,<br>
&gt;<br>
&gt; After some testing, it seems that Grub is able to boot the kernel
just fine<br>
&gt; with an initrd with only these changes. &nbsp;The initrd is loaded
into memory<br>
&gt; while still in BE mode and it looks like the jump is handled in the<br>
&gt; firmware, so the address and size still have to be in big endian mode
(and<br>
&gt; in fact byte swapping them on the grub side breaks the boot process).
&nbsp;So it<br>
&gt; looks like the initrd will not be a problem in this case.<br>
&gt;<br>
<br>
it would still be good to explicitly restrict it to platforms known to<br>
support it.<br>
<br>
</font></tt>
<br>
--=_alternative 006CE3C186257C61_=--


