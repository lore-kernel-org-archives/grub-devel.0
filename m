Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E4pmH-0001Lj-5y
	for mharc-grub-devel@gnu.org; Mon, 15 Aug 2005 20:58:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E4pmD-0001Ix-9N
	for grub-devel@gnu.org; Mon, 15 Aug 2005 20:58:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E4pm9-0001Fw-C2
	for grub-devel@gnu.org; Mon, 15 Aug 2005 20:57:58 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E4pm8-00018G-8A
	for grub-devel@gnu.org; Mon, 15 Aug 2005 20:57:56 -0400
Received: from [66.163.179.108] (helo=web35314.mail.mud.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1E4ptN-0004jI-PC
	for grub-devel@gnu.org; Mon, 15 Aug 2005 21:05:26 -0400
Received: (qmail 17041 invoked by uid 60001); 16 Aug 2005 00:49:30 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=Message-ID:Received:Date:From:Subject:To:In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=UCn60lfM1W9auv2M1aD0PvLB/KbtPvGhtVQTONE31ehqaNV8rvFiDD94SuUZ0EnYhWYUpfrnWtGX+dcCkvVBrKhMzSZ2tW+lwPOYdAuHKRVL9WYpzMeijgreO7DAewqX+nVehljKYL/bEXwgHaU2r4QmuID/Uw7Sj3CuG/sFVis=
	; 
Message-ID: <20050816004930.17039.qmail@web35314.mail.mud.yahoo.com>
Received: from [84.53.202.16] by web35314.mail.mud.yahoo.com via HTTP;
	Mon, 15 Aug 2005 17:49:30 PDT
Date: Mon, 15 Aug 2005 17:49:30 -0700 (PDT)
From: Ruslan Nikolaev <nruslan_devel@yahoo.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <200508151029.21808.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-68441979-1124153370=:15415"
Content-Transfer-Encoding: 8bit
Subject: [PATCH] new (mmap support and x86_64 detection)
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
X-List-Received-Date: Tue, 16 Aug 2005 00:58:02 -0000

--0-68441979-1124153370=:15415
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 8bit

Hi!
 
OK, I rewrote the patch. Now it uses inline assembly and memory map function name was changed. I also add "ebx" to clobbered registers list because I have recently found that it also can be clobbered (it marked as "Reserverd" in documentation => it can be clobbered).
 
Is it good now? What do you think?
 
Ruslan.
 
ChangeLog:
 
2005-08-16  Ruslan Nikolaev  <nruslan_devel@yahoo.com>
 * loader/i386/pc/multiboot.c (grub_multiboot_mmap): New function.
 (grub_x86_64_cpu): Likewise.
 (grub_multiboot_load_elf64): Make sure that we have deal with x86_64 CPU.
 (grub_rescue_cmd_multiboot): Added mmap support.
 * include/grub/i386/pc/init.h: Function grub_get_mmap_entry is exportable now.

PATCH:
 
diff -urN old/grub-1.90/include/grub/i386/pc/init.h new/grub-1.90/include/grub/i386/pc/init.h
--- old/grub-1.90/include/grub/i386/pc/init.h 2005-01-31 21:40:25.000000000 +0000
+++ new/grub-1.90/include/grub/i386/pc/init.h 2005-08-16 03:58:23.000000000 +0000
@@ -48,7 +48,7 @@
 
 /* Get a memory map entry. Return next continuation value. Zero means
    the end.  */
-grub_uint32_t grub_get_mmap_entry (struct grub_machine_mmap_entry *entry,
+grub_uint32_t EXPORT_FUNC (grub_get_mmap_entry) (struct grub_machine_mmap_entry *entry,
        grub_uint32_t cont);
 
 /* Turn on/off Gate A20.  */
diff -urN old/grub-1.90/loader/i386/pc/multiboot.c new/grub-1.90/loader/i386/pc/multiboot.c
--- old/grub-1.90/loader/i386/pc/multiboot.c 2005-07-31 15:56:54.000000000 +0000
+++ new/grub-1.90/loader/i386/pc/multiboot.c 2005-08-16 04:22:35.939871456 +0000
@@ -25,7 +25,6 @@
  *  - a.out support
  *  - boot device
  *  - symbol table
- *  - memory map
  *  - drives table
  *  - ROM configuration table
  *  - APM table
@@ -35,6 +34,7 @@
 #include <grub/machine/loader.h>
 #include <grub/machine/multiboot.h>
 #include <grub/machine/init.h>
+#include <grub/machine/memory.h>
 #include <grub/elf.h>
 #include <grub/file.h>
 #include <grub/err.h>
@@ -81,6 +81,42 @@
   return GRUB_ERR_NONE;
 }
 
+/* Detect x86_64 CPU */
+static __inline__ int grub_x86_64_cpu (void)
+{
+  int res;
+
+  __asm__ __volatile__ (
+    "pushf;"                    /* Save EFLAGS */
+    "pushf;"
+    "popl %%eax;"
+    "xorl $0x200000, %%eax;"    /* Change ID(21) bit */
+    "pushl %%eax;"
+    "popf;"
+    "pushf;"
+    "popl %%edx;"
+    "popf;"                     /* Restore EFLAGS */
+    "xorl %%edx, %%edx;"
+    "jnz 1f;"
+    "movl $0x80000000, %%eax;"  /* Any function > 0x80000000? */
+    "cpuid;"
+    "cmpl $0x80000000, %%eax;"
+    "jbe 1f;"
+    "movl $0x80000001, %%eax;"  /* Does CPU supports long mode? */
+    "cpuid;"
+    "xorl %%eax, %%eax;"
+    "btl $29, %%edx;"
+    "jc 2f;"
+    "1: movl $0xFFFFFFFF, %%eax;"
+    "2:"
+    : "=a" (res)
+    :
+    : "%ebx", "%ecx", "%edx"
+  );
+
+  return res;
+}
+
 /* Check if BUFFER contains ELF32.  */
 static int
 grub_multiboot_is_elf32 (void *buffer)
@@ -172,6 +208,10 @@
       || ehdr->e_machine != EM_X86_64)
     return grub_error(GRUB_ERR_UNKNOWN_OS, "no valid ELF header found");
 
