Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oMd5V-0008A4-NK
	for mharc-grub-devel@gnu.org; Fri, 12 Aug 2022 18:25:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:43868)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1oMd5S-00081y-Lt
 for grub-devel@gnu.org; Fri, 12 Aug 2022 18:25:02 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:49182)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1oMd5J-0004kz-In
 for grub-devel@gnu.org; Fri, 12 Aug 2022 18:25:01 -0400
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 27CLcvRr010416
 for <grub-devel@gnu.org>; Fri, 12 Aug 2022 22:24:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id; s=corp-2022-7-12;
 bh=JG5qc39yTtbR5yUxAG8eM+ES/TPEiovLNLkHcrzOkkk=;
 b=iiTb8bkiHdfPXMK2LHn1LeA1skI5UUPN/gLiqxtf0pB4wKCoC+w8dDFA+5UCaWU/DzdU
 TMaVdHr2MeWnvSFF+s9cRyiD40KAWQxBQGO2MvvTFb6y5SVky/fCwnyZW4aph0UdzUbv
 6ATReL+xbO2Gb7nNqInvgA8JeVg3ea9u6RaEF0r+A34JvoJd66byBkxpqAHO3jdxOlCg
 XG/B3iXJWHFG5xy6R2KSnTq4TxhjoebyL9GbpvyRdw+MH9NXwbBh3QgH8KnznvpBj79G
 foSo6zJhA5FC7WsN7Tk0WJ+S1Jq899tIf6gJA2SNZ+meO2Ja7AvySFuyD0P45+gmc8S6 OQ== 
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3huwqbru1u-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Fri, 12 Aug 2022 22:24:49 +0000
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 27CJ7uhr020397
 for <grub-devel@gnu.org>; Fri, 12 Aug 2022 22:24:48 GMT
