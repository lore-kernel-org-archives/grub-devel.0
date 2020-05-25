Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jdAwM-00005j-Bw
	for mharc-grub-devel@gnu.org; Mon, 25 May 2020 07:06:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56376)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jacob.paul@64epicks.com>)
 id 1jdAwK-00005c-9c
 for grub-devel@gnu.org; Mon, 25 May 2020 07:06:40 -0400
Received: from 64epicks.com ([116.203.107.72]:51070)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jacob.paul@64epicks.com>)
 id 1jdAwI-0006U1-7y
 for grub-devel@gnu.org; Mon, 25 May 2020 07:06:40 -0400
Received: from [10.110.24.136] (unknown [195.58.121.248])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by 64epicks.com (Postfix) with ESMTPSA id 02145326FF30
 for <grub-devel@gnu.org>; Mon, 25 May 2020 13:06:30 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=64epicks.com; s=mail;
 t=1590404791; bh=/J+ACoRA8KjlqtDejmjYXlbx9BhYu7uFunAKS7dBybQ=;
 h=From:Subject:To:Date;
 b=iUkIUBgUofKOSi+jSsJQWCU6jiP7Dj3ZTeXhCmfFllFBBa5hLPCdwpSWjz+izGZTu
 taZ/mkqa2RWrQI5yBvvRjrODh2ObKpKDvA3q4gxQ5HCE5UDGdAiar0OFxUuaBeial6
 aY0Jkzi7kBW2j0xxdVmHNdP5Ym9SbbrC/T5YyBslj25T5mjqCgrAnJQBAboULXBb8h
 bmZ/zEZX7WhKLRTscdwmakE90rZPI08MrPQBLqn6jq/Tp/EieTc3yckN59YdWqX7XL
 iqPAqWDDzkSaAKk1djLuFJdiEvvT8yUJ0COnxQrX+JPpqkAY7BZn1Gs7kxcgoRXCT6
 PbP4Wb1EYrNWg==
From: Jacob Paul <jacob.paul@64epicks.com>
Subject: [PATCH v2] multiboot: Add support for program headers at "strange"
 locations
To: grub-devel@gnu.org
Message-ID: <7433d4ae-c65c-b440-1062-72c9250698eb@64epicks.com>
Date: Mon, 25 May 2020 13:06:33 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.8.1
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=116.203.107.72;
 envelope-from=jacob.paul@64epicks.com; helo=64epicks.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/05/25 07:06:34
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001, URIBL_BLOCKED=0.001 autolearn=_AUTOLEARN
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 25 May 2020 11:06:40 -0000

Currently, grub_multiboot_load_elf() will throw an error if
the program header is at a too high offset (since it would be outside
the allocated buffer space of MULTIBOOT_SEARCH bytes). It is understandable
why it does this, since 99.99% of all cases e_phoff has a value of 0x34 
or 0x40.
So, to be able to support a (uncommon) circumstance like this, the 
program header
can be loaded into a separate buffer if needed, and then freed at the end.
The only downside to this is that grub_multiboot_load_elf() must at 
every return
statement check if phdr_base is a separate buffer and if so de-allocate it.

Signed-off-by: Jacob Paul <jacob.paul@64epicks.com>
---

Changes in v2:
- Add line breaks to commit message as suggested by John Paul Adrian 
Glaubitz (for some reason the line breaks were removed by my MUA).
- Removed whitespace.

  grub-core/loader/multiboot_elfxx.c | 86 +++++++++++++++++++++++++-----
  1 file changed, 74 insertions(+), 12 deletions(-)

