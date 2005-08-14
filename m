Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E47Ma-0004yu-DH
	for mharc-grub-devel@gnu.org; Sat, 13 Aug 2005 21:32:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E47MS-0004uw-11
	for grub-devel@gnu.org; Sat, 13 Aug 2005 21:32:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E47MN-0004q5-7I
	for grub-devel@gnu.org; Sat, 13 Aug 2005 21:32:24 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E47ML-0004oq-M8
	for grub-devel@gnu.org; Sat, 13 Aug 2005 21:32:21 -0400
Received: from [66.163.179.103] (helo=web35309.mail.mud.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1E47WA-0000XK-Ep
	for grub-devel@gnu.org; Sat, 13 Aug 2005 21:42:30 -0400
Received: (qmail 5400 invoked by uid 60001); 14 Aug 2005 01:27:03 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=Message-ID:Received:Date:From:Subject:To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=T/35wasUgd7a/lI+xCmmAIuZQ/kCuryvSK28DM35Lmhlxc2lX7NFORK7XtLD+2ypFqdYON4ctmw1GJ6+j5U3z+kwG9usknj6YnWSKt19aKNSd1+9y60lsEg6XYiQka1rETXICqjvs/rKlWs2eSOJ0FV6LP00D/6sUnYagZAy46E=
	; 
Message-ID: <20050814012703.5398.qmail@web35309.mail.mud.yahoo.com>
Received: from [84.53.202.16] by web35309.mail.mud.yahoo.com via HTTP;
	Sat, 13 Aug 2005 18:27:03 PDT
Date: Sat, 13 Aug 2005 18:27:03 -0700 (PDT)
From: Ruslan Nikolaev <nruslan_devel@yahoo.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-1665053425-1123982823=:5206"
Content-Transfer-Encoding: 8bit
Subject: [PATCH] mmap support and x86_64 CPU detection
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
X-List-Received-Date: Sun, 14 Aug 2005 01:32:31 -0000

--0-1665053425-1123982823=:5206
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 8bit


Hi!

I made a patch. Now you can use MMAP for multiboot and also during loading ELF64 (x86_64) check for x86_64 performs. I've tested it with gnu sample from multiboot.html.

You can say that it will be better to have separte cpuid feauture detection function, but please note that some 486 processor needs kludge code for CPUID detection while it always works for x86_64. Briefly: some 486 processor actually has CPUID but this code says that they don't (they need kludge code for detection). => In that case I think that it is clear to have CPUID detection within grub_x86_64_cpu function :)

P.S. It seems that grub_disk_read works (at least for grub-1.90 version) works incorrectly when you specify 0 as read data size. It returns something strange. This bug for both ext2 and dos. I've found this bug when tried to load multiboot file (it fails in one place). I comment readed data size checking (just for testing my patch).

ChangeLog:

ChangeLog:

2005-08-13  Ruslan Nikolaev  <nruslan_devel@yahoo.com>

 * kern/i386/pc/startup.S (grub_x86_64_cpu): New function.

 * loader/i386/pc/multiboot.c (grub_multiboot_mmap): New function.
 (grub_load_elf64): Make sure that we have deal with x86_64 CPU.
 (grub_rescue_cmd_multiboot): Added mmap support.

 * include/grub/i386/pc/init.h: Function grub_get_mmap_entry is exportable now.

 * include/grub/i386/pc/loader.h: Added prototype for grub_x86_64_cpu.


 

PATCH:

diff -urN old/include/grub/i386/pc/init.h new/include/grub/i386/pc/init.h
--- old/include/grub/i386/pc/init.h 2005-01-31 21:40:25.000000000 +0000
+++ new/include/grub/i386/pc/init.h 2005-08-13 22:35:59.000000000 +0000
@@ -48,7 +48,7 @@
 
 /* Get a memory map entry. Return next continuation value. Zero means
    the end.  */
-grub_uint32_t grub_get_mmap_entry (struct grub_machine_mmap_entry *entry,
+grub_uint32_t EXPORT_FUNC (grub_get_mmap_entry) (struct grub_machine_mmap_entry *entry,
        grub_uint32_t cont);
 
 /* Turn on/off Gate A20.  */
diff -urN old/include/grub/i386/pc/loader.h new/include/grub/i386/pc/loader.h
--- old/include/grub/i386/pc/loader.h 2004-09-12 12:20:52.000000000 +0000
+++ new/include/grub/i386/pc/loader.h 2005-08-13 14:55:23.000000000 +0000
@@ -38,6 +38,7 @@
 void EXPORT_FUNC(grub_multiboot_real_boot) (grub_addr_t entry, 
          struct grub_multiboot_info *mbi) 
      __attribute__ ((noreturn));
+int EXPORT_FUNC(grub_x86_64_cpu) (void);
 
 /* It is necessary to export these functions, because normal mode commands
    reuse rescue mode commands.  */
diff -urN old/kern/i386/pc/startup.S new/kern/i386/pc/startup.S
--- old/kern/i386/pc/startup.S 2005-08-06 15:40:00.000000000 +0000
+++ new/kern/i386/pc/startup.S 2005-08-13 22:50:34.000000000 +0000
@@ -1684,3 +1684,32 @@
  popl %ebx
  popl %ebp
  ret
+
+/*
+ * int grub_x86_64_cpu (void)
+ */
+FUNCTION(grub_x86_64_cpu)
+ pushf      /* Save EFLAGS */
+ pushf
+ popl %eax
+ xorl $0x200000, %eax  /* Change ID(21) bit */
+ pushl %eax
+ popf
+ pushf
+ popl %edx
+ popf      /* Restore EFLAGS */
+ xorl %edx, %eax
+ jnz  1f
+ movl $0x80000000, %eax /* Does CPU supports any function > 0x80000000? */
+ cpuid
+ cmpl $0x80000000, %eax
+ jbe  1f
+ movl $0x80000001, %eax /* Does CPU supports long mode? */
+ cpuid
+ xorl %eax, %eax
+ btl  $29, %edx
+ jc  2f
+1:
+ movl $0xFFFFFFFF, %eax
+2:
+ ret
diff -urN old/loader/i386/pc/multiboot.c new/loader/i386/pc/multiboot.c
--- old/loader/i386/pc/multiboot.c 2005-07-31 15:56:54.000000000 +0000
+++ new/loader/i386/pc/multiboot.c 2005-08-14 04:44:32.282230288 +0000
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
@@ -172,6 +172,10 @@
       || ehdr->e_machine != EM_X86_64)
     return grub_error(GRUB_ERR_UNKNOWN_OS, "no valid ELF header found");
 
+  /* First we must ensure that we have deal with x86_64 processor */
+  if (grub_x86_64_cpu () < 0)
+    return grub_error (GRUB_ERR_UNKNOWN_OS, "you have a pure x86 system but the kernel requires x86_64 one");
+
   if (ehdr->e_type != ET_EXEC)
     return grub_error (GRUB_ERR_UNKNOWN_OS, "invalid ELF file type");
 
@@ -233,11 +237,77 @@
   return grub_error (GRUB_ERR_UNKNOWN_OS, "unknown ELF class");
 }
 
