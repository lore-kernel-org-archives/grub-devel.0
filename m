Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E6FV3-0003fy-1Y
	for mharc-grub-devel@gnu.org; Fri, 19 Aug 2005 18:38:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E6FUg-0003bf-UF
	for grub-devel@gnu.org; Fri, 19 Aug 2005 18:37:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E6FUe-0003aU-Jc
	for grub-devel@gnu.org; Fri, 19 Aug 2005 18:37:45 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E6FUd-0003MY-Oh
	for grub-devel@gnu.org; Fri, 19 Aug 2005 18:37:43 -0400
Received: from [66.163.179.108] (helo=web35314.mail.mud.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1E6FC8-0000z8-8k
	for grub-devel@gnu.org; Fri, 19 Aug 2005 18:18:36 -0400
Received: (qmail 62273 invoked by uid 60001); 19 Aug 2005 22:18:35 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=Message-ID:Received:Date:From:Subject:To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=1B8kYvq97QHiMEhlZgddFasGgCFWZucUg0nQZszPtVrobU4ofDl2rOt7TAxKAVIUjneSfesMbn5G/ajHHQcZDm7jIrotQibqrMcNVP6BYG1xB7NOY+JHnLFghcr+HhkzzSkX6xvlIvvKh+LaPm/t1+Lp72fEY5WAgxZwAYn3EMY=
	; 
Message-ID: <20050819221835.62269.qmail@web35314.mail.mud.yahoo.com>
Received: from [84.53.202.16] by web35314.mail.mud.yahoo.com via HTTP;
	Fri, 19 Aug 2005 15:18:35 PDT
Date: Fri, 19 Aug 2005 15:18:35 -0700 (PDT)
From: Ruslan Nikolaev <nruslan_devel@yahoo.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-124433997-1124489915=:58724"
Content-Transfer-Encoding: 8bit
Subject: [PATCH] x86_64 again (related with my previous topics)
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
X-List-Received-Date: Fri, 19 Aug 2005 22:37:48 -0000

--0-124433997-1124489915=:58724
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 8bit

Hi all!
First of all I want to say that all things I said are related with x86_64.
x86_64 implements 48-bit virtual address space. As AMD writes the bits from 64 to 48 (or implementation limit) should be all ones or all zeros.
In that case with have "sign-extended" address.
Also x86_64 uses 4 memory models. For example "kernel" model designed for kernel. "Kernel" model is also supported by GCC.
Moreover ABI allows running kernel in negative address space.
From x86_64 ABI:
---------------
"The kernel of an operating system is usually rather small but runs in the negative half of the address space. So we define all symbols to be
in the range from 2^64-2^31 to 2^64-2^24..."
From System.map of Linux x86_64:
-------------------------------
ffffffff80100000 A _text
ffffffff80100000 t startup_32
ffffffff80100081 t reach_compatibility_mode
ffffffff8010008e t second
ffffffff80100100 t reach_long64
ffffffff8010013d T initial_code
...
and so on
I think that using negative addresses is acceptable because the first thing that kernel do is creating early page table (otherwise we can't activate 64-bit mode).
I think that multiboot ELF64 for x86_64 must be compiled using negative address space (including all symbols). Using negative address space always can be accepted for x86_64 because paging is only one available memory model for 64-bit mode of x86_64.
That means the virtual address "0xffffffff80000000" should represents physical address 0x00000000
0xffffffff80100000 should represents 0x00100000 and so on.
In other words I want to say that all memory addresses must be masked with 0x7fffffff during loading ELF64.
SEE A VERY SIMPLE PATCH BELOW.
What do you think about it?
PATCH (it should affect ELF64 only):
diff -urN old/multiboot.c new/multiboot.c
--- old/multiboot.c 2005-08-19 21:44:34.000000000 +0000
+++ new/multiboot.c 2005-08-20 01:58:01.234065520 +0000
@@ -179,11 +179,7 @@
   if (ehdr->e_phoff + ehdr->e_phnum * ehdr->e_phentsize > GRUB_MB_SEARCH)
     return grub_error (GRUB_ERR_BAD_OS, "program header at a too high offset");
 
-  /* We still in 32-bit mode */
-  if (ehdr->e_entry > 0xffffffff)
-    return grub_error (GRUB_ERR_BAD_OS, "invalid entry point for ELF64");
-
-  entry = ehdr->e_entry;
+  entry = ehdr->e_entry & 0x7fffffff;
 
   /* Load every loadable segment in memory.  */
   for (i = 0; i < ehdr->e_phnum; i++)
@@ -192,6 +188,8 @@
         + i * ehdr->e_phentsize);
       if (phdr->p_type == PT_LOAD)
         {
+   grub_uint32_t paddr;
+
           /* The segment should fit in the area reserved for the OS.  */
           if ((phdr->p_paddr < (grub_uint64_t) grub_os_area_addr)
               || (phdr->p_paddr + phdr->p_memsz
@@ -204,14 +202,15 @@
      return grub_error (GRUB_ERR_BAD_OS,
           "invalid offset in program header");
 
-   if (grub_file_read (file, (void *) ((grub_uint32_t) phdr->p_paddr),
+          paddr = (grub_uint32_t) phdr->p_paddr & 0x7fffffff;
+   if (grub_file_read (file, (void *) paddr,
          phdr->p_filesz)
               != (grub_ssize_t) phdr->p_filesz)
      return grub_error (GRUB_ERR_BAD_OS,
           "couldn't read segment from file");
-   
+
           if (phdr->p_filesz < phdr->p_memsz)
-     grub_memset (((char *) ((grub_uint32_t) phdr->p_paddr)
+     grub_memset (((char *) paddr
      + phdr->p_filesz),
     0,
     phdr->p_memsz - phdr->p_filesz);


		
---------------------------------
 Start your day with Yahoo! - make it your home page 
--0-124433997-1124489915=:58724
Content-Type: text/html; charset=iso-8859-1
Content-Transfer-Encoding: 8bit

<DIV>Hi all!</DIV>
<DIV>First of all I want to say that all things I said are related with x86_64.<BR>x86_64 implements 48-bit virtual address space. As AMD writes the bits from 64 to 48 (or implementation limit) should be all ones or all zeros.<BR>In that case with have "sign-extended" address.<BR>Also x86_64 uses 4 memory models. For example "kernel" model designed for kernel. "Kernel" model is also supported by GCC.<BR>Moreover ABI allows running kernel in negative address space.</DIV>
<DIV>From x86_64 ABI:<BR>---------------<BR>"The kernel of an operating system is usually rather small but runs in the negative half of the address space. So we define all symbols to be<BR>in the range from 2^64-2^31 to 2^64-2^24..."</DIV>
<DIV>From System.map of Linux x86_64:<BR>-------------------------------<BR>ffffffff80100000 A _text<BR>ffffffff80100000 t startup_32<BR>ffffffff80100081 t reach_compatibility_mode<BR>ffffffff8010008e t second<BR>ffffffff80100100 t reach_long64<BR>ffffffff8010013d T initial_code<BR>...<BR>and so on</DIV>
<DIV>I think that using negative addresses is acceptable because the first thing that kernel do is creating early page table (otherwise we can't activate 64-bit mode).</DIV>
<DIV>I think that multiboot ELF64 for x86_64 must be compiled using negative address space (including all symbols). Using negative address space always can be accepted for x86_64 because paging is only one available memory model for 64-bit mode of x86_64.<BR>That means the virtual address "0xffffffff80000000" should represents physical address 0x00000000<BR>0xffffffff80100000 should represents 0x00100000 and so on.</DIV>
<DIV>In other words I want to say that all memory addresses must be masked with 0x7fffffff during loading ELF64.</DIV>
<DIV>SEE A VERY SIMPLE PATCH BELOW.</DIV>
<DIV>What do you think about it?</DIV>
<DIV>PATCH (it should affect ELF64 only):</DIV>
<DIV>diff -urN old/multiboot.c new/multiboot.c<BR>--- old/multiboot.c&nbsp;2005-08-19 21:44:34.000000000 +0000<BR>+++ new/multiboot.c&nbsp;2005-08-20 01:58:01.234065520 +0000<BR>@@ -179,11 +179,7 @@<BR>&nbsp;&nbsp; if (ehdr-&gt;e_phoff + ehdr-&gt;e_phnum * ehdr-&gt;e_phentsize &gt; GRUB_MB_SEARCH)<BR>&nbsp;&nbsp;&nbsp;&nbsp; return grub_error (GRUB_ERR_BAD_OS, "program header at a too high offset");<BR>&nbsp;<BR>-&nbsp; /* We still in 32-bit mode */<BR>-&nbsp; if (ehdr-&gt;e_entry &gt; 0xffffffff)<BR>-&nbsp;&nbsp;&nbsp; return grub_error (GRUB_ERR_BAD_OS, "invalid entry point for ELF64");<BR>-<BR>-&nbsp; entry = ehdr-&gt;e_entry;<BR>+&nbsp; entry = ehdr-&gt;e_entry &amp; 0x7fffffff;<BR>&nbsp;<BR>&nbsp;&nbsp; /* Load every loadable segment in memory.&nbsp; */<BR>&nbsp;&nbsp; for (i = 0; i &lt; ehdr-&gt;e_phnum; i++)<BR>@@ -192,6 +188,8 @@<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; + i * ehdr-&gt;e_phentsize);<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (phdr-&gt;p_type ==
 PT_LOAD)<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; {<BR>+&nbsp;&nbsp; grub_uint32_t paddr;<BR>+<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; /* The segment should fit in the area reserved for the OS.&nbsp; */<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if ((phdr-&gt;p_paddr &lt; (grub_uint64_t) grub_os_area_addr)<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; || (phdr-&gt;p_paddr + phdr-&gt;p_memsz<BR>@@ -204,14 +202,15 @@<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; return grub_error (GRUB_ERR_BAD_OS,<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; "invalid offset in program header");<BR>&nbsp;<BR>-&nbsp;&nbsp; if (grub_file_read (file, (void *) ((grub_uint32_t) phdr-&gt;p_paddr),<BR>+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; paddr = (grub_uint32_t) phdr-&gt;p_paddr &amp; 0x7fffffff;<BR>+&nbsp;&nbsp; if (grub_file_read (file, (void *)
 paddr,<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; phdr-&gt;p_filesz)<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; != (grub_ssize_t) phdr-&gt;p_filesz)<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; return grub_error (GRUB_ERR_BAD_OS,<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; "couldn't read segment from file");<BR>-&nbsp;&nbsp; <BR>+<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (phdr-&gt;p_filesz &lt; phdr-&gt;p_memsz)<BR>-&nbsp;&nbsp;&nbsp;&nbsp; grub_memset (((char *) ((grub_uint32_t) phdr-&gt;p_paddr)<BR>+&nbsp;&nbsp;&nbsp;&nbsp; grub_memset (((char *) paddr<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; + phdr-&gt;p_filesz),<BR>&nbsp;&nbsp;&nbsp;&nbsp; 0,<BR>&nbsp;&nbsp;&nbsp;&nbsp; phdr-&gt;p_memsz - phdr-&gt;p_filesz);<BR></DIV><p>
		<hr size=1> <a href="http://us.rd.yahoo.com/evt=34442/*http://www.yahoo.com/r/hs">Start your day with Yahoo! - make it your home page </a>
--0-124433997-1124489915=:58724--