diff --git a/grub-core/loader/multiboot_elfxx.c 
b/grub-core/loader/multiboot_elfxx.c
index 70cd1db51..f6aa156a0 100644
--- a/grub-core/loader/multiboot_elfxx.c
+++ b/grub-core/loader/multiboot_elfxx.c
@@ -75,12 +75,37 @@ CONCAT(grub_multiboot_load_elf, XX) (mbi_load_data_t 
*mld)
    if (ehdr->e_type != ET_EXEC && ehdr->e_type != ET_DYN)
      return grub_error (GRUB_ERR_UNKNOWN_OS, N_("this ELF file is not 
of the right type"));

-  /* FIXME: Should we support program headers at strange locations?  */
+  /* Program header outside of the allocated buffer space. Weird, but 
just work around it by allocating a new buffer for it */
    if (ehdr->e_phoff + (grub_uint32_t) ehdr->e_phnum * 
ehdr->e_phentsize > MULTIBOOT_SEARCH)
-    return grub_error (GRUB_ERR_BAD_OS, "program header at a too high 
offset");
+    {
+      phdr_base = grub_malloc ((grub_size_t) ehdr->e_phnum * 
ehdr->e_phentsize);
+      if (!phdr_base)
+    return grub_errno;
+
+      if (grub_file_seek (mld->file, (grub_off_t) ehdr->e_phoff) == 
(grub_off_t) -1)
+        {
+          grub_free(phdr_base);
+          return grub_error (GRUB_ERR_BAD_OS, "invalid program header 
offset");
+        }
+
+      if (grub_file_read (mld->file, phdr_base, (grub_size_t) 
ehdr->e_phnum * ehdr->e_phentsize)
+      != (grub_ssize_t) ehdr->e_phnum * ehdr->e_phentsize)
+        {
+          grub_free (phdr_base);
+          if (!grub_errno)
+            grub_error (GRUB_ERR_FILE_READ_ERROR, N_("premature end of 
file %s"), mld->filename);
+          return grub_errno;
+        }
+    }
+  else
+    {
+      phdr_base = (char *) mld->buffer + ehdr->e_phoff;
+    }

-  phdr_base = (char *) mld->buffer + ehdr->e_phoff;
  #define phdr(i)			((Elf_Phdr *) (phdr_base + (i) * ehdr->e_phentsize))
+/* FIXME: find a better way to de-allocate phdr_base if an error occurs.
+    Putting this in front of every exit is probably not the prettiest 
solution */
+#define phdr_free() if ((grub_size_t) phdr_base != (grub_size_t) 
mld->buffer + ehdr->e_phoff) grub_free(phdr_base);

    mld->link_base_addr = ~0;

@@ -94,7 +119,10 @@ CONCAT(grub_multiboot_load_elf, XX) (mbi_load_data_t 
*mld)

  #ifdef MULTIBOOT_LOAD_ELF64
    if (highest_load >= 0x100000000)
-    return grub_error (GRUB_ERR_BAD_OS, "segment crosses 4 GiB border");
+    {
+      phdr_free();
+      return grub_error (GRUB_ERR_BAD_OS, "segment crosses 4 GiB border");
+    }
  #endif

    if (mld->relocatable)
@@ -107,7 +135,10 @@ CONCAT(grub_multiboot_load_elf, XX) 
(mbi_load_data_t *mld)
  		    mld->avoid_efi_boot_services);

        if (load_size > mld->max_addr || mld->min_addr > mld->max_addr - 
load_size)
-	return grub_error (GRUB_ERR_BAD_OS, "invalid min/max address and/or 
load size");
+        {
+          phdr_free();
+          return grub_error (GRUB_ERR_BAD_OS, "invalid min/max address 
and/or load size");
+        }

        err = grub_relocator_alloc_chunk_align (GRUB_MULTIBOOT 
(relocator), &ch,
  					      mld->min_addr, mld->max_addr - load_size,
@@ -117,6 +148,7 @@ CONCAT(grub_multiboot_load_elf, XX) (mbi_load_data_t 
*mld)
        if (err)
          {
            grub_dprintf ("multiboot_loader", "Cannot allocate memory 
for OS image\n");
+          phdr_free();
            return err;
          }

@@ -152,6 +184,7 @@ CONCAT(grub_multiboot_load_elf, XX) (mbi_load_data_t 
*mld)
  	      if (err)
  		{
  		  grub_dprintf ("multiboot_loader", "Cannot allocate memory for OS 
image\n");
+      phdr_free();
  		  return err;
  		}

@@ -162,7 +195,10 @@ CONCAT(grub_multiboot_load_elf, XX) 
(mbi_load_data_t *mld)
  	    {
  	      if (grub_file_seek (mld->file, (grub_off_t) phdr(i)->p_offset)
  		  == (grub_off_t) -1)
-		return grub_errno;
+    {
+      phdr_free();
+		  return grub_errno;
+    }

  	      if (grub_file_read (mld->file, (grub_uint8_t *) source + 
load_offset, phdr(i)->p_filesz)
  		  != (grub_ssize_t) phdr(i)->p_filesz)
@@ -170,6 +206,7 @@ CONCAT(grub_multiboot_load_elf, XX) (mbi_load_data_t 
*mld)
  		  if (!grub_errno)
  		    grub_error (GRUB_ERR_FILE_READ_ERROR, N_("premature end of file 
%s"),
  				mld->filename);
+      phdr_free();
  		  return grub_errno;
  		}
  	    }
@@ -191,19 +228,28 @@ CONCAT(grub_multiboot_load_elf, XX) 
(mbi_load_data_t *mld)
    /* We still in 32-bit mode.  */
    if ((ehdr->e_entry - phdr(i)->p_vaddr)
        + phdr(i)->p_paddr < 0xffffffff80000000ULL)
-    return grub_error (GRUB_ERR_BAD_OS, "invalid entry point for ELF64");
+    {
+      phdr_free();
+      return grub_error (GRUB_ERR_BAD_OS, "invalid entry point for ELF64");
+    }
  # else
    /* We still in 32-bit mode.  */
    if ((ehdr->e_entry - phdr(i)->p_vaddr)
        + phdr(i)->p_paddr > 0xffffffff)
-    return grub_error (GRUB_ERR_BAD_OS, "invalid entry point for ELF64");
+    {
+      phdr_free();
+      return grub_error (GRUB_ERR_BAD_OS, "invalid entry point for ELF64");
+    }
  # endif
  #endif
  	break;
        }

    if (i == ehdr->e_phnum)
-    return grub_error (GRUB_ERR_BAD_OS, "entry point isn't in a segment");
+    {
+      phdr_free();
+      return grub_error (GRUB_ERR_BAD_OS, "entry point isn't in a 
segment");
+    }

  #if defined (__i386__) || defined (__x86_64__)

@@ -219,11 +265,15 @@ CONCAT(grub_multiboot_load_elf, XX) 
(mbi_load_data_t *mld)

        shdr = grub_malloc ((grub_uint32_t) ehdr->e_shnum * 
ehdr->e_shentsize);
        if (!shdr)
-	return grub_errno;
+  {
+    phdr_free();
+	  return grub_errno;
+  }

        if (grub_file_seek (mld->file, ehdr->e_shoff) == (grub_off_t) -1)
  	{
  	  grub_free (shdr);
+    phdr_free();
  	  return grub_errno;
  	}

@@ -233,6 +283,7 @@ CONCAT(grub_multiboot_load_elf, XX) (mbi_load_data_t 
*mld)
  	  if (!grub_errno)
  	    grub_error (GRUB_ERR_FILE_READ_ERROR, N_("premature end of file %s"),
  			mld->filename);
+    phdr_free();
  	  return grub_errno;
  	}

@@ -244,7 +295,10 @@ CONCAT(grub_multiboot_load_elf, XX) 
(mbi_load_data_t *mld)
  	  grub_addr_t target;

  	  if (mld->mbi_ver >= 2 && (sh->sh_type == SHT_REL || sh->sh_type == 
SHT_RELA))
-	    return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET, "ELF files with 
relocs are not supported yet");
+      {
+        phdr_free();
+	      return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET, "ELF files with 
relocs are not supported yet");
+      }

  	  /* This section is a loaded section,
  	     so we don't care.  */
@@ -263,13 +317,17 @@ CONCAT(grub_multiboot_load_elf, XX) 
(mbi_load_data_t *mld)
  	  if (err)
  	    {
  	      grub_dprintf ("multiboot_loader", "Error loading shdr %d\n", i);
+        phdr_free();
  	      return err;
  	    }
  	  src = get_virtual_current_address (ch);
  	  target = get_physical_target_address (ch);

  	  if (grub_file_seek (mld->file, sh->sh_offset) == (grub_off_t) -1)
-	    return grub_errno;
+      {
+        phdr_free();
+	      return grub_errno;
+      }

            if (grub_file_read (mld->file, src, sh->sh_size)
                != (grub_ssize_t) sh->sh_size)
@@ -277,6 +335,7 @@ CONCAT(grub_multiboot_load_elf, XX) (mbi_load_data_t 
*mld)
  	      if (!grub_errno)
  		grub_error (GRUB_ERR_FILE_READ_ERROR, N_("premature end of file %s"),
  			    mld->filename);
+        phdr_free();
  	      return grub_errno;
  	    }
  	  sh->sh_addr = target;
@@ -285,7 +344,10 @@ CONCAT(grub_multiboot_load_elf, XX) 
(mbi_load_data_t *mld)
  				    ehdr->e_shstrndx, shdr);
      }

+  phdr_free();
+
  #undef phdr
+#undef phdr_free

    return grub_errno;
  }
-- 
2.26.2


