Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DtvcH-00048b-Oo
	for mharc-grub-devel@gnu.org; Sat, 16 Jul 2005 18:58:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DtvcE-00048G-V4
	for grub-devel@gnu.org; Sat, 16 Jul 2005 18:58:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DtvcD-00047U-4o
	for grub-devel@gnu.org; Sat, 16 Jul 2005 18:58:37 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DtvcC-00046n-L5
	for grub-devel@gnu.org; Sat, 16 Jul 2005 18:58:36 -0400
Received: from [205.158.62.67] (helo=webmail-outgoing.us4.outblaze.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Dtvh0-0007f5-0O
	for grub-devel@gnu.org; Sat, 16 Jul 2005 19:03:34 -0400
Received: from unknown (unknown [192.168.9.180])
	by webmail-outgoing.us4.outblaze.com (Postfix) with QMQP id
	A271418001BE
	for <grub-devel@gnu.org>; Sat, 16 Jul 2005 22:54:39 +0000 (GMT)
X-OB-Received: from unknown (205.158.62.51)
	by wfilter.us4.outblaze.com; 16 Jul 2005 22:54:39 -0000
Received: by ws1-5.us4.outblaze.com (Postfix, from userid 1001)
	id 96F7A6EEF6; Sat, 16 Jul 2005 22:54:39 +0000 (GMT)
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
MIME-Version: 1.0
Received: from [84.53.201.217] by ws1-5.us4.outblaze.com with http for
	nruslan@mail.com; Sat, 16 Jul 2005 17:54:39 -0500
From: "Ruslan Nikolaev" <nruslan@mail.com>
To: grub-devel@gnu.org
Date: Sat, 16 Jul 2005 17:54:39 -0500
X-Originating-Ip: 84.53.201.217
X-Originating-Server: ws1-5.us4.outblaze.com
Message-Id: <20050716225439.96F7A6EEF6@ws1-5.us4.outblaze.com>
Subject: [PATCH] new ELF64 patch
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
X-List-Received-Date: Sat, 16 Jul 2005 22:58:40 -0000

Hi!=20
=20
Ok patch for x86_64 ELF64 support was rewritten.=20
=20
diff -urN old/multiboot.c new/multiboot.c=20
--- old/multiboot.c	2005-07-17 02:50:11.978394408 +0400=20
+++ new/multiboot.c	2005-07-17 02:49:41.069093336 +0400=20
@@ -89,7 +89,14 @@=20
   struct grub_multiboot_header *header;=20
   grub_ssize_t len;=20
   int i;=20
-  Elf32_Ehdr *ehdr;=20
+  union {=20
+    Elf32_Ehdr *ehdr32;=20
+    Elf64_Ehdr *ehdr64;=20
+  } hdr;=20
+  union {=20
+    Elf32_Phdr *phdr32;=20
+    Elf64_Phdr *phdr64;=20
+  } seg;=20
=20=20
   grub_dl_ref (my_mod);=20
=20=20
@@ -138,64 +145,136 @@=20
       goto fail;=20
     }=20