+/* Get MMAP */
+static grub_err_t
+grub_multiboot_mmap(void **mmap_addr, grub_uint32_t *mmap_length)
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
+ /* Allocate buffer for mmap */
+ addr = grub_malloc (4096);
+ if (! addr)
+   return grub_errno;
+
+    do
+   {
+ entry_size = mmap_entry->size + sizeof(mmap_entry->size);
+ /* If buffer is small then reallocate it */
+ if (length + entry_size > buf_size)
+      {
+     buf_size += 4096;
+        old_addr = addr;
+        addr = grub_realloc(old_addr, buf_size);
+        if (! addr)
+    goto mem_out;
+   }
+
+ grub_memcpy (addr + length, mmap_entry, entry_size);
+ length += entry_size;
+
+ if (! cont)
+   break;
+
+    /* Get next entry */
+ cont = grub_get_mmap_entry (mmap_entry, cont);
+   } while (mmap_entry->size);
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
+ *mmap_addr = addr;
+ *mmap_length = length;
+ }
+  else
+    {
+    *mmap_addr = 0;
+    *mmap_length = 0;
+ }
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
@@ -297,12 +367,27 @@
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
 
+  /* Get MMAP */
+  if (grub_multiboot_mmap (&mmap_addr, &mbi->mmap_length) != GRUB_ERR_NONE)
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
   
