Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JImXa-00040j-IJ
	for mharc-grub-devel@gnu.org; Sat, 26 Jan 2008 10:01:54 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JImXZ-00040a-EK
	for grub-devel@gnu.org; Sat, 26 Jan 2008 10:01:53 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JImXZ-00040O-02
	for grub-devel@gnu.org; Sat, 26 Jan 2008 10:01:53 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JImXY-00040L-UD
	for grub-devel@gnu.org; Sat, 26 Jan 2008 10:01:52 -0500
Received: from wa-out-1112.google.com ([209.85.146.177])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JImXY-0005IJ-Bw
	for grub-devel@gnu.org; Sat, 26 Jan 2008 10:01:52 -0500
Received: by wa-out-1112.google.com with SMTP id k34so2274252wah.10
	for <grub-devel@gnu.org>; Sat, 26 Jan 2008 07:01:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=H3AEJnNjTrrQ5RBJG74GX+mtHrFt5EOYadnyC+hEPXA=;
	b=Dh2aMhPzUS1BoGrM1p/P+up1o1Rz3a7unD/vP2OSXGXlk/XZsXvanTMiwy5COqEamY3X+jEU0cgg8LqG1M7lZoUmS+VUYgmu0uIqJjisEUbqlWRjmA2ylWe3eT3BjnNiMzxk6prugDjuFD7eR1mfHOsWvtHnN2OkcfdJg9zSccE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=h6GTqTHKC5ypkEnM5v6d59Zm9JY8uh3lSyOXd9UPDme5u/+JI1Tc9Hj0PDnTNMzTD+APvatCewKN9fFsQTvWgGTJqS9pwsEnl1D7rRDPnzKV9NvT1QY7ftA4WR6BipVJXtuJrnSTthFn/Nnp3sdq6YqScg6yCSKwzDSZh9/NhYA=
Received: by 10.110.37.17 with SMTP id k17mr1696675tik.7.1201359709789;
	Sat, 26 Jan 2008 07:01:49 -0800 (PST)
Received: by 10.110.31.8 with HTTP; Sat, 26 Jan 2008 07:01:49 -0800 (PST)
Message-ID: <ca0f59980801260701t33fa019ct1a0175c9a63a8462@mail.gmail.com>
Date: Sat, 26 Jan 2008 23:01:49 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080124171206.GA1515@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <fmtfdf$ano$1@ger.gmane.org> <fn7p5q$77r$1@ger.gmane.org>
	<ca0f59980801230831y118c9064hb394f264d49509db@mail.gmail.com>
	<fn8ga3$urg$1@ger.gmane.org> <87myqvzkqk.fsf@xs4all.nl>
	<fna6pi$jlr$1@ger.gmane.org> <20080124143306.GB8248@thorin>
	<20080124145317.GA9385@thorin> <1201193272.334.2.camel@k9.localnet>
	<20080124171206.GA1515@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: booting kernel of NetBSD (Re: UFS (FFS) support seems broken in
	grub2)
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
X-List-Received-Date: Sat, 26 Jan 2008 15:01:53 -0000

this is the patch, problems found:

1, the mbi structure is not initialized to all zeros, this means some
important member, like mods_count, will contain trash.
2, the entry point in the header is virtual address, we need to
translate it to physical address.

	* loader/i386/pc/multiboot.c (grub_multiboot_load_elf32): Get physical
	address of entry.
	(grub_multiboot_load_elf64): Likewise.
	(grub_multiboot): Initialize mbi structure.


diff --git a/loader/i386/pc/multiboot.c b/loader/i386/pc/multiboot.c
index fa6346e..2fd2b24 100644
--- a/loader/i386/pc/multiboot.c
+++ b/loader/i386/pc/multiboot.c
@@ -96,6 +96,7 @@ grub_multiboot_load_elf32 (grub_file_t file, void *buffer)
 {
   Elf32_Ehdr *ehdr = (Elf32_Ehdr *) buffer;
   Elf32_Phdr *phdr;
+  grub_addr_t real_entry = 0;
   int i;

   if (ehdr->e_ident[EI_CLASS] != ELFCLASS32)
@@ -144,9 +145,16 @@ grub_multiboot_load_elf32 (grub_file_t file, void *buffer)
           if (phdr->p_filesz < phdr->p_memsz)
             grub_memset ((char *) phdr->p_paddr + phdr->p_filesz, 0,
 			 phdr->p_memsz - phdr->p_filesz);
+
+          if ((entry >= phdr->p_vaddr) &&
+	      (entry < phdr->p_vaddr + phdr->p_memsz))
+	    real_entry = entry + phdr->p_paddr - phdr->p_vaddr;
         }
     }
-
+
+  if (real_entry)
+    entry = real_entry;
+
   return grub_errno;
 }

@@ -164,6 +172,7 @@ grub_multiboot_load_elf64 (grub_file_t file, void *buffer)
 {
   Elf64_Ehdr *ehdr = (Elf64_Ehdr *) buffer;
   Elf64_Phdr *phdr;
+  grub_addr_t real_entry = 0;
   int i;

   if (ehdr->e_ident[EI_CLASS] != ELFCLASS64)
@@ -226,9 +235,16 @@ grub_multiboot_load_elf64 (grub_file_t file, void *buffer)
 			  + phdr->p_filesz),
 			 0,
 			 phdr->p_memsz - phdr->p_filesz);
+
+	  if ((entry >= phdr->p_vaddr) &&
+	      (entry < phdr->p_vaddr + phdr->p_memsz))
+	    real_entry = entry + phdr->p_paddr - phdr->p_vaddr;
         }
     }
-
+
+  if (real_entry)
+    entry = real_entry;
+
   return grub_errno;
 }

@@ -306,6 +322,8 @@ grub_multiboot (int argc, char *argv[])
   if (! mbi)
     goto fail;

+  grub_memset (mbi, 0, sizeof (struct grub_multiboot_info));
+
   mbi->flags = MULTIBOOT_INFO_MEMORY;

   /* Convert from bytes to kilobytes.  */

-- 
Bean