Received: from pps.reinject (localhost [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3huwqm10xd-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Fri, 12 Aug 2022 22:24:48 +0000
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 27CML0Qx006605
 for <grub-devel@gnu.org>; Fri, 12 Aug 2022 22:24:48 GMT
Received: from localhost (dhcp-10-152-14-18.usdhcp.oraclecorp.com
 [10.152.14.18])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTP id
 3huwqm10x9-1; Fri, 12 Aug 2022 22:24:48 +0000
From: Alec Brown <alec.r.brown@oracle.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, darren.kenny@oracle.com, alec.r.brown@oracle.com
Subject: [PATCH v2 0/5] Fix coverity bugs and add checks for elf values in
 grub-core
Date: Fri, 12 Aug 2022 18:25:44 -0400
Message-Id: <1660343149-8188-1-git-send-email-alec.r.brown@oracle.com>
X-Mailer: git-send-email 1.8.3.1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.205,Aquarius:18.0.883,Hydra:6.0.517,FMLib:17.11.122.1
 definitions=2022-08-12_10,2022-08-11_01,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 suspectscore=0
 mlxlogscore=576 spamscore=0 adultscore=0 mlxscore=0 phishscore=0
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2207270000 definitions=main-2208120060
X-Proofpoint-GUID: rVz56K-bZyofoJJietlsxsP2lkEke9Ao
X-Proofpoint-ORIG-GUID: rVz56K-bZyofoJJietlsxsP2lkEke9Ao
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=alec.r.brown@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 12 Aug 2022 22:25:02 -0000

Updates from v1:
	- A few patches didn't work on 32-bit platforms. Fixed this by renaming
	function definitions in multiboot_elfxx.c. The patches that did work were
	merged with the master branch.
	- Added a patch to make error conditionals consistent in comparing to
	GRUB_ERR_NONE.

Coverity identified several untrusted loop bounds and untrusted allocation size
bugs in grub-core/loader/i386/bsdXX.c and grub-core/loader/multiboot_elfXX.c.
Upon review of these bugs, I found that specific checks weren't being made to
various elf header values based on the elf manual page. The first version of
the patch series contained the patches fixing the Coverity bugs, but those have
been merged with the master branch. The remaining patches add functions to
check for the correct elf header values, update previous work done in
util/grub-module-verifierXX.c that checks elf header values, and update error
conditionals of the affected files.

Also, I was able to verify that these patches work by using Multiboot and
Multiboot2 to boot a Xen image.

Alec Brown (5):
      elf: Validate number of elf section header table entries
      elf: Validate elf section header table index for section name string table
      elf: Validate number of elf program header table entries
      util/grub-module-verifierXX.c: Changed get_shnum() return type
      loader: Update error conditionals to use enums

 grub-core/kern/elf.c               |  18 ++++++++++++++++++
 grub-core/kern/elfXX.c             | 101 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
 grub-core/loader/i386/bsdXX.c      | 131 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++--------------------------------------------
 grub-core/loader/multiboot_elfxx.c |  85 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++----------------------------
 include/grub/elf.h                 |  23 +++++++++++++++++++++++
 util/grub-module-verifierXX.c      |  10 ++++++----
 6 files changed, 292 insertions(+), 76 deletions(-)

Interdiff against v1:
diff --git a/grub-core/loader/i386/bsdXX.c b/grub-core/loader/i386/bsdXX.c
index 2cc1daa49..09d909f1b 100644
--- a/grub-core/loader/i386/bsdXX.c
+++ b/grub-core/loader/i386/bsdXX.c
@@ -52,7 +52,7 @@ read_headers (grub_file_t file, const char *filename, Elf_Ehdr *e, Elf_Shdr **sh
     return grub_error (GRUB_ERR_BAD_OS, N_("invalid arch-dependent ELF magic"));

   err = grub_elf_get_shnum (e, &shnum);
-  if (err)
+  if (err != GRUB_ERR_NONE)
     return err;

   *shdr = grub_calloc (shnum, e->e_shentsize);
@@ -94,7 +94,7 @@ SUFFIX (grub_freebsd_load_elfmodule_obj) (struct grub_relocator *relocator,
   curload = module = ALIGN_PAGE (*kern_end);

   err = read_headers (file, argv[0], &e, &shdr);
-  if (err)
+  if (err != GRUB_ERR_NONE)
     goto out;

   err = grub_elf_get_shnum (&e, &shnum);
@@ -118,7 +118,7 @@ SUFFIX (grub_freebsd_load_elfmodule_obj) (struct grub_relocator *relocator,
     grub_relocator_chunk_t ch;
     err = grub_relocator_alloc_chunk_addr (relocator, &ch,
                                           module, chunk_size);
-    if (err)
+    if (err != GRUB_ERR_NONE)
       goto out;
     chunk_src = get_virtual_current_address (ch);
   }
@@ -143,7 +143,7 @@ SUFFIX (grub_freebsd_load_elfmodule_obj) (struct grub_relocator *relocator,
        case SHT_PROGBITS:
          err = load (file, argv[0], (grub_uint8_t *) chunk_src + curload - *kern_end,
                      s->sh_offset, s->sh_size);
-         if (err)
+         if (err != GRUB_ERR_NONE)
            goto out;
          break;
        case SHT_NOBITS:
@@ -159,11 +159,11 @@ SUFFIX (grub_freebsd_load_elfmodule_obj) (struct grub_relocator *relocator,
   err = grub_freebsd_add_meta_module (argv[0], FREEBSD_MODTYPE_ELF_MODULE_OBJ,
                                      argc - 1, argv + 1, module,
                                      curload - module);
-  if (! err)
+  if (err == GRUB_ERR_NONE)
     err = grub_bsd_add_meta (FREEBSD_MODINFO_METADATA
                             | FREEBSD_MODINFOMD_ELFHDR,
                             &e, sizeof (e));
-  if (! err)
+  if (err == GRUB_ERR_NONE)
     err = grub_bsd_add_meta (FREEBSD_MODINFO_METADATA
                             | FREEBSD_MODINFOMD_SHDR,
                             shdr, shnum * e.e_shentsize);
@@ -192,7 +192,7 @@ SUFFIX (grub_freebsd_load_elfmodule) (struct grub_relocator *relocator,
   curload = module = ALIGN_PAGE (*kern_end);

   err = read_headers (file, argv[0], &e, &shdr);
-  if (err)
+  if (err != GRUB_ERR_NONE)
     goto out;

   err = grub_elf_get_shnum (&e, &shnum);
@@ -225,7 +225,7 @@ SUFFIX (grub_freebsd_load_elfmodule) (struct grub_relocator *relocator,

     err = grub_relocator_alloc_chunk_addr (relocator, &ch,
                                           module, chunk_size);
-    if (err)
+    if (err != GRUB_ERR_NONE)
       goto out;

     chunk_src = get_virtual_current_address (ch);
@@ -252,7 +252,7 @@ SUFFIX (grub_freebsd_load_elfmodule) (struct grub_relocator *relocator,
                      (grub_uint8_t *) chunk_src + module
                      + s->sh_addr - *kern_end,
                      s->sh_offset, s->sh_size);
-         if (err)
+         if (err != GRUB_ERR_NONE)
            goto out;
          break;
        case SHT_NOBITS:
@@ -271,12 +271,12 @@ SUFFIX (grub_freebsd_load_elfmodule) (struct grub_relocator *relocator,
   load (file, argv[0], (grub_uint8_t *) chunk_src + curload - *kern_end, e.e_shoff,
        (grub_size_t) shnum * e.e_shentsize);
   e.e_shoff = curload - module;
-  curload +=  (grub_addr_t) shnum * e.e_shentsize;
+  curload += (grub_addr_t) shnum * e.e_shentsize;

   load (file, argv[0], (grub_uint8_t *) chunk_src + curload - *kern_end, e.e_phoff,
        (grub_size_t) phnum * e.e_phentsize);
   e.e_phoff = curload - module;
-  curload +=  (grub_addr_t) phnum * e.e_phentsize;
+  curload += (grub_addr_t) phnum * e.e_phentsize;

   *kern_end = curload;

@@ -285,7 +285,7 @@ SUFFIX (grub_freebsd_load_elfmodule) (struct grub_relocator *relocator,
                                curload - module);
 out:
   grub_free (shdr);
-  if (err)
+  if (err != GRUB_ERR_NONE)
     return err;
   return SUFFIX (grub_freebsd_load_elf_meta) (relocator, file, argv[0], kern_end);
 }
@@ -313,7 +313,7 @@ SUFFIX (grub_freebsd_load_elf_meta) (struct grub_relocator *relocator,
   grub_size_t chunk_size;

   err = read_headers (file, filename, &e, &shdr);
-  if (err)
+  if (err != GRUB_ERR_NONE)
     goto out;

   err = grub_elf_get_shnum (&e, &shnum);
@@ -323,7 +323,7 @@ SUFFIX (grub_freebsd_load_elf_meta) (struct grub_relocator *relocator,
   err = grub_bsd_add_meta (FREEBSD_MODINFO_METADATA |
                           FREEBSD_MODINFOMD_ELFHDR, &e,
                           sizeof (e));
-  if (err)
+  if (err != GRUB_ERR_NONE)
     goto out;

   for (s = shdr; s < (Elf_Shdr *) ((grub_uint8_t *) shdr + shnum * e.e_shentsize);
@@ -351,7 +351,7 @@ SUFFIX (grub_freebsd_load_elf_meta) (struct grub_relocator *relocator,
     grub_relocator_chunk_t ch;
     err = grub_relocator_alloc_chunk_addr (relocator, &ch,
                                           symtarget, chunk_size);
-    if (err)
+    if (err != GRUB_ERR_NONE)
       goto out;
     sym_chunk = get_virtual_current_address (ch);
   }
@@ -414,14 +414,14 @@ SUFFIX (grub_freebsd_load_elf_meta) (struct grub_relocator *relocator,
       err = grub_bsd_add_meta (FREEBSD_MODINFO_METADATA |
                               FREEBSD_MODINFOMD_DYNAMIC, &dynamic,
                               sizeof (dynamic));
-      if (err)
+      if (err != GRUB_ERR_NONE)
        goto out;
     }

   err = grub_bsd_add_meta (FREEBSD_MODINFO_METADATA |
                           FREEBSD_MODINFOMD_SSYM, &symstart,
                           sizeof (symstart));
-  if (err)
+  if (err != GRUB_ERR_NONE)
     goto out;

   err = grub_bsd_add_meta (FREEBSD_MODINFO_METADATA |
@@ -429,7 +429,7 @@ SUFFIX (grub_freebsd_load_elf_meta) (struct grub_relocator *relocator,
                           sizeof (symend));
 out:
   grub_free (shdr);
-  if (err)
+  if (err != GRUB_ERR_NONE)
     return err;

   *kern_end = ALIGN_PAGE (symend);
@@ -455,7 +455,7 @@ SUFFIX (grub_netbsd_load_elf_meta) (struct grub_relocator *relocator,
   grub_addr_t symtarget;

   err = read_headers (file, filename, &e, &shdr);
-  if (err)
+  if (err != GRUB_ERR_NONE)
     {
       grub_free (shdr);
       return grub_errno;
@@ -492,7 +492,7 @@ SUFFIX (grub_netbsd_load_elf_meta) (struct grub_relocator *relocator,
     grub_relocator_chunk_t ch;
     err = grub_relocator_alloc_chunk_addr (relocator, &ch,
                                           symtarget, chunk_size);
-    if (err)
+    if (err != GRUB_ERR_NONE)
       goto out;
     sym_chunk = get_virtual_current_address (ch);
   }
@@ -566,7 +566,7 @@ SUFFIX (grub_netbsd_load_elf_meta) (struct grub_relocator *relocator,
                           sizeof (symtab));
 out:
   grub_free (shdr);
-  if (err)
+  if (err != GRUB_ERR_NONE)
     return err;

   *kern_end = ALIGN_PAGE (symtarget + chunk_size);
@@ -590,7 +590,7 @@ SUFFIX(grub_openbsd_find_ramdisk) (grub_file_t file,
     Elf_Shnum shnum;

     err = read_headers (file, filename, &e, &shdr);
-    if (err)
+    if (err != GRUB_ERR_NONE)
       {
        grub_free (shdr);
        return err;
diff --git a/grub-core/loader/multiboot_elfxx.c b/grub-core/loader/multiboot_elfxx.c
index 3e72c6caa..b76451f73 100644
--- a/grub-core/loader/multiboot_elfxx.c
+++ b/grub-core/loader/multiboot_elfxx.c
@@ -25,9 +25,9 @@
 # define Elf_Shdr              Elf32_Shdr
 # define Elf_Word              Elf32_Word
 # define Elf_Shnum             Elf32_Shnum
-# define grub_elf_get_shnum    grub_elf32_get_shnum
-# define grub_elf_get_shstrndx grub_elf32_get_shstrndx
-# define grub_elf_get_phnum    grub_elf32_get_phnum
+# define grub_multiboot_elf_get_shnum          grub_elf32_get_shnum
+# define grub_multiboot_elf_get_shstrndx       grub_elf32_get_shstrndx
+# define grub_multiboot_elf_get_phnum          grub_elf32_get_phnum
 #elif defined(MULTIBOOT_LOAD_ELF64)
 # define XX                    64
 # define E_MACHINE             MULTIBOOT_ELF64_MACHINE
@@ -37,9 +37,9 @@
 # define Elf_Shdr              Elf64_Shdr
 # define Elf_Word              Elf64_Word
 # define Elf_Shnum             Elf64_Shnum
-# define grub_elf_get_shnum    grub_elf64_get_shnum
-# define grub_elf_get_shstrndx grub_elf64_get_shstrndx
-# define grub_elf_get_phnum    grub_elf64_get_phnum
+# define grub_multiboot_elf_get_shnum          grub_elf64_get_shnum
+# define grub_multiboot_elf_get_shstrndx       grub_elf64_get_shstrndx
+# define grub_multiboot_elf_get_phnum          grub_elf64_get_phnum
 #else
 #error "I'm confused"
 #endif
@@ -87,15 +87,15 @@ CONCAT(grub_multiboot_load_elf, XX) (mbi_load_data_t *mld)
   if (ehdr->e_type != ET_EXEC && ehdr->e_type != ET_DYN)
     return grub_error (GRUB_ERR_UNKNOWN_OS, N_("this ELF file is not of the right type"));

-  err = grub_elf_get_shnum (ehdr, &shnum);
+  err = grub_multiboot_elf_get_shnum (ehdr, &shnum);
   if (err != GRUB_ERR_NONE)
     return err;

-  err = grub_elf_get_shstrndx (ehdr, &shstrndx);
+  err = grub_multiboot_elf_get_shstrndx (ehdr, &shstrndx);
   if (err != GRUB_ERR_NONE)
     return err;

-  err = grub_elf_get_phnum (ehdr, &phnum);
+  err = grub_multiboot_elf_get_phnum (ehdr, &phnum);
   if (err != GRUB_ERR_NONE)
     return err;

@@ -138,7 +138,7 @@ CONCAT(grub_multiboot_load_elf, XX) (mbi_load_data_t *mld)
                                                   load_size, mld->align ? mld->align : 1,

-      if (err)
+      if (err != GRUB_ERR_NONE)
         {
           grub_dprintf ("multiboot_loader", "Cannot allocate memory for OS image\n");
           return err;
@@ -173,7 +173,7 @@ CONCAT(grub_multiboot_load_elf, XX) (mbi_load_data_t *mld)
              err = grub_relocator_alloc_chunk_addr (GRUB_MULTIBOOT (relocator), &ch,
                                                     phdr(i)->p_paddr, phdr(i)->p_memsz);

-             if (err)
+             if (err != GRUB_ERR_NONE)
                {
                  grub_dprintf ("multiboot_loader", "Cannot allocate memory for OS image\n");
                  return err;
@@ -284,7 +284,7 @@ CONCAT(grub_multiboot_load_elf, XX) (mbi_load_data_t *mld)
                                                  sh->sh_size, sh->sh_addralign,
                                                  GRUB_RELOCATOR_PREFERENCE_NONE,
                                                  mld->avoid_efi_boot_services);
-         if (err)
+         if (err != GRUB_ERR_NONE)
            {
              grub_dprintf ("multiboot_loader", "Error loading shdr %d\n", i);
              return err;
@@ -322,6 +322,6 @@ CONCAT(grub_multiboot_load_elf, XX) (mbi_load_data_t *mld)
 #undef Elf_Shdr
 #undef Elf_Word
 #undef Elf_Shnum
-#undef grub_elf_get_shnum
-#undef grub_elf_get_shstrndx
-#undef grub_elf_get_phnum
+#undef grub_multiboot_elf_get_shnum
+#undef grub_multiboot_elf_get_shstrndx
+#undef grub_multiboot_elf_get_phnum