@@ -334,6 +419,7 @@
   if (grub_errno != GRUB_ERR_NONE)
     {
       grub_free (cmdline);
+   grub_free (mmap_addr);
       grub_free (mbi);
       grub_dl_unref (my_mod);
     }


__________________________________________________
Do You Yahoo!?
Tired of spam?  Yahoo! Mail has the best spam protection around 
http://mail.yahoo.com 
--0-1665053425-1123982823=:5206
Content-Type: text/html; charset=iso-8859-1
Content-Transfer-Encoding: 8bit

<P>Hi!</P>
<P>I made a patch. Now you can use MMAP for multiboot and also during loading ELF64 (x86_64) check for x86_64 performs. I've tested it with gnu sample from multiboot.html.</P>
<P>You can say that it will be better to have&nbsp;separte cpuid feauture detection function, but please note that some 486 processor needs kludge code for CPUID detection while it always works for x86_64. Briefly: some 486 processor actually has CPUID but this code says that they don't (they need kludge code for detection). =&gt; In that case I think that it is clear to have CPUID detection within grub_x86_64_cpu function :)</P>
<P>P.S. It seems that grub_disk_read works (at least for grub-1.90 version) works incorrectly when you specify 0 as read data size. It returns something strange. This bug for both ext2 and dos. I've found this bug when tried to load multiboot file (it fails in one place). I comment readed data size checking (just for testing my patch).</P>
<P>ChangeLog:</P>
<P>ChangeLog:</P>
<P>2005-08-13&nbsp; Ruslan Nikolaev&nbsp; &lt;<A href="mailto:nruslan_devel@yahoo.com">nruslan_devel@yahoo.com</A>&gt;</P>
<P>&nbsp;* kern/i386/pc/startup.S (grub_x86_64_cpu): New function.</P>
<P>&nbsp;* loader/i386/pc/multiboot.c (grub_multiboot_mmap): New function.<BR>&nbsp;(grub_load_elf64): Make sure that we have deal with x86_64 CPU.<BR>&nbsp;(grub_rescue_cmd_multiboot): Added mmap support.</P>
<P>&nbsp;* include/grub/i386/pc/init.h: Function grub_get_mmap_entry is exportable now.</P>
<P>&nbsp;* include/grub/i386/pc/loader.h: Added prototype for grub_x86_64_cpu.<BR></P>
<P>&nbsp;</P>
<P>PATCH:</P>
<P>diff -urN old/include/grub/i386/pc/init.h new/include/grub/i386/pc/init.h<BR>--- old/include/grub/i386/pc/init.h&nbsp;2005-01-31 21:40:25.000000000 +0000<BR>+++ new/include/grub/i386/pc/init.h&nbsp;2005-08-13 22:35:59.000000000 +0000<BR>@@ -48,7 +48,7 @@<BR>&nbsp;<BR>&nbsp;/* Get a memory map entry. Return next continuation value. Zero means<BR>&nbsp;&nbsp;&nbsp; the end.&nbsp; */<BR>-grub_uint32_t grub_get_mmap_entry (struct grub_machine_mmap_entry *entry,<BR>+grub_uint32_t EXPORT_FUNC (grub_get_mmap_entry) (struct grub_machine_mmap_entry *entry,<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; grub_uint32_t cont);<BR>&nbsp;<BR>&nbsp;/* Turn on/off Gate A20.&nbsp; */<BR>diff -urN old/include/grub/i386/pc/loader.h new/include/grub/i386/pc/loader.h<BR>--- old/include/grub/i386/pc/loader.h&nbsp;2004-09-12 12:20:52.000000000 +0000<BR>+++ new/include/grub/i386/pc/loader.h&nbsp;2005-08-13 14:55:23.000000000 +0000<BR>@@ -38,6 +38,7 @@<BR>&nbsp;void EXPORT_FUNC(grub_multiboot_real_boot)
 (grub_addr_t entry, <BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; struct grub_multiboot_info *mbi) <BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; __attribute__ ((noreturn));<BR>+int EXPORT_FUNC(grub_x86_64_cpu) (void);<BR>&nbsp;<BR>&nbsp;/* It is necessary to export these functions, because normal mode commands<BR>&nbsp;&nbsp;&nbsp; reuse rescue mode commands.&nbsp; */<BR>diff -urN old/kern/i386/pc/startup.S new/kern/i386/pc/startup.S<BR>--- old/kern/i386/pc/startup.S&nbsp;2005-08-06 15:40:00.000000000 +0000<BR>+++ new/kern/i386/pc/startup.S&nbsp;2005-08-13 22:50:34.000000000 +0000<BR>@@ -1684,3 +1684,32 @@<BR>&nbsp;&nbsp;popl&nbsp;%ebx<BR>&nbsp;&nbsp;popl&nbsp;%ebp<BR>&nbsp;&nbsp;ret<BR>+<BR>+/*<BR>+ * int grub_x86_64_cpu (void)<BR>+ */<BR>+FUNCTION(grub_x86_64_cpu)<BR>+&nbsp;pushf&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;/* Save EFLAGS */<BR>+&nbsp;pushf<BR>+&nbsp;popl&nbsp;%eax<BR>+&nbsp;xorl&nbsp;$0x200000, %eax&nbsp;&nbsp;/* Change ID(21) bit
 */<BR>+&nbsp;pushl&nbsp;%eax<BR>+&nbsp;popf<BR>+&nbsp;pushf<BR>+&nbsp;popl&nbsp;%edx<BR>+&nbsp;popf&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;/* Restore EFLAGS */<BR>+&nbsp;xorl&nbsp;%edx, %eax<BR>+&nbsp;jnz&nbsp;&nbsp;1f<BR>+&nbsp;movl&nbsp;$0x80000000, %eax&nbsp;/* Does CPU supports any function &gt; 0x80000000? */<BR>+&nbsp;cpuid<BR>+&nbsp;cmpl&nbsp;$0x80000000, %eax<BR>+&nbsp;jbe&nbsp;&nbsp;1f<BR>+&nbsp;movl&nbsp;$0x80000001, %eax&nbsp;/* Does CPU supports long mode? */<BR>+&nbsp;cpuid<BR>+&nbsp;xorl&nbsp;%eax, %eax<BR>+&nbsp;btl&nbsp;&nbsp;$29, %edx<BR>+&nbsp;jc&nbsp;&nbsp;2f<BR>+1:<BR>+&nbsp;movl&nbsp;$0xFFFFFFFF, %eax<BR>+2:<BR>+&nbsp;ret<BR>diff -urN old/loader/i386/pc/multiboot.c new/loader/i386/pc/multiboot.c<BR>--- old/loader/i386/pc/multiboot.c&nbsp;2005-07-31 15:56:54.000000000 +0000<BR>+++ new/loader/i386/pc/multiboot.c&nbsp;2005-08-14 04:44:32.282230288 +0000<BR>@@ -25,7 +25,6 @@<BR>&nbsp; *&nbsp; - a.out support<BR>&nbsp; *&nbsp; - boot device<BR>&nbsp; *&nbsp; - symbol
 table<BR>- *&nbsp; - memory map<BR>&nbsp; *&nbsp; - drives table<BR>&nbsp; *&nbsp; - ROM configuration table<BR>&nbsp; *&nbsp; - APM table<BR>@@ -35,6 +34,7 @@<BR>&nbsp;#include &lt;grub/machine/loader.h&gt;<BR>&nbsp;#include &lt;grub/machine/multiboot.h&gt;<BR>&nbsp;#include &lt;grub/machine/init.h&gt;<BR>+#include &lt;grub/machine/memory.h&gt;<BR>&nbsp;#include &lt;grub/elf.h&gt;<BR>&nbsp;#include &lt;grub/file.h&gt;<BR>&nbsp;#include &lt;grub/err.h&gt;<BR>@@ -172,6 +172,10 @@<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; || ehdr-&gt;e_machine != EM_X86_64)<BR>&nbsp;&nbsp;&nbsp;&nbsp; return grub_error(GRUB_ERR_UNKNOWN_OS, "no valid ELF header found");<BR>&nbsp;<BR>+&nbsp; /* First we must ensure that we have deal with x86_64 processor */<BR>+&nbsp; if (grub_x86_64_cpu () &lt; 0)<BR>+&nbsp;&nbsp;&nbsp; return grub_error (GRUB_ERR_UNKNOWN_OS, "you have a pure x86 system but the kernel requires x86_64 one");<BR>+<BR>&nbsp;&nbsp; if (ehdr-&gt;e_type != ET_EXEC)<BR>&nbsp;&nbsp;&nbsp;&nbsp;
 return grub_error (GRUB_ERR_UNKNOWN_OS, "invalid ELF file type");<BR>&nbsp;<BR>@@ -233,11 +237,77 @@<BR>&nbsp;&nbsp; return grub_error (GRUB_ERR_UNKNOWN_OS, "unknown ELF class");<BR>&nbsp;}<BR>&nbsp;<BR>+/* Get MMAP */<BR>+static grub_err_t<BR>+grub_multiboot_mmap(void **mmap_addr, grub_uint32_t *mmap_length)<BR>+{<BR>+&nbsp; char *addr, *old_addr;<BR>+&nbsp; grub_size_t buf_size = 4096;<BR>+&nbsp; grub_uint32_t length = 0;<BR>+&nbsp; grub_uint32_t cont, entry_size;<BR>+&nbsp; struct grub_machine_mmap_entry *mmap_entry<BR>+&nbsp;&nbsp;&nbsp; = (struct grub_machine_mmap_entry *) GRUB_MEMORY_MACHINE_SCRATCH_ADDR;<BR>+<BR>+&nbsp; /* Check if grub_get_mmap_entry works. */<BR>+&nbsp; cont = grub_get_mmap_entry (mmap_entry, 0);<BR>+&nbsp; if (mmap_entry-&gt;size)<BR>+&nbsp;&nbsp;&nbsp; {<BR>+&nbsp;/* Allocate buffer for mmap */<BR>+&nbsp;addr = grub_malloc (4096);<BR>+&nbsp;if (! addr)<BR>+&nbsp;&nbsp; return grub_errno;<BR>+<BR>+&nbsp;&nbsp;&nbsp; do<BR>+&nbsp;&nbsp;
 {<BR>+&nbsp;entry_size = mmap_entry-&gt;size + sizeof(mmap_entry-&gt;size);<BR>+&nbsp;/* If buffer is small then reallocate it */<BR>+&nbsp;if (length + entry_size &gt; buf_size)<BR>+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; {<BR>+&nbsp;&nbsp;&nbsp;&nbsp; buf_size += 4096;<BR>+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; old_addr = addr;<BR>+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; addr = grub_realloc(old_addr, buf_size);<BR>+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (! addr)<BR>+&nbsp;&nbsp;&nbsp; goto mem_out;<BR>+&nbsp;&nbsp; }<BR>+<BR>+&nbsp;grub_memcpy (addr + length, mmap_entry, entry_size);<BR>+&nbsp;length += entry_size;<BR>+<BR>+&nbsp;if (! cont)<BR>+&nbsp;&nbsp; break;<BR>+<BR>+&nbsp;&nbsp;&nbsp; /* Get next entry */<BR>+&nbsp;cont = grub_get_mmap_entry (mmap_entry, cont);<BR>+&nbsp;&nbsp; } while (mmap_entry-&gt;size);<BR>+<BR>+&nbsp;/* Truncate buffer to apropriate size */<BR>+&nbsp;old_addr = addr;<BR>+&nbsp;addr = grub_realloc (old_addr, length);<BR>+&nbsp;if (!
 addr)<BR>+&nbsp;&nbsp; {<BR>+&nbsp;&nbsp;&nbsp;&nbsp; mem_out:<BR>+&nbsp;&nbsp;&nbsp;&nbsp; grub_free(old_addr);<BR>+&nbsp;&nbsp;&nbsp;&nbsp; return grub_errno;<BR>+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<BR>+<BR>+&nbsp;*mmap_addr = addr;<BR>+&nbsp;*mmap_length = length;<BR>+&nbsp;}<BR>+&nbsp; else<BR>+&nbsp;&nbsp;&nbsp; {<BR>+&nbsp;&nbsp;&nbsp; *mmap_addr = 0;<BR>+&nbsp;&nbsp;&nbsp; *mmap_length = 0;<BR>+&nbsp;}<BR>+<BR>+&nbsp; return GRUB_ERR_NONE;<BR>+}<BR>+<BR>&nbsp;void<BR>&nbsp;grub_rescue_cmd_multiboot (int argc, char *argv[])<BR>&nbsp;{<BR>&nbsp;&nbsp; grub_file_t file = 0;<BR>&nbsp;&nbsp; char buffer[GRUB_MB_SEARCH], *cmdline = 0, *p;<BR>+&nbsp; void *mmap_addr = 0;<BR>&nbsp;&nbsp; struct grub_multiboot_header *header;<BR>&nbsp;&nbsp; grub_ssize_t len;<BR>&nbsp;&nbsp; int i;<BR>@@ -297,12 +367,27 @@<BR>&nbsp;&nbsp; if (! mbi)<BR>&nbsp;&nbsp;&nbsp;&nbsp; goto fail;<BR>&nbsp;<BR>-&nbsp; mbi-&gt;flags = GRUB_MB_INFO_MEMORY;<BR>+&nbsp; mbi-&gt;flags = 0;<BR>+<BR>+&nbsp; if
 (header-&gt;flags &amp; GRUB_MB_MEMORY_INFO)<BR>+&nbsp;&nbsp;&nbsp; {<BR>+<BR>+&nbsp; mbi-&gt;flags |= GRUB_MB_INFO_MEMORY;<BR>&nbsp;<BR>&nbsp;&nbsp; /* Convert from bytes to kilobytes.&nbsp; */<BR>&nbsp;&nbsp; mbi-&gt;mem_lower = grub_lower_mem / 1024;<BR>&nbsp;&nbsp; mbi-&gt;mem_upper = grub_upper_mem / 1024;<BR>&nbsp;<BR>+&nbsp; /* Get MMAP */<BR>+&nbsp; if (grub_multiboot_mmap (&amp;mmap_addr, &amp;mbi-&gt;mmap_length) != GRUB_ERR_NONE)<BR>+&nbsp;&nbsp;&nbsp; goto fail;<BR>+<BR>+&nbsp; mbi-&gt;mmap_addr = (grub_uint32_t) mmap_addr;<BR>+&nbsp; if (mmap_addr)<BR>+&nbsp;&nbsp;&nbsp; mbi-&gt;flags |= GRUB_MB_INFO_MEM_MAP;<BR>+<BR>+&nbsp;&nbsp;&nbsp; }<BR>+<BR>&nbsp;&nbsp; for (i = 0, len = 0; i &lt; argc; i++)<BR>&nbsp;&nbsp;&nbsp;&nbsp; len += grub_strlen (argv[i]) + 1;<BR>&nbsp;&nbsp; <BR>@@ -334,6 +419,7 @@<BR>&nbsp;&nbsp; if (grub_errno != GRUB_ERR_NONE)<BR>&nbsp;&nbsp;&nbsp;&nbsp; {<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; grub_free (cmdline);<BR>+&nbsp;&nbsp; grub_free
 (mmap_addr);<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; grub_free (mbi);<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; grub_dl_unref (my_mod);<BR>&nbsp;&nbsp;&nbsp;&nbsp; }<BR></P><p>__________________________________________________<br>Do You Yahoo!?<br>Tired of spam?  Yahoo! Mail has the best spam protection around <br>http://mail.yahoo.com 
--0-1665053425-1123982823=:5206--