+  /* First we must ensure that we have deal with x86_64 processor */
+  if (grub_x86_64_cpu () < 0)
+    return grub_error (GRUB_ERR_UNKNOWN_OS, "you have a pure x86 system but the kernel requires x86_64 one");
+
   if (ehdr->e_type != ET_EXEC)
     return grub_error (GRUB_ERR_UNKNOWN_OS, "invalid ELF file type");
 
@@ -233,11 +273,77 @@
   return grub_error (GRUB_ERR_UNKNOWN_OS, "unknown ELF class");
 }
 
+/* Get memory map */
+static grub_err_t
+grub_multiboot_get_memmap(void **mmap_addr, grub_uint32_t *mmap_length)
+{
+  char *addr, *old_addr;
+  grub_size_t buf_size = 4096;
+  grub_uint32_t length = 0;
+  grub_uint32_t cont, entry_size;
+  struct grub_machine_mmap_entry *mmap_entry
+    = (struct grub_machine_mmap_entry *) GRUB_MEMORY_MACHINE_SCRATCH_ADDR;
+
+  /* Check if grub_get_mmap_entry works. */
+  cont = grub_get_mmap_entry (mmap_entry, 0);
+  if (mmap_entry->size)
+    {
+ /* Allocate buffer for memory map */
+ addr = grub_malloc (4096);
+ if (! addr)
+   return grub_errno;
+
+      do
+      {
+ entry_size = mmap_entry->size + sizeof(mmap_entry->size);
+ /* If buffer is small then reallocate it */
+ if (length + entry_size > buf_size)
+         {
+     buf_size += 4096;
+        old_addr = addr;
+        addr = grub_realloc(old_addr, buf_size);
+        if (! addr)
+          goto mem_out;
+   }
+
+ grub_memcpy (addr + length, mmap_entry, entry_size);
+ length += entry_size;
+
+ if (! cont)
+   break;
+
+        /* Get next entry */
+        cont = grub_get_mmap_entry (mmap_entry, cont);
+      } while (mmap_entry->size);
+
+ /* Truncate buffer to apropriate size */
+ old_addr = addr;
+ addr = grub_realloc (old_addr, length);
+ if (! addr)
+   {
+     mem_out:
+     grub_free(old_addr);
+     return grub_errno;
+      }
+
+      *mmap_addr = addr;
+      *mmap_length = length;
+    }
+  else
+    {
+      *mmap_addr = 0;
+      *mmap_length = 0;
+    }
+
+  return GRUB_ERR_NONE;
+}
+
 void
 grub_rescue_cmd_multiboot (int argc, char *argv[])
 {
   grub_file_t file = 0;
   char buffer[GRUB_MB_SEARCH], *cmdline = 0, *p;
+  void *mmap_addr = 0;
   struct grub_multiboot_header *header;
   grub_ssize_t len;
   int i;
@@ -297,12 +403,27 @@
   if (! mbi)
     goto fail;
 
-  mbi->flags = GRUB_MB_INFO_MEMORY;
+  mbi->flags = 0;
+
+  if (header->flags & GRUB_MB_MEMORY_INFO)
+    {
+
+  mbi->flags |= GRUB_MB_INFO_MEMORY;
 
   /* Convert from bytes to kilobytes.  */
   mbi->mem_lower = grub_lower_mem / 1024;
   mbi->mem_upper = grub_upper_mem / 1024;
 
+  /* Get memory map */
+  if (grub_multiboot_get_memmap (&mmap_addr, &mbi->mmap_length) != GRUB_ERR_NONE)
+    goto fail;
+
+  mbi->mmap_addr = (grub_uint32_t) mmap_addr;
+  if (mmap_addr)
+    mbi->flags |= GRUB_MB_INFO_MEM_MAP;
+
+    }
+
   for (i = 0, len = 0; i < argc; i++)
     len += grub_strlen (argv[i]) + 1;
   
@@ -334,6 +455,7 @@
   if (grub_errno != GRUB_ERR_NONE)
     {
       grub_free (cmdline);
+      grub_free (mmap_addr);
       grub_free (mbi);
       grub_dl_unref (my_mod);
     }
 

__________________________________________________
Do You Yahoo!?
Tired of spam?  Yahoo! Mail has the best spam protection around 
http://mail.yahoo.com 
--0-68441979-1124153370=:15415
Content-Type: text/html; charset=iso-8859-1
Content-Transfer-Encoding: 8bit

<DIV>Hi!</DIV>
<DIV>&nbsp;</DIV>
<DIV>OK, I rewrote the patch. Now it uses inline assembly and memory map function name was changed. I also add "ebx" to clobbered registers list because I have&nbsp;recently found that it also can be clobbered (it marked as "Reserverd"&nbsp;in documentation&nbsp;=&gt; it can be clobbered).</DIV>
<DIV>&nbsp;</DIV>
<DIV>Is it good now? What do you think?</DIV>
<DIV>&nbsp;</DIV>
<DIV>Ruslan.</DIV>
<DIV>&nbsp;</DIV>
<DIV>ChangeLog:</DIV>
<DIV>&nbsp;</DIV>
<DIV>2005-08-16&nbsp; Ruslan Nikolaev&nbsp; &lt;<A href="mailto:nruslan_devel@yahoo.com">nruslan_devel@yahoo.com</A>&gt;</DIV>
<DIV>&nbsp;* loader/i386/pc/multiboot.c (grub_multiboot_mmap): New function.</DIV>
<DIV>&nbsp;(grub_x86_64_cpu): Likewise.<BR>&nbsp;(grub_multiboot_load_elf64): Make sure that we have deal with x86_64 CPU.<BR>&nbsp;(grub_rescue_cmd_multiboot): Added mmap support.</DIV>
<DIV>&nbsp;* include/grub/i386/pc/init.h: Function grub_get_mmap_entry is exportable now.<BR></DIV>
<DIV>PATCH:</DIV>
<DIV>&nbsp;</DIV>
<DIV>diff -urN old/grub-1.90/include/grub/i386/pc/init.h new/grub-1.90/include/grub/i386/pc/init.h<BR>--- old/grub-1.90/include/grub/i386/pc/init.h&nbsp;2005-01-31 21:40:25.000000000 +0000<BR>+++ new/grub-1.90/include/grub/i386/pc/init.h&nbsp;2005-08-16 03:58:23.000000000 +0000<BR>@@ -48,7 +48,7 @@<BR>&nbsp;<BR>&nbsp;/* Get a memory map entry. Return next continuation value. Zero means<BR>&nbsp;&nbsp;&nbsp; the end.&nbsp; */<BR>-grub_uint32_t grub_get_mmap_entry (struct grub_machine_mmap_entry *entry,<BR>+grub_uint32_t EXPORT_FUNC (grub_get_mmap_entry) (struct grub_machine_mmap_entry *entry,<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; grub_uint32_t cont);<BR>&nbsp;<BR>&nbsp;/* Turn on/off Gate A20.&nbsp; */<BR>diff -urN old/grub-1.90/loader/i386/pc/multiboot.c new/grub-1.90/loader/i386/pc/multiboot.c<BR>--- old/grub-1.90/loader/i386/pc/multiboot.c&nbsp;2005-07-31 15:56:54.000000000 +0000<BR>+++ new/grub-1.90/loader/i386/pc/multiboot.c&nbsp;2005-08-16 04:22:35.939871456 +0000<BR>@@
 -25,7 +25,6 @@<BR>&nbsp; *&nbsp; - a.out support<BR>&nbsp; *&nbsp; - boot device<BR>&nbsp; *&nbsp; - symbol table<BR>- *&nbsp; - memory map<BR>&nbsp; *&nbsp; - drives table<BR>&nbsp; *&nbsp; - ROM configuration table<BR>&nbsp; *&nbsp; - APM table<BR>@@ -35,6 +34,7 @@<BR>&nbsp;#include &lt;grub/machine/loader.h&gt;<BR>&nbsp;#include &lt;grub/machine/multiboot.h&gt;<BR>&nbsp;#include &lt;grub/machine/init.h&gt;<BR>+#include &lt;grub/machine/memory.h&gt;<BR>&nbsp;#include &lt;grub/elf.h&gt;<BR>&nbsp;#include &lt;grub/file.h&gt;<BR>&nbsp;#include &lt;grub/err.h&gt;<BR>@@ -81,6 +81,42 @@<BR>&nbsp;&nbsp; return GRUB_ERR_NONE;<BR>&nbsp;}<BR>&nbsp;<BR>+/* Detect x86_64 CPU */<BR>+static __inline__ int grub_x86_64_cpu (void)<BR>+{<BR>+&nbsp; int res;<BR>+<BR>+&nbsp; __asm__ __volatile__ (<BR>+&nbsp;&nbsp;&nbsp; "pushf;"&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; /* Save EFLAGS */<BR>+&nbsp;&nbsp;&nbsp;
 "pushf;"<BR>+&nbsp;&nbsp;&nbsp; "popl %%eax;"<BR>+&nbsp;&nbsp;&nbsp; "xorl $0x200000, %%eax;"&nbsp;&nbsp;&nbsp; /* Change ID(21) bit */<BR>+&nbsp;&nbsp;&nbsp; "pushl %%eax;"<BR>+&nbsp;&nbsp;&nbsp; "popf;"<BR>+&nbsp;&nbsp;&nbsp; "pushf;"<BR>+&nbsp;&nbsp;&nbsp; "popl %%edx;"<BR>+&nbsp;&nbsp;&nbsp; "popf;"&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; /* Restore EFLAGS */<BR>+&nbsp;&nbsp;&nbsp; "xorl %%edx, %%edx;"<BR>+&nbsp;&nbsp;&nbsp; "jnz 1f;"<BR>+&nbsp;&nbsp;&nbsp; "movl $0x80000000, %%eax;"&nbsp; /* Any function &gt; 0x80000000? */<BR>+&nbsp;&nbsp;&nbsp; "cpuid;"<BR>+&nbsp;&nbsp;&nbsp; "cmpl $0x80000000, %%eax;"<BR>+&nbsp;&nbsp;&nbsp; "jbe 1f;"<BR>+&nbsp;&nbsp;&nbsp; "movl $0x80000001, %%eax;"&nbsp; /* Does CPU supports long mode? */<BR>+&nbsp;&nbsp;&nbsp; "cpuid;"<BR>+&nbsp;&nbsp;&nbsp; "xorl %%eax, %%eax;"<BR>+&nbsp;&nbsp;&nbsp; "btl $29, %%edx;"<BR>+&nbsp;&nbsp;&nbsp; "jc 2f;"<BR>+&nbsp;&nbsp;&nbsp; "1:
 movl $0xFFFFFFFF, %%eax;"<BR>+&nbsp;&nbsp;&nbsp; "2:"<BR>+&nbsp;&nbsp;&nbsp; : "=a" (res)<BR>+&nbsp;&nbsp;&nbsp; :<BR>+&nbsp;&nbsp;&nbsp; : "%ebx", "%ecx", "%edx"<BR>+&nbsp; );<BR>+<BR>+&nbsp; return res;<BR>+}<BR>+<BR>&nbsp;/* Check if BUFFER contains ELF32.&nbsp; */<BR>&nbsp;static int<BR>&nbsp;grub_multiboot_is_elf32 (void *buffer)<BR>@@ -172,6 +208,10 @@<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; || ehdr-&gt;e_machine != EM_X86_64)<BR>&nbsp;&nbsp;&nbsp;&nbsp; return grub_error(GRUB_ERR_UNKNOWN_OS, "no valid ELF header found");<BR>&nbsp;<BR>+&nbsp; /* First we must ensure that we have deal with x86_64 processor */<BR>+&nbsp; if (grub_x86_64_cpu () &lt; 0)<BR>+&nbsp;&nbsp;&nbsp; return grub_error (GRUB_ERR_UNKNOWN_OS, "you have a pure x86 system but the kernel requires x86_64 one");<BR>+<BR>&nbsp;&nbsp; if (ehdr-&gt;e_type != ET_EXEC)<BR>&nbsp;&nbsp;&nbsp;&nbsp; return grub_error (GRUB_ERR_UNKNOWN_OS, "invalid ELF file type");<BR>&nbsp;<BR>@@ -233,11 +273,77 @@<BR>&nbsp;&nbsp; return
 grub_error (GRUB_ERR_UNKNOWN_OS, "unknown ELF class");<BR>&nbsp;}<BR>&nbsp;<BR>+/* Get memory map */<BR>+static grub_err_t<BR>+grub_multiboot_get_memmap(void **mmap_addr, grub_uint32_t *mmap_length)<BR>+{<BR>+&nbsp; char *addr, *old_addr;<BR>+&nbsp; grub_size_t buf_size = 4096;<BR>+&nbsp; grub_uint32_t length = 0;<BR>+&nbsp; grub_uint32_t cont, entry_size;<BR>+&nbsp; struct grub_machine_mmap_entry *mmap_entry<BR>+&nbsp;&nbsp;&nbsp; = (struct grub_machine_mmap_entry *) GRUB_MEMORY_MACHINE_SCRATCH_ADDR;<BR>+<BR>+&nbsp; /* Check if grub_get_mmap_entry works. */<BR>+&nbsp; cont = grub_get_mmap_entry (mmap_entry, 0);<BR>+&nbsp; if (mmap_entry-&gt;size)<BR>+&nbsp;&nbsp;&nbsp; {<BR>+&nbsp;/* Allocate buffer for memory map */<BR>+&nbsp;addr = grub_malloc (4096);<BR>+&nbsp;if (! addr)<BR>+&nbsp;&nbsp; return grub_errno;<BR>+<BR>+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; do<BR>+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; {<BR>+&nbsp;entry_size = mmap_entry-&gt;size + sizeof(mmap_entry-&gt;size);<BR>+&nbsp;/* If
 buffer is small then reallocate it */<BR>+&nbsp;if (length + entry_size &gt; buf_size)<BR>+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; {<BR>+&nbsp;&nbsp;&nbsp;&nbsp; buf_size += 4096;<BR>+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; old_addr = addr;<BR>+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; addr = grub_realloc(old_addr, buf_size);<BR>+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (! addr)<BR>+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; goto mem_out;<BR>+&nbsp;&nbsp; }<BR>+<BR>+&nbsp;grub_memcpy (addr + length, mmap_entry, entry_size);<BR>+&nbsp;length += entry_size;<BR>+<BR>+&nbsp;if (! cont)<BR>+&nbsp;&nbsp; break;<BR>+<BR>+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; /* Get next entry */<BR>+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; cont = grub_get_mmap_entry (mmap_entry, cont);<BR>+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; } while (mmap_entry-&gt;size);<BR>+<BR>+&nbsp;/* Truncate buffer to apropriate size */<BR>+&nbsp;old_addr = addr;<BR>+&nbsp;addr = grub_realloc
 (old_addr, length);<BR>+&nbsp;if (! addr)<BR>+&nbsp;&nbsp; {<BR>+&nbsp;&nbsp;&nbsp;&nbsp; mem_out:<BR>+&nbsp;&nbsp;&nbsp;&nbsp; grub_free(old_addr);<BR>+&nbsp;&nbsp;&nbsp;&nbsp; return grub_errno;<BR>+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<BR>+<BR>+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; *mmap_addr = addr;<BR>+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; *mmap_length = length;<BR>+&nbsp;&nbsp;&nbsp; }<BR>+&nbsp; else<BR>+&nbsp;&nbsp;&nbsp; {<BR>+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; *mmap_addr = 0;<BR>+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; *mmap_length = 0;<BR>+&nbsp;&nbsp;&nbsp; }<BR>+<BR>+&nbsp; return GRUB_ERR_NONE;<BR>+}<BR>+<BR>&nbsp;void<BR>&nbsp;grub_rescue_cmd_multiboot (int argc, char *argv[])<BR>&nbsp;{<BR>&nbsp;&nbsp; grub_file_t file = 0;<BR>&nbsp;&nbsp; char buffer[GRUB_MB_SEARCH], *cmdline = 0, *p;<BR>+&nbsp; void *mmap_addr = 0;<BR>&nbsp;&nbsp; struct grub_multiboot_header *header;<BR>&nbsp;&nbsp; grub_ssize_t len;<BR>&nbsp;&nbsp; int i;<BR>@@ -297,12 +403,27 @@<BR>&nbsp;&nbsp; if (!
 mbi)<BR>&nbsp;&nbsp;&nbsp;&nbsp; goto fail;<BR>&nbsp;<BR>-&nbsp; mbi-&gt;flags = GRUB_MB_INFO_MEMORY;<BR>+&nbsp; mbi-&gt;flags = 0;<BR>+<BR>+&nbsp; if (header-&gt;flags &amp; GRUB_MB_MEMORY_INFO)<BR>+&nbsp;&nbsp;&nbsp; {<BR>+<BR>+&nbsp; mbi-&gt;flags |= GRUB_MB_INFO_MEMORY;<BR>&nbsp;<BR>&nbsp;&nbsp; /* Convert from bytes to kilobytes.&nbsp; */<BR>&nbsp;&nbsp; mbi-&gt;mem_lower = grub_lower_mem / 1024;<BR>&nbsp;&nbsp; mbi-&gt;mem_upper = grub_upper_mem / 1024;<BR>&nbsp;<BR>+&nbsp; /* Get memory map */<BR>+&nbsp; if (grub_multiboot_get_memmap (&amp;mmap_addr, &amp;mbi-&gt;mmap_length) != GRUB_ERR_NONE)<BR>+&nbsp;&nbsp;&nbsp; goto fail;<BR>+<BR>+&nbsp; mbi-&gt;mmap_addr = (grub_uint32_t) mmap_addr;<BR>+&nbsp; if (mmap_addr)<BR>+&nbsp;&nbsp;&nbsp; mbi-&gt;flags |= GRUB_MB_INFO_MEM_MAP;<BR>+<BR>+&nbsp;&nbsp;&nbsp; }<BR>+<BR>&nbsp;&nbsp; for (i = 0, len = 0; i &lt; argc; i++)<BR>&nbsp;&nbsp;&nbsp;&nbsp; len += grub_strlen (argv[i]) + 1;<BR>&nbsp;&nbsp; <BR>@@ -334,6 +455,7
 @@<BR>&nbsp;&nbsp; if (grub_errno != GRUB_ERR_NONE)<BR>&nbsp;&nbsp;&nbsp;&nbsp; {<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; grub_free (cmdline);<BR>+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; grub_free (mmap_addr);<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; grub_free (mbi);<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; grub_dl_unref (my_mod);<BR>&nbsp;&nbsp;&nbsp;&nbsp; }</DIV>
<DIV>&nbsp;</DIV><p>__________________________________________________<br>Do You Yahoo!?<br>Tired of spam?  Yahoo! Mail has the best spam protection around <br>http://mail.yahoo.com 
--0-68441979-1124153370=:15415--