=20=20
-  ehdr =3D (Elf32_Ehdr *) buffer;=20
+  hdr.ehdr32 =3D (Elf32_Ehdr *) buffer;=20
=20=20
-  if (grub_dl_check_header (ehdr, sizeof(*ehdr)))=20
+  if (hdr.ehdr32->e_ident[EI_CLASS] =3D=3D ELFCLASS64) /* ELF64 */=20
     {=20
-      grub_error (GRUB_ERR_UNKNOWN_OS, "No valid ELF header found");=20
-      goto fail;=20
-    }=20
-=20
-  if (ehdr->e_type !=3D ET_EXEC)=20
-    {=20
-      grub_error (GRUB_ERR_UNKNOWN_OS, "invalid ELF file type");=20
-      goto fail;=20
-    }=20
-=20
-  /* FIXME: Should we support program headers at strange locations?  */=20
-  if (ehdr->e_phoff + ehdr->e_phnum * ehdr->e_phentsize > GRUB_MB_SEARCH)=
=20
-    {=20
-      grub_error (GRUB_ERR_UNKNOWN_OS, "Program header at a too high offse=
t");=20
-      goto fail;=20
-    }=20
+      /* we can't use grub_dl_check_header() for ELF64 under i386/amd64 */=
=20
+      if (hdr.ehdr64->e_ident[EI_MAG0] !=3D ELFMAG0=20
+          || hdr.ehdr64->e_ident[EI_MAG1] !=3D ELFMAG1=20
+          || hdr.ehdr64->e_ident[EI_MAG2] !=3D ELFMAG2=20
+          || hdr.ehdr64->e_ident[EI_MAG3] !=3D ELFMAG3=20
+          || hdr.ehdr64->e_version !=3D EV_CURRENT=20
+          || hdr.ehdr64->e_ident[EI_DATA] !=3D ELFDATA2LSB=20
+          || hdr.ehdr64->e_machine !=3D EM_X86_64)=20
+        {=20
+          grub_error(GRUB_ERR_UNKNOWN_OS, "No valid ELF header found");=20
+          goto fail;=20
+        }=20
+      if (hdr.ehdr64->e_type !=3D ET_EXEC)=20
+        {=20
+          grub_error (GRUB_ERR_UNKNOWN_OS, "invalid ELF file type");=20
+          goto fail;=20
+        }=20
+=20
+      /* FIXME: Should we support program headers at strange locations?  *=
/=20
+      if (hdr.ehdr64->e_phoff + hdr.ehdr64->e_phnum * hdr.ehdr64->e_phents=
ize > GRUB_MB_SEARCH)=20
+        {=20
+          grub_error (GRUB_ERR_UNKNOWN_OS, "Program header at a too high o=
ffset");=20
+          goto fail;=20
+        }=20
+      /* we still in 32-bit mode */=20
+      if (hdr.ehdr64->e_entry >=3D 0xffffffff)=20
+        {=20
+          grub_error (GRUB_ERR_UNKNOWN_OS, "Invalid entry point for ELF64"=
);=20
+          goto fail;=20
+        }=20
+      entry =3D hdr.ehdr64->e_entry;=20
+=20
+      /* Load every loadable segment in memory.  */=20
+      for (i =3D 0; i < hdr.ehdr64->e_phnum; i++)=20
+        {=20
+          seg.phdr64 =3D (Elf64_Phdr *) (buffer + hdr.ehdr64->e_phoff + i =
* hdr.ehdr64->e_phentsize);=20
+=20
+          if (seg.phdr64->p_type =3D=3D PT_LOAD)=20
+        {=20
+          /* The segment should fit in the area reserved for the OS.  */=
=20
+          if ((seg.phdr64->p_paddr < (grub_uint64_t)grub_os_area_addr)=20=
=20
+              || (seg.phdr64->p_paddr + seg.phdr64->p_memsz=20
+              > (grub_uint64_t)grub_os_area_addr + (grub_uint64_t)grub_os_=
area_size))=20
+            {=20
+              grub_error (GRUB_ERR_BAD_OS,=20=20
+                  "Segment doesn't fit in memory reserved for the OS");=20
+              goto fail;=20
+            }=20
+=20
+           if (grub_file_seek (file, seg.phdr64->p_offset) =3D=3D -1)=20
+            {=20
+              grub_error (GRUB_ERR_BAD_OS, "Invalid offset in program head=
er");=20
+              goto fail;=20
+            }=20
+=20
+           if (grub_file_read (file, (void *)((grub_uint32_t)seg.phdr64->p=
_paddr), seg.phdr64->p_filesz)=20=20
+              !=3D (grub_ssize_t) seg.phdr64->p_filesz)=20
+            {=20
+              grub_error (GRUB_ERR_BAD_OS, "Couldn't read segment from fil=
e");=20
+              goto fail;=20
+            }=20
+=20
+          if (seg.phdr64->p_filesz < seg.phdr64->p_memsz)=20
+           grub_memset ((char *)((grub_uint32_t)seg.phdr64->p_paddr) + seg=
.phdr64->p_filesz, 0,=20=20
+                 seg.phdr64->p_memsz - seg.phdr64->p_filesz);=20
+        }=20
+        }=20=20=20=20=20=20=20
+    }=20
+  else /* ELF32 */=20
+    {=20
+      if (grub_dl_check_header (hdr.ehdr32, sizeof(Elf32_Ehdr)))=20
+        {=20
+          grub_error (GRUB_ERR_UNKNOWN_OS, "No valid ELF header found");=
=20
+          goto fail;=20
+        }=20
+=20
+      if (hdr.ehdr32->e_type !=3D ET_EXEC)=20
+        {=20
+          grub_error (GRUB_ERR_UNKNOWN_OS, "invalid ELF file type");=20
+          goto fail;=20
+        }=20
+=20
+      /* FIXME: Should we support program headers at strange locations?  *=
/=20
+      if (hdr.ehdr32->e_phoff + hdr.ehdr32->e_phnum * hdr.ehdr32->e_phents=
ize > GRUB_MB_SEARCH)=20
+        {=20
+          grub_error (GRUB_ERR_UNKNOWN_OS, "Program header at a too high o=
ffset");=20
+          goto fail;=20
+        }=20
+=20
+      entry =3D hdr.ehdr32->e_entry;=20
+=20
+      /* Load every loadable segment in memory.  */=20
+      for (i =3D 0; i < hdr.ehdr32->e_phnum; i++)=20
+        {=20
+          seg.phdr32 =3D (Elf32_Phdr *) (buffer + hdr.ehdr32->e_phoff + i =
* hdr.ehdr32->e_phentsize);=20
=20=20
-  entry =3D ehdr->e_entry;=20
-=20
-  /* Load every loadable segment in memory.  */=20
-  for (i =3D 0; i < ehdr->e_phnum; i++)=20
-    {=20
-      Elf32_Phdr *phdr;=20
-      phdr =3D (Elf32_Phdr *) (buffer + ehdr->e_phoff + i * ehdr->e_phents=
ize);=20
-=20
-      if (phdr->p_type =3D=3D PT_LOAD)=20
-	{=20
-	  /* The segment should fit in the area reserved for the OS.  */=20
-	  if ((phdr->p_paddr < grub_os_area_addr)=20=20
-	      || (phdr->p_paddr + phdr->p_memsz=20
-		  > grub_os_area_addr + grub_os_area_size))=20
+          if (seg.phdr32->p_type =3D=3D PT_LOAD)=20
 	    {=20
-	      grub_error (GRUB_ERR_BAD_OS,=20=20
-			  "Segment doesn't fit in memory reserved for the OS");=20
-	      goto fail;=20
-	    }=20
+	      /* The segment should fit in the area reserved for the OS.  */=20
+	      if ((seg.phdr32->p_paddr < grub_os_area_addr)=20=20
+	          || (seg.phdr32->p_paddr + seg.phdr32->p_memsz=20
+		      > grub_os_area_addr + grub_os_area_size))=20
+	        {=20
+	          grub_error (GRUB_ERR_BAD_OS,=20=20
+			      "Segment doesn't fit in memory reserved for the OS");=20
+	          goto fail;=20
+	        }=20
=20=09=20=20=20
-	  if (grub_file_seek (file, phdr->p_offset) =3D=3D -1)=20
-	    {=20
-	      grub_error (GRUB_ERR_BAD_OS, "Invalid offset in program header");=
=20
-	      goto fail;=20
+	       if (grub_file_seek (file, seg.phdr32->p_offset) =3D=3D -1)=20
+	        {=20
+	          grub_error (GRUB_ERR_BAD_OS, "Invalid offset in program header"=
);=20
+	          goto fail;=20
+	        }=20
+=20
+	       if (grub_file_read (file, (void *) seg.phdr32->p_paddr, seg.phdr32=
->p_filesz)=20=20
+	          !=3D (grub_ssize_t) seg.phdr32->p_filesz)=20
+	        {=20
+	          grub_error (GRUB_ERR_BAD_OS, "Couldn't read segment from file")=
;=20
+	          goto fail;=20
+	        }=20
+=20
+	      if (seg.phdr32->p_filesz < seg.phdr32->p_memsz)=20
+	       grub_memset ((char *) seg.phdr32->p_paddr + seg.phdr32->p_filesz, =
0,=20=20
+			     seg.phdr32->p_memsz - seg.phdr32->p_filesz);=20
 	    }=20
-=20
-	  if (grub_file_read (file, (void *) phdr->p_paddr, phdr->p_filesz)=20=20
-	      !=3D (grub_ssize_t) phdr->p_filesz)=20
-	    {=20
-	      grub_error (GRUB_ERR_BAD_OS, "Couldn't read segment from file");=20
-	      goto fail;=20
-	    }=20
-=20
-	  if (phdr->p_filesz < phdr->p_memsz)=20
-	    grub_memset ((char *) phdr->p_paddr + phdr->p_filesz, 0,=20=20
-			 phdr->p_memsz - phdr->p_filesz);=20
-	}=20
+        }=20
     }=20
=20=20
   mbi =3D grub_malloc (sizeof (struct grub_multiboot_info));=20
=20

--=20
___________________________________________________________
Sign-up for Ads Free at Mail.com
http://promo.mail.com/adsfreejump.htm



