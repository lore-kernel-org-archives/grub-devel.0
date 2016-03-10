Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ae7id-0000aK-5W
	for mharc-grub-devel@gnu.org; Thu, 10 Mar 2016 16:02:03 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39008)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ae7Pz-0003G9-7u
	for grub-devel@gnu.org; Thu, 10 Mar 2016 15:42:50 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ae7Pv-00046s-7G
	for grub-devel@gnu.org; Thu, 10 Mar 2016 15:42:47 -0500
Received: from mail-wm0-x243.google.com ([2a00:1450:400c:c09::243]:33936)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ae7Pu-00046N-LI
	for grub-devel@gnu.org; Thu, 10 Mar 2016 15:42:43 -0500
Received: by mail-wm0-x243.google.com with SMTP id p65so413607wmp.1
	for <grub-devel@gnu.org>; Thu, 10 Mar 2016 12:42:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc; bh=JUoAv4tEtv1nZc90GlJmhJ3o6UI/nmvA93UBCngCc08=;
	b=kXbaTBsBEoQofvWkbvAYgZIz8xJLoJmXJJF+bbEjSl4/C4rPULWZb1WwbmSwGCxswq
	2mnL2t1lnKfvew71mbHkEcjhGdkhzg+Jc6mHzMvSRYNOXb1pjYY1ADiqxVQzL8o0EX9o
	0lTw2SimxK4DPkobAtmzEkzKi9H2ZL92lAYkdkdp1AQvhZIELSXvStA/dD6hj8YhlPPQ
	ho1pTMvxfxCs93ADSRd1cDZgCVFjIkmcnZbXKQ6JRjm38XZeI5Nz6EembOfyD1xOAH74
	tK+xwtvPkcP9S6yunS7t6nusQLNfygXAlCtHcorjdwqZJ2oo0itHqwjvvRE1h5ejuZJw
	NSww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc;
	bh=JUoAv4tEtv1nZc90GlJmhJ3o6UI/nmvA93UBCngCc08=;
	b=PgVQUaIT5O+Gl9Z0eiIUJME+GpSRp+fXFv+v1/W+Tbi8W1wJWc1P6CsUtON5O6qUaK
	s4GtGMvkm4hhYiBMrIkH7OpVumih6F6H1Cqv+cxanYnhUEi8u1dbxntGKY/J0V6RzsUY
	34PJHyGKnxZvxTdJPlLJsHdK/vPT1gB2z+fQRVEYbhVBItCO3bA+vVsFd4v1DCwdn6xO
	JYwAH8GMYLKTZhlCHTd2faDGChScUP8mcWt+0Rw3VEQoy0lsLx+FCuRaFJQdwzoXEKjq
	QVXPT49+TqGgmskOPjPX//SJbXpAbvfFoz/K/4WDw89xJS2RUyjgz1pROGwJhym2TP7S
	+6tg==
X-Gm-Message-State: AD7BkJKlA1qplO3HeY/52pHSQo3Xfe7Q/Hy1pu66YbsnH+JtzNThVZDPBSh2j2uYBXMcq4U73a8kGx/Sk0a6Pg==
MIME-Version: 1.0
X-Received: by 10.194.60.20 with SMTP id d20mr6571757wjr.109.1457642561902;
	Thu, 10 Mar 2016 12:42:41 -0800 (PST)
Received: by 10.28.22.211 with HTTP; Thu, 10 Mar 2016 12:42:41 -0800 (PST)
In-Reply-To: <56D93088.6090806@suse.com>
References: <1456937500-7855-1-git-send-email-daniel.kiper@oracle.com>
	<1456937500-7855-5-git-send-email-daniel.kiper@oracle.com>
	<56D93088.6090806@suse.com>
Date: Thu, 10 Mar 2016 21:42:41 +0100
Message-ID: <CAEaD8JNSiFL140sRzy34w=BS7xGFwF1SwqSCW5SOEgrna7e5XA@mail.gmail.com>
Subject: Re: [GRUB2 PATCH v3 4/4] multiboot2: Add support for relocatable
	images
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: Juergen Gross <jgross@suse.com>
Content-Type: multipart/alternative; boundary=047d7b86c8da1ca2ae052db7db7f
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::243
X-Mailman-Approved-At: Thu, 10 Mar 2016 16:02:02 -0500
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>,
	"eric.snowberg@oracle.com" <eric.snowberg@oracle.com>,
	"arvidjaar@gmail.com" <arvidjaar@gmail.com>,
	"andrew.cooper3@citrix.com" <andrew.cooper3@citrix.com>,
	Daniel Kiper <daniel.kiper@oracle.com>,
	"cardoe@cardoe.com" <cardoe@cardoe.com>,
	"pgnet.dev@gmail.com" <pgnet.dev@gmail.com>,
	"roy.franz@linaro.org" <roy.franz@linaro.org>,
	"ning.sun@intel.com" <ning.sun@intel.com>,
	"david.vrabel@citrix.com" <david.vrabel@citrix.com>,
	"jbeulich@suse.com" <jbeulich@suse.com>,
	"stefano.stabellini@eu.citrix.com" <stefano.stabellini@eu.citrix.com>,
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
	"qiaowei.ren@intel.com" <qiaowei.ren@intel.com>,
	"richard.l.maliszewski@intel.com" <richard.l.maliszewski@intel.com>,
	"gang.wei@intel.com" <gang.wei@intel.com>,
	"fu.wei@linaro.org" <fu.wei@linaro.org>,
	"seth.goldberg@oracle.com" <seth.goldberg@oracle.com>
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
X-List-Received-Date: Thu, 10 Mar 2016 20:42:51 -0000

--047d7b86c8da1ca2ae052db7db7f
Content-Type: text/plain; charset=UTF-8

On Friday, March 4, 2016, Juergen Gross <jgross@suse.com> wrote:

> On 02/03/16 17:51, Daniel Kiper wrote:
> > Currently multiboot2 protocol loads image exactly at address specified in
> > ELF or multiboot2 header. This solution works quite well on legacy BIOS
> > platforms. It is possible because memory regions are placed at
> predictable
> > addresses (though I was not able to find any spec which says that it is
> > strong requirement, so, it looks that it is just a goodwill of hardware
> > designers). However, EFI platforms are more volatile. Even if required
> > memory regions live at specific addresses then they are sometimes simply
> > not free (e.g. used by boot/runtime services on Dell PowerEdge R820 and
> > OVMF). This means that you are not able to simply set up final image
> > destination on build time. You have to provide method to relocate image
> > contents to real load address which is usually different than load
> address
> > specified in ELF and multiboot2 headers.
> >
> > This patch provides all needed machinery to do self relocation in image
> code.
> > First of all GRUB2 reads min_addr (min. load addr), max_addr (max. load
> addr),
> > align (required image alignment), preference (it says which memory
> regions are
> > preferred by image, e.g. none, low, high) from
> multiboot_header_tag_relocatable
> > header tag contained in binary. Later loader tries to fulfill request
> (not only
> > that one) and if it succeeds then it informs image about real load
> address via
> > multiboot_tag_base_addr tag. At this stage GRUB2 role is finished.
> Starting
> > from now executable must cope with relocations itself using whole static
> > and dynamic knowledge provided by boot loader.
> >
> > This patch does not provide functionality which could do relocations
> using
> > ELF relocation data. However, I was asked by Konrad Rzeszutek Wilk and
> Vladimir
> > 'phcoder' Serbinenko to investigate that thing. It looks that relevant
> machinery
> > could be added to existing code (including this patch) without huge
> effort.
> > Additionally, ELF relocation could live in parallel with self relocation
> provided
> > by this patch. However, during research I realized that first of all we
> should
> > establish the details how ELF relocatable image should look like and how
> it should
> > be build. At least to build proper test/example files.
> >
> > As I saw multiboot2 protocol is able to consume ET_EXEC and ET_DYN ELF
> files.
> > Potentially we can use ET_DYN file type. It can be build with gcc/ld
> -pie option.
> > However, it contains a lot of unneeded stuff (e.g. INTERP, DYNAMIC,
> GNU_EH_FRAME
> > program headers) and it could be quite difficult to drop them (Hmmm...
> Is it
> > possible to build it properly with custom ld script?). So, I have
> checked ET_EXEC
> > file type. Sadly in this case linker by default resolves all local
> symbol relocations
> > and removes relocation related sections. Fortunately it is possible to
> leave them
> > as is with simple -q/--emit-relocs ld option. However, output file is
> quite fragile
> > and any operation on it should be done with great care (e.g. strip
> should be called
> > with --strip-unneeded option). So, this solution is not perfect too. It
> means that
> > maybe we should look for better solution. However, I think that we
> should not use
> > any custom tools and focus on functionalities provided by compiler and
> binutils.
> > In this context ld scripts looks quite promising but maybe you have
> better solutions.
> > So, what do you think about that?
> >
> > This patch was tested with Xen image which uses that functionality.
> However, this Xen
> > feature is still under development and new patchset will be released in
> about 3-4 weeks.
> >
> > Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com <javascript:;>>
> > ---
> > v3 - suggestions/fixes:
> >    - reduce number of casts
> >      (suggested by Konrad Rzeszutek Wilk),
> >    - remove unneeded space at the end of line
> >      (suggested by Konrad Rzeszutek Wilk),
> >    - improve commit message
> >      (suggested by Konrad Rzeszutek Wilk).
> > ---
> >  grub-core/loader/i386/multiboot_mbi.c |    6 ++-
> >  grub-core/loader/multiboot.c          |   12 ++++--
> >  grub-core/loader/multiboot_elfxx.c    |   28 ++++++++++----
> >  grub-core/loader/multiboot_mbi2.c     |   65
> ++++++++++++++++++++++++++++++---
> >  include/grub/multiboot.h              |    4 +-
> >  include/multiboot2.h                  |   24 ++++++++++++
> >  6 files changed, 120 insertions(+), 19 deletions(-)
> >
> > diff --git a/grub-core/loader/i386/multiboot_mbi.c
> b/grub-core/loader/i386/multiboot_mbi.c
> > index f60b702..4fc83ed 100644
> > --- a/grub-core/loader/i386/multiboot_mbi.c
> > +++ b/grub-core/loader/i386/multiboot_mbi.c
> > @@ -72,7 +72,8 @@ load_kernel (grub_file_t file, const char *filename,
> >    grub_err_t err;
> >    if (grub_multiboot_quirks & GRUB_MULTIBOOT_QUIRK_BAD_KLUDGE)
> >      {
> > -      err = grub_multiboot_load_elf (file, filename, buffer);
> > +      err = grub_multiboot_load_elf (file, filename, buffer, 0, 0, 0, 0,
> > +                                  GRUB_RELOCATOR_PREFERENCE_NONE, NULL,
> 0);
>
> Uuh, really? You are adding 7 parameters for the relocatable case.
> Wouldn't it make more sense to have some kind of structure containing
> the data you need for relocatable images and pass the pointer to that
> structure or NULL in the case of non-relocatable images (or have a
> default structure for the non-relocatable case)?
>
I second this. Feel free to encapsulate more image-related stuff into same
structure

>
>
> Juergen
>
> >        if (err == GRUB_ERR_NONE) {
> >       return GRUB_ERR_NONE;
> >        }
> > @@ -121,7 +122,8 @@ load_kernel (grub_file_t file, const char *filename,
> >        return GRUB_ERR_NONE;
> >      }
> >
> > -  return grub_multiboot_load_elf (file, filename, buffer);
> > +  return grub_multiboot_load_elf (file, filename, buffer, 0, 0, 0, 0,
> > +                               GRUB_RELOCATOR_PREFERENCE_NONE, NULL, 0);
> >  }
> >
> >  static struct multiboot_header *
> > diff --git a/grub-core/loader/multiboot.c b/grub-core/loader/multiboot.c
> > index 18038fd..c0f51b6 100644
> > --- a/grub-core/loader/multiboot.c
> > +++ b/grub-core/loader/multiboot.c
> > @@ -208,12 +208,18 @@ static grub_uint64_t highest_load;
> >  /* Load ELF32 or ELF64.  */
> >  grub_err_t
> >  grub_multiboot_load_elf (grub_file_t file, const char *filename,
> > -                      void *buffer)
> > +                      void *buffer, int relocatable, grub_uint32_t
> min_addr,
> > +                      grub_uint32_t max_addr, grub_size_t align,
> grub_uint32_t preference,
> > +                      grub_uint32_t *base_addr, int
> avoid_efi_boot_services)
> >  {
> >    if (grub_multiboot_is_elf32 (buffer))
> > -    return grub_multiboot_load_elf32 (file, filename, buffer);
> > +    return grub_multiboot_load_elf32 (file, filename, buffer,
> relocatable,
> > +                                   min_addr, max_addr, align,
> preference,
> > +                                   base_addr, avoid_efi_boot_services);
> >    else if (grub_multiboot_is_elf64 (buffer))
> > -    return grub_multiboot_load_elf64 (file, filename, buffer);
> > +    return grub_multiboot_load_elf64 (file, filename, buffer,
> relocatable,
> > +                                   min_addr, max_addr, align,
> preference,
> > +                                   base_addr, avoid_efi_boot_services);
> >
> >    return grub_error (GRUB_ERR_UNKNOWN_OS, N_("invalid arch-dependent
> ELF magic"));
> >  }
> > diff --git a/grub-core/loader/multiboot_elfxx.c
> b/grub-core/loader/multiboot_elfxx.c
> > index e3a39b6..0c01569 100644
> > --- a/grub-core/loader/multiboot_elfxx.c
> > +++ b/grub-core/loader/multiboot_elfxx.c
> > @@ -51,7 +51,10 @@ CONCAT(grub_multiboot_is_elf, XX) (void *buffer)
> >  }
> >
> >  static grub_err_t
> > -CONCAT(grub_multiboot_load_elf, XX) (grub_file_t file, const char
> *filename, void *buffer)
> > +CONCAT(grub_multiboot_load_elf, XX) (grub_file_t file, const char
> *filename,
> > +                                  void *buffer, int relocatable,
> grub_uint32_t min_addr,
> > +                                  grub_uint32_t max_addr, grub_size_t
> align, grub_uint32_t preference,
> > +                                  grub_uint32_t *base_addr, int
> avoid_efi_boot_services)
> >  {
> >    Elf_Ehdr *ehdr = (Elf_Ehdr *) buffer;
> >    char *phdr_base;
> > @@ -89,19 +92,30 @@ CONCAT(grub_multiboot_load_elf, XX) (grub_file_t
> file, const char *filename, voi
> >         if (phdr(i)->p_paddr + phdr(i)->p_memsz > highest_load)
> >           highest_load = phdr(i)->p_paddr + phdr(i)->p_memsz;
> >
> > -       grub_dprintf ("multiboot_loader", "segment %d: paddr=0x%lx,
> memsz=0x%lx, vaddr=0x%lx\n",
> > -                     i, (long) phdr(i)->p_paddr, (long)
> phdr(i)->p_memsz, (long) phdr(i)->p_vaddr);
> > +       grub_dprintf ("multiboot_loader", "segment %d: paddr=0x%lx,
> memsz=0x%lx, vaddr=0x%lx,"
> > +                     "align=0x%lx, relocatable=%d,
> avoid_efi_boot_services=%d\n", i,
> > +                     (long) phdr(i)->p_paddr, (long) phdr(i)->p_memsz,
> (long) phdr(i)->p_vaddr,
> > +                     (long) align, relocatable,
> avoid_efi_boot_services);
> >
> >         {
> >           grub_relocator_chunk_t ch;
> > -         err = grub_relocator_alloc_chunk_addr
> (grub_multiboot_relocator,
> > -                                                &ch, phdr(i)->p_paddr,
> > -                                                phdr(i)->p_memsz);
> > +
> > +         if (relocatable)
> > +           err = grub_relocator_alloc_chunk_align
> (grub_multiboot_relocator, &ch,
> > +                                                   min_addr, max_addr -
> phdr(i)->p_memsz,
> > +                                                   phdr(i)->p_memsz,
> align ? align : 1,
> > +                                                   preference,
> avoid_efi_boot_services);
> > +         else
> > +           err = grub_relocator_alloc_chunk_addr
> (grub_multiboot_relocator,
> > +                                                  &ch, phdr(i)->p_paddr,
> > +                                                  phdr(i)->p_memsz);
> >           if (err)
> >             {
> >               grub_dprintf ("multiboot_loader", "Error loading phdr
> %d\n", i);
> >               return err;
> >             }
> > +         if (base_addr)
> > +           *base_addr = get_physical_target_address (ch);
> >           source = get_virtual_current_address (ch);
> >         }
> >
> > @@ -208,7 +222,7 @@ CONCAT(grub_multiboot_load_elf, XX) (grub_file_t
> file, const char *filename, voi
> >                                                   + 1, sh->sh_size,
> >                                                   sh->sh_addralign,
> >
>  GRUB_RELOCATOR_PREFERENCE_NONE,
> > -                                                 0);
> > +
>  avoid_efi_boot_services);
> >           if (err)
> >             {
> >               grub_dprintf ("multiboot_loader", "Error loading shdr
> %d\n", i);
> > diff --git a/grub-core/loader/multiboot_mbi2.c
> b/grub-core/loader/multiboot_mbi2.c
> > index ce68f48..03725a1 100644
> > --- a/grub-core/loader/multiboot_mbi2.c
> > +++ b/grub-core/loader/multiboot_mbi2.c
> > @@ -68,6 +68,7 @@ static grub_size_t elf_sec_num, elf_sec_entsize;
> >  static unsigned elf_sec_shstrndx;
> >  static void *elf_sections;
> >  static int keep_bs = 0;
> > +static grub_uint32_t base_addr = 0;
> >
> >  void
> >  grub_multiboot_add_elfsyms (grub_size_t num, grub_size_t entsize,
> > @@ -107,11 +108,14 @@ grub_multiboot_load (grub_file_t file, const char
> *filename)
> >    grub_err_t err;
> >    struct multiboot_header_tag *tag;
> >    struct multiboot_header_tag_address *addr_tag = NULL;
> > -  int entry_specified = 0, efi_entry_specified = 0;
> > +  struct multiboot_header_tag_relocatable *rel_tag;
> > +  int entry_specified = 0, efi_entry_specified = 0, relocatable = 0;
> >    grub_addr_t entry = 0, efi_entry = 0;
> > -  grub_uint32_t console_required = 0;
> > +  grub_uint32_t console_required = 0, min_addr = 0;
> > +  grub_uint32_t max_addr = 0, preference =
> GRUB_RELOCATOR_PREFERENCE_NONE;
> >    struct multiboot_header_tag_framebuffer *fbtag = NULL;
> >    int accepted_consoles = GRUB_MULTIBOOT_CONSOLE_EGA_TEXT;
> > +  grub_size_t align = 0;
> >
> >    buffer = grub_malloc (MULTIBOOT_SEARCH);
> >    if (!buffer)
> > @@ -174,6 +178,7 @@ grub_multiboot_load (grub_file_t file, const char
> *filename)
> >             case MULTIBOOT_TAG_TYPE_EFI_BS:
> >             case MULTIBOOT_TAG_TYPE_EFI32_IH:
> >             case MULTIBOOT_TAG_TYPE_EFI64_IH:
> > +           case MULTIBOOT_TAG_TYPE_BASE_ADDR:
> >               break;
> >
> >             default:
> > @@ -215,6 +220,27 @@ grub_multiboot_load (grub_file_t file, const char
> *filename)
> >       accepted_consoles |= GRUB_MULTIBOOT_CONSOLE_FRAMEBUFFER;
> >       break;
> >
> > +      case MULTIBOOT_HEADER_TAG_RELOCATABLE:
> > +     relocatable = 1;
> > +     rel_tag = (struct multiboot_header_tag_relocatable *) tag;
> > +     min_addr = rel_tag->min_addr;
> > +     max_addr = rel_tag->max_addr;
> > +     align = rel_tag->align;
> > +     switch (rel_tag->preference)
> > +       {
> > +       case MULTIBOOT_LOAD_PREFERENCE_LOW:
> > +         preference = GRUB_RELOCATOR_PREFERENCE_LOW;
> > +         break;
> > +
> > +       case MULTIBOOT_LOAD_PREFERENCE_HIGH:
> > +         preference = GRUB_RELOCATOR_PREFERENCE_HIGH;
> > +         break;
> > +
> > +       default:
> > +         preference = GRUB_RELOCATOR_PREFERENCE_NONE;
> > +       }
> > +     break;
> > +
> >       /* GRUB always page-aligns modules.  */
> >        case MULTIBOOT_HEADER_TAG_MODULE_ALIGN:
> >       break;
> > @@ -260,15 +286,22 @@ grub_multiboot_load (grub_file_t file, const char
> *filename)
> >        else
> >       code_size = load_size;
> >
> > -      err = grub_relocator_alloc_chunk_addr (grub_multiboot_relocator,
> > -                                          &ch, load_addr,
> > -                                          code_size);
> > +      if (relocatable)
> > +     err = grub_relocator_alloc_chunk_align (grub_multiboot_relocator,
> &ch,
> > +                                             min_addr, max_addr -
> code_size,
> > +                                             code_size, align ? align :
> 1,
> > +                                             preference, keep_bs);
> > +      else
> > +     err = grub_relocator_alloc_chunk_addr (grub_multiboot_relocator,
> > +                                            &ch, load_addr,
> > +                                            code_size);
> >        if (err)
> >       {
> >         grub_dprintf ("multiboot_loader", "Error loading aout kludge\n");
> >         grub_free (buffer);
> >         return err;
> >       }
> > +      base_addr = get_physical_target_address (ch);
> >        source = get_virtual_current_address (ch);
> >
> >        if ((grub_file_seek (file, offset)) == (grub_off_t) -1)
> > @@ -290,7 +323,9 @@ grub_multiboot_load (grub_file_t file, const char
> *filename)
> >      }
> >    else
> >      {
> > -      err = grub_multiboot_load_elf (file, filename, buffer);
> > +      err = grub_multiboot_load_elf (file, filename, buffer,
> > +                                  relocatable, min_addr, max_addr,
> > +                                  align, preference, &base_addr,
> keep_bs);
> >        if (err)
> >       {
> >         grub_free (buffer);
> > @@ -303,6 +338,14 @@ grub_multiboot_load (grub_file_t file, const char
> *filename)
> >    else if (entry_specified)
> >      grub_multiboot_payload_eip = entry;
> >
> > +  if (relocatable)
> > +    {
> > +      if (base_addr > min_addr)
> > +     grub_multiboot_payload_eip += base_addr - min_addr;
> > +      else
> > +     grub_multiboot_payload_eip -= min_addr - base_addr;
> > +    }
> > +
> >    if (fbtag)
> >      err = grub_multiboot_set_console
> (GRUB_MULTIBOOT_CONSOLE_FRAMEBUFFER,
> >                                     accepted_consoles,
> > @@ -409,6 +452,7 @@ grub_multiboot_get_mbi_size (void)
> >                + grub_get_multiboot_mmap_count ()
> >                * sizeof (struct multiboot_mmap_entry)),
> MULTIBOOT_TAG_ALIGN)
> >      + ALIGN_UP (sizeof (struct multiboot_tag_framebuffer),
> MULTIBOOT_TAG_ALIGN)
> > +    + ALIGN_UP (sizeof (struct multiboot_tag_base_addr),
> MULTIBOOT_TAG_ALIGN)
> >  #ifdef GRUB_MACHINE_EFI
> >  #ifdef __i386__
> >      + ALIGN_UP (sizeof (struct multiboot_tag_efi32),
> MULTIBOOT_TAG_ALIGN)
> > @@ -698,6 +742,15 @@ grub_multiboot_make_mbi (grub_uint32_t *target)
> >    ptrorig += (2 * sizeof (grub_uint32_t)) / sizeof
> (grub_properly_aligned_t);
> >
> >    {
> > +    struct multiboot_tag_base_addr *tag = (struct
> multiboot_tag_base_addr *) ptrorig;
> > +    tag->type = MULTIBOOT_TAG_TYPE_BASE_ADDR;
> > +    tag->size = sizeof (struct multiboot_tag_base_addr);
> > +    tag->base_addr = base_addr;
> > +    ptrorig += ALIGN_UP (tag->size, MULTIBOOT_TAG_ALIGN)
> > +       / sizeof (grub_properly_aligned_t);
> > +  }
> > +
> > +  {
> >      struct multiboot_tag_string *tag = (struct multiboot_tag_string *)
> ptrorig;
> >      tag->type = MULTIBOOT_TAG_TYPE_CMDLINE;
> >      tag->size = sizeof (struct multiboot_tag_string) + cmdline_size;
> > diff --git a/include/grub/multiboot.h b/include/grub/multiboot.h
> > index e13c084..ec322b0 100644
> > --- a/include/grub/multiboot.h
> > +++ b/include/grub/multiboot.h
> > @@ -94,7 +94,9 @@ grub_multiboot_load (grub_file_t file, const char
> *filename);
> >  /* Load ELF32 or ELF64.  */
> >  grub_err_t
> >  grub_multiboot_load_elf (grub_file_t file, const char *filename,
> > -                      void *buffer);
> > +                      void *buffer, int relocatable, grub_uint32_t
> min_addr,
> > +                      grub_uint32_t max_addr, grub_size_t align,
> grub_uint32_t preference,
> > +                      grub_uint32_t *base_addr, int
> avoid_efi_boot_services);
> >  extern grub_size_t grub_multiboot_pure_size;
> >  extern grub_size_t grub_multiboot_alloc_mbi;
> >  extern grub_uint32_t grub_multiboot_payload_eip;
> > diff --git a/include/multiboot2.h b/include/multiboot2.h
> > index 36a174f..c09bdbc 100644
> > --- a/include/multiboot2.h
> > +++ b/include/multiboot2.h
> > @@ -62,6 +62,7 @@
> >  #define MULTIBOOT_TAG_TYPE_EFI_BS            18
> >  #define MULTIBOOT_TAG_TYPE_EFI32_IH          19
> >  #define MULTIBOOT_TAG_TYPE_EFI64_IH          20
> > +#define MULTIBOOT_TAG_TYPE_BASE_ADDR         21
> >
> >  #define MULTIBOOT_HEADER_TAG_END  0
> >  #define MULTIBOOT_HEADER_TAG_INFORMATION_REQUEST  1
> > @@ -72,11 +73,16 @@
> >  #define MULTIBOOT_HEADER_TAG_MODULE_ALIGN  6
> >  #define MULTIBOOT_HEADER_TAG_EFI_BS  7
> >  #define MULTIBOOT_HEADER_TAG_ENTRY_ADDRESS_EFI64  9
> > +#define MULTIBOOT_HEADER_TAG_RELOCATABLE  10
> >
> >  #define MULTIBOOT_ARCHITECTURE_I386  0
> >  #define MULTIBOOT_ARCHITECTURE_MIPS32  4
> >  #define MULTIBOOT_HEADER_TAG_OPTIONAL 1
> >
> > +#define MULTIBOOT_LOAD_PREFERENCE_NONE 0
> > +#define MULTIBOOT_LOAD_PREFERENCE_LOW 1
> > +#define MULTIBOOT_LOAD_PREFERENCE_HIGH 2
> > +
> >  #define MULTIBOOT_CONSOLE_FLAGS_CONSOLE_REQUIRED 1
> >  #define MULTIBOOT_CONSOLE_FLAGS_EGA_TEXT_SUPPORTED 2
> >
> > @@ -161,6 +167,17 @@ struct multiboot_header_tag_module_align
> >    multiboot_uint32_t size;
> >  };
> >
> > +struct multiboot_header_tag_relocatable
> > +{
> > +  multiboot_uint16_t type;
> > +  multiboot_uint16_t flags;
> > +  multiboot_uint32_t size;
> > +  multiboot_uint32_t min_addr;
> > +  multiboot_uint32_t max_addr;
> > +  multiboot_uint32_t align;
> > +  multiboot_uint32_t preference;
> > +};
> > +
> >  struct multiboot_color
> >  {
> >    multiboot_uint8_t red;
> > @@ -387,6 +404,13 @@ struct multiboot_tag_efi64_ih
> >    multiboot_uint64_t pointer;
> >  };
> >
> > +struct multiboot_tag_base_addr
> > +{
> > +  multiboot_uint32_t type;
> > +  multiboot_uint32_t size;
> > +  multiboot_uint32_t base_addr;
> > +};
> > +
> >  #endif /* ! ASM_FILE */
> >
> >  #endif /* ! MULTIBOOT_HEADER */
> >
>
>

-- 
Regards
Vladimir 'phcoder' Serbinenko

--047d7b86c8da1ca2ae052db7db7f
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br>On Friday, March 4, 2016, Juergen Gross &lt;<a href=3D"mailto:jgros=
s@suse.com">jgross@suse.com</a>&gt; wrote:<br><blockquote class=3D"gmail_qu=
ote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex=
">On 02/03/16 17:51, Daniel Kiper wrote:<br>
&gt; Currently multiboot2 protocol loads image exactly at address specified=
 in<br>
&gt; ELF or multiboot2 header. This solution works quite well on legacy BIO=
S<br>
&gt; platforms. It is possible because memory regions are placed at predict=
able<br>
&gt; addresses (though I was not able to find any spec which says that it i=
s<br>
&gt; strong requirement, so, it looks that it is just a goodwill of hardwar=
e<br>
&gt; designers). However, EFI platforms are more volatile. Even if required=
<br>
&gt; memory regions live at specific addresses then they are sometimes simp=
ly<br>
&gt; not free (e.g. used by boot/runtime services on Dell PowerEdge R820 an=
d<br>
&gt; OVMF). This means that you are not able to simply set up final image<b=
r>
&gt; destination on build time. You have to provide method to relocate imag=
e<br>
&gt; contents to real load address which is usually different than load add=
ress<br>
&gt; specified in ELF and multiboot2 headers.<br>
&gt;<br>
&gt; This patch provides all needed machinery to do self relocation in imag=
e code.<br>
&gt; First of all GRUB2 reads min_addr (min. load addr), max_addr (max. loa=
d addr),<br>
&gt; align (required image alignment), preference (it says which memory reg=
ions are<br>
&gt; preferred by image, e.g. none, low, high) from multiboot_header_tag_re=
locatable<br>
&gt; header tag contained in binary. Later loader tries to fulfill request =
(not only<br>
&gt; that one) and if it succeeds then it informs image about real load add=
ress via<br>
&gt; multiboot_tag_base_addr tag. At this stage GRUB2 role is finished. Sta=
rting<br>
&gt; from now executable must cope with relocations itself using whole stat=
ic<br>
&gt; and dynamic knowledge provided by boot loader.<br>
&gt;<br>
&gt; This patch does not provide functionality which could do relocations u=
sing<br>
&gt; ELF relocation data. However, I was asked by Konrad Rzeszutek Wilk and=
 Vladimir<br>
&gt; &#39;phcoder&#39; Serbinenko to investigate that thing. It looks that =
relevant machinery<br>
&gt; could be added to existing code (including this patch) without huge ef=
fort.<br>
&gt; Additionally, ELF relocation could live in parallel with self relocati=
on provided<br>
&gt; by this patch. However, during research I realized that first of all w=
e should<br>
&gt; establish the details how ELF relocatable image should look like and h=
ow it should<br>
&gt; be build. At least to build proper test/example files.<br>
&gt;<br>
&gt; As I saw multiboot2 protocol is able to consume ET_EXEC and ET_DYN ELF=
 files.<br>
&gt; Potentially we can use ET_DYN file type. It can be build with gcc/ld -=
pie option.<br>
&gt; However, it contains a lot of unneeded stuff (e.g. INTERP, DYNAMIC, GN=
U_EH_FRAME<br>
&gt; program headers) and it could be quite difficult to drop them (Hmmm...=
 Is it<br>
&gt; possible to build it properly with custom ld script?). So, I have chec=
ked ET_EXEC<br>
&gt; file type. Sadly in this case linker by default resolves all local sym=
bol relocations<br>
&gt; and removes relocation related sections. Fortunately it is possible to=
 leave them<br>
&gt; as is with simple -q/--emit-relocs ld option. However, output file is =
quite fragile<br>
&gt; and any operation on it should be done with great care (e.g. strip sho=
uld be called<br>
&gt; with --strip-unneeded option). So, this solution is not perfect too. I=
t means that<br>
&gt; maybe we should look for better solution. However, I think that we sho=
uld not use<br>
&gt; any custom tools and focus on functionalities provided by compiler and=
 binutils.<br>
&gt; In this context ld scripts looks quite promising but maybe you have be=
tter solutions.<br>
&gt; So, what do you think about that?<br>
&gt;<br>
&gt; This patch was tested with Xen image which uses that functionality. Ho=
wever, this Xen<br>
&gt; feature is still under development and new patchset will be released i=
n about 3-4 weeks.<br>
&gt;<br>
&gt; Signed-off-by: Daniel Kiper &lt;<a href=3D"javascript:;" onclick=3D"_e=
(event, &#39;cvml&#39;, &#39;daniel.kiper@oracle.com&#39;)">daniel.kiper@or=
acle.com</a>&gt;<br>
&gt; ---<br>
&gt; v3 - suggestions/fixes:<br>
&gt;=C2=A0 =C2=A0 - reduce number of casts<br>
&gt;=C2=A0 =C2=A0 =C2=A0 (suggested by Konrad Rzeszutek Wilk),<br>
&gt;=C2=A0 =C2=A0 - remove unneeded space at the end of line<br>
&gt;=C2=A0 =C2=A0 =C2=A0 (suggested by Konrad Rzeszutek Wilk),<br>
&gt;=C2=A0 =C2=A0 - improve commit message<br>
&gt;=C2=A0 =C2=A0 =C2=A0 (suggested by Konrad Rzeszutek Wilk).<br>
&gt; ---<br>
&gt;=C2=A0 grub-core/loader/i386/multiboot_mbi.c |=C2=A0 =C2=A0 6 ++-<br>
&gt;=C2=A0 grub-core/loader/multiboot.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=
=C2=A0 =C2=A012 ++++--<br>
&gt;=C2=A0 grub-core/loader/multiboot_elfxx.c=C2=A0 =C2=A0 |=C2=A0 =C2=A028=
 ++++++++++----<br>
&gt;=C2=A0 grub-core/loader/multiboot_mbi2.c=C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=
=A065 ++++++++++++++++++++++++++++++---<br>
&gt;=C2=A0 include/grub/multiboot.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 |=C2=A0 =C2=A0 4 +-<br>
&gt;=C2=A0 include/multiboot2.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A024 ++++++++++++<br>
&gt;=C2=A0 6 files changed, 120 insertions(+), 19 deletions(-)<br>
&gt;<br>
&gt; diff --git a/grub-core/loader/i386/multiboot_mbi.c b/grub-core/loader/=
i386/multiboot_mbi.c<br>
&gt; index f60b702..4fc83ed 100644<br>
&gt; --- a/grub-core/loader/i386/multiboot_mbi.c<br>
&gt; +++ b/grub-core/loader/i386/multiboot_mbi.c<br>
&gt; @@ -72,7 +72,8 @@ load_kernel (grub_file_t file, const char *filename,=
<br>
&gt;=C2=A0 =C2=A0 grub_err_t err;<br>
&gt;=C2=A0 =C2=A0 if (grub_multiboot_quirks &amp; GRUB_MULTIBOOT_QUIRK_BAD_=
KLUDGE)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 {<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 err =3D grub_multiboot_load_elf (file, filename,=
 buffer);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 err =3D grub_multiboot_load_elf (file, filename,=
 buffer, 0, 0, 0, 0,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 GRUB_RELOCATOR_PREFERENCE=
_NONE, NULL, 0);<br>
<br>
Uuh, really? You are adding 7 parameters for the relocatable case.<br>
Wouldn&#39;t it make more sense to have some kind of structure containing<b=
r>
the data you need for relocatable images and pass the pointer to that<br>
structure or NULL in the case of non-relocatable images (or have a<br>
default structure for the non-relocatable case)?<br></blockquote><div>I sec=
ond this. Feel free to encapsulate more image-related stuff into same struc=
ture =C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8=
ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
<br>
Juergen<br>
<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (err =3D=3D GRUB_ERR_NONE) {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0return GRUB_ERR_NONE;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
&gt; @@ -121,7 +122,8 @@ load_kernel (grub_file_t file, const char *filenam=
e,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 return GRUB_ERR_NONE;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 }<br>
&gt;<br>
&gt; -=C2=A0 return grub_multiboot_load_elf (file, filename, buffer);<br>
&gt; +=C2=A0 return grub_multiboot_load_elf (file, filename, buffer, 0, 0, =
0, 0,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0GRUB_RELOCATOR_PREFERENCE_NONE, N=
ULL, 0);<br>
&gt;=C2=A0 }<br>
&gt;<br>
&gt;=C2=A0 static struct multiboot_header *<br>
&gt; diff --git a/grub-core/loader/multiboot.c b/grub-core/loader/multiboot=
.c<br>
&gt; index 18038fd..c0f51b6 100644<br>
&gt; --- a/grub-core/loader/multiboot.c<br>
&gt; +++ b/grub-core/loader/multiboot.c<br>
&gt; @@ -208,12 +208,18 @@ static grub_uint64_t highest_load;<br>
&gt;=C2=A0 /* Load ELF32 or ELF64.=C2=A0 */<br>
&gt;=C2=A0 grub_err_t<br>
&gt;=C2=A0 grub_multiboot_load_elf (grub_file_t file, const char *filename,=
<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 void *buffer)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 void *buffer, int relocatable, grub_uint32_t min_addr,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 grub_uint32_t max_addr, grub_size_t align, grub_uint32_t preference=
,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 grub_uint32_t *base_addr, int avoid_efi_boot_services)<br>
&gt;=C2=A0 {<br>
&gt;=C2=A0 =C2=A0 if (grub_multiboot_is_elf32 (buffer))<br>
&gt; -=C2=A0 =C2=A0 return grub_multiboot_load_elf32 (file, filename, buffe=
r);<br>
&gt; +=C2=A0 =C2=A0 return grub_multiboot_load_elf32 (file, filename, buffe=
r, relocatable,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0min_addr, max_addr,=
 align, preference,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0base_addr, avoid_ef=
i_boot_services);<br>
&gt;=C2=A0 =C2=A0 else if (grub_multiboot_is_elf64 (buffer))<br>
&gt; -=C2=A0 =C2=A0 return grub_multiboot_load_elf64 (file, filename, buffe=
r);<br>
&gt; +=C2=A0 =C2=A0 return grub_multiboot_load_elf64 (file, filename, buffe=
r, relocatable,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0min_addr, max_addr,=
 align, preference,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0base_addr, avoid_ef=
i_boot_services);<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 return grub_error (GRUB_ERR_UNKNOWN_OS, N_(&quot;invalid =
arch-dependent ELF magic&quot;));<br>
&gt;=C2=A0 }<br>
&gt; diff --git a/grub-core/loader/multiboot_elfxx.c b/grub-core/loader/mul=
tiboot_elfxx.c<br>
&gt; index e3a39b6..0c01569 100644<br>
&gt; --- a/grub-core/loader/multiboot_elfxx.c<br>
&gt; +++ b/grub-core/loader/multiboot_elfxx.c<br>
&gt; @@ -51,7 +51,10 @@ CONCAT(grub_multiboot_is_elf, XX) (void *buffer)<br=
>
&gt;=C2=A0 }<br>
&gt;<br>
&gt;=C2=A0 static grub_err_t<br>
&gt; -CONCAT(grub_multiboot_load_elf, XX) (grub_file_t file, const char *fi=
lename, void *buffer)<br>
&gt; +CONCAT(grub_multiboot_load_elf, XX) (grub_file_t file, const char *fi=
lename,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 void *buffer, int relocat=
able, grub_uint32_t min_addr,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_uint32_t max_addr, g=
rub_size_t align, grub_uint32_t preference,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_uint32_t *base_addr,=
 int avoid_efi_boot_services)<br>
&gt;=C2=A0 {<br>
&gt;=C2=A0 =C2=A0 Elf_Ehdr *ehdr =3D (Elf_Ehdr *) buffer;<br>
&gt;=C2=A0 =C2=A0 char *phdr_base;<br>
&gt; @@ -89,19 +92,30 @@ CONCAT(grub_multiboot_load_elf, XX) (grub_file_t f=
ile, const char *filename, voi<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (phdr(i)-&gt;p_paddr + phdr(i)-&gt=
;p_memsz &gt; highest_load)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0highest_load =3D phdr(i)-&gt;p=
_paddr + phdr(i)-&gt;p_memsz;<br>
&gt;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf (&quot;multiboot_loader&quot;=
, &quot;segment %d: paddr=3D0x%lx, memsz=3D0x%lx, vaddr=3D0x%lx\n&quot;,<br=
>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0i, (long) phdr(i)-&gt;p_paddr, (long) phdr(i)-&gt;p_memsz, (long) ph=
dr(i)-&gt;p_vaddr);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf (&quot;multiboot_loader&quot;=
, &quot;segment %d: paddr=3D0x%lx, memsz=3D0x%lx, vaddr=3D0x%lx,&quot;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0&quot;align=3D0x%lx, relocatable=3D%d, avoid_efi_boot_services=3D%d\=
n&quot;, i,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0(long) phdr(i)-&gt;p_paddr, (long) phdr(i)-&gt;p_memsz, (long) phdr(=
i)-&gt;p_vaddr,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0(long) align, relocatable, avoid_efi_boot_services);<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_relocator_chunk_t ch;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0err =3D grub_relocator_alloc_chunk_=
addr (grub_multiboot_relocator,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 &amp;ch, phdr(i)-&gt;p_paddr,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 phdr(i)-&gt;p_memsz);<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (relocatable)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0err =3D grub_relocator_alloc=
_chunk_align (grub_multiboot_relocator, &amp;ch,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0min_addr, max_addr - phdr(i)-&gt;p_me=
msz,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0phdr(i)-&gt;p_memsz, align ? align : =
1,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0preference, avoid_efi_boot_services);=
<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0else<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0err =3D grub_relocator_alloc=
_chunk_addr (grub_multiboot_relocator,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &amp;ch, phdr(i)-&gt;p_paddr,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 phdr(i)-&gt;p_memsz);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (err)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf (&q=
uot;multiboot_loader&quot;, &quot;Error loading phdr %d\n&quot;, i);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return err;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (base_addr)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*base_addr =3D get_physical_=
target_address (ch);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0source =3D get_virtual_current=
_address (ch);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt;<br>
&gt; @@ -208,7 +222,7 @@ CONCAT(grub_multiboot_load_elf, XX) (grub_file_t f=
ile, const char *filename, voi<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0+ 1, sh-&gt;sh_size,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0sh-&gt;sh_addralign,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0GRUB_RELOCATOR_PREFERENCE_NONE,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A00);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0avoid_efi_boot_services);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (err)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf (&q=
uot;multiboot_loader&quot;, &quot;Error loading shdr %d\n&quot;, i);<br>
&gt; diff --git a/grub-core/loader/multiboot_mbi2.c b/grub-core/loader/mult=
iboot_mbi2.c<br>
&gt; index ce68f48..03725a1 100644<br>
&gt; --- a/grub-core/loader/multiboot_mbi2.c<br>
&gt; +++ b/grub-core/loader/multiboot_mbi2.c<br>
&gt; @@ -68,6 +68,7 @@ static grub_size_t elf_sec_num, elf_sec_entsize;<br>
&gt;=C2=A0 static unsigned elf_sec_shstrndx;<br>
&gt;=C2=A0 static void *elf_sections;<br>
&gt;=C2=A0 static int keep_bs =3D 0;<br>
&gt; +static grub_uint32_t base_addr =3D 0;<br>
&gt;<br>
&gt;=C2=A0 void<br>
&gt;=C2=A0 grub_multiboot_add_elfsyms (grub_size_t num, grub_size_t entsize=
,<br>
&gt; @@ -107,11 +108,14 @@ grub_multiboot_load (grub_file_t file, const cha=
r *filename)<br>
&gt;=C2=A0 =C2=A0 grub_err_t err;<br>
&gt;=C2=A0 =C2=A0 struct multiboot_header_tag *tag;<br>
&gt;=C2=A0 =C2=A0 struct multiboot_header_tag_address *addr_tag =3D NULL;<b=
r>
&gt; -=C2=A0 int entry_specified =3D 0, efi_entry_specified =3D 0;<br>
&gt; +=C2=A0 struct multiboot_header_tag_relocatable *rel_tag;<br>
&gt; +=C2=A0 int entry_specified =3D 0, efi_entry_specified =3D 0, relocata=
ble =3D 0;<br>
&gt;=C2=A0 =C2=A0 grub_addr_t entry =3D 0, efi_entry =3D 0;<br>
&gt; -=C2=A0 grub_uint32_t console_required =3D 0;<br>
&gt; +=C2=A0 grub_uint32_t console_required =3D 0, min_addr =3D 0;<br>
&gt; +=C2=A0 grub_uint32_t max_addr =3D 0, preference =3D GRUB_RELOCATOR_PR=
EFERENCE_NONE;<br>
&gt;=C2=A0 =C2=A0 struct multiboot_header_tag_framebuffer *fbtag =3D NULL;<=
br>
&gt;=C2=A0 =C2=A0 int accepted_consoles =3D GRUB_MULTIBOOT_CONSOLE_EGA_TEXT=
;<br>
&gt; +=C2=A0 grub_size_t align =3D 0;<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 buffer =3D grub_malloc (MULTIBOOT_SEARCH);<br>
&gt;=C2=A0 =C2=A0 if (!buffer)<br>
&gt; @@ -174,6 +178,7 @@ grub_multiboot_load (grub_file_t file, const char =
*filename)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case MULTIBOOT_TAG_TYPE=
_EFI_BS:<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case MULTIBOOT_TAG_TYPE=
_EFI32_IH:<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case MULTIBOOT_TAG_TYPE=
_EFI64_IH:<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case MULTIBOOT_TAG_TYPE_BASE=
_ADDR:<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0default:<br>
&gt; @@ -215,6 +220,27 @@ grub_multiboot_load (grub_file_t file, const char=
 *filename)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0accepted_consoles |=3D GRUB_MULTIBOOT_CONSOL=
E_FRAMEBUFFER;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
&gt;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 case MULTIBOOT_HEADER_TAG_RELOCATABLE:<br>
&gt; +=C2=A0 =C2=A0 =C2=A0relocatable =3D 1;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0rel_tag =3D (struct multiboot_header_tag_relocata=
ble *) tag;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0min_addr =3D rel_tag-&gt;min_addr;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0max_addr =3D rel_tag-&gt;max_addr;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0align =3D rel_tag-&gt;align;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0switch (rel_tag-&gt;preference)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0case MULTIBOOT_LOAD_PREFERENCE_LOW:<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0preference =3D GRUB_RELOCATOR_PREFE=
RENCE_LOW;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0case MULTIBOOT_LOAD_PREFERENCE_HIGH:<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0preference =3D GRUB_RELOCATOR_PREFE=
RENCE_HIGH;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0default:<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0preference =3D GRUB_RELOCATOR_PREFE=
RENCE_NONE;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; +=C2=A0 =C2=A0 =C2=A0break;<br>
&gt; +<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0/* GRUB always page-aligns modules.=C2=A0 */=
<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 case MULTIBOOT_HEADER_TAG_MODULE_ALIGN:<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
&gt; @@ -260,15 +286,22 @@ grub_multiboot_load (grub_file_t file, const cha=
r *filename)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 else<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0code_size =3D load_size;<br>
&gt;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 err =3D grub_relocator_alloc_chunk_addr (grub_mu=
ltiboot_relocator,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 &amp;ch, load_addr,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 code_size);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (relocatable)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0err =3D grub_relocator_alloc_chunk_align (grub_mu=
ltiboot_relocator, &amp;ch,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0min_addr, max_addr - code_size,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0code_size, align ? align : 1,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0preference, keep_bs);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 else<br>
&gt; +=C2=A0 =C2=A0 =C2=A0err =3D grub_relocator_alloc_chunk_addr (grub_mul=
tiboot_relocator,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 &amp;ch, load_addr,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 code_size);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (err)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf (&quot;multiboot_loader&=
quot;, &quot;Error loading aout kludge\n&quot;);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free (buffer);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return err;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 base_addr =3D get_physical_target_address (ch);<=
br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 source =3D get_virtual_current_address (ch)=
;<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 if ((grub_file_seek (file, offset)) =3D=3D =
(grub_off_t) -1)<br>
&gt; @@ -290,7 +323,9 @@ grub_multiboot_load (grub_file_t file, const char =
*filename)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 }<br>
&gt;=C2=A0 =C2=A0 else<br>
&gt;=C2=A0 =C2=A0 =C2=A0 {<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 err =3D grub_multiboot_load_elf (file, filename,=
 buffer);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 err =3D grub_multiboot_load_elf (file, filename,=
 buffer,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 relocatable, min_addr, ma=
x_addr,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 align, preference, &amp;b=
ase_addr, keep_bs);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (err)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free (buffer);<br>
&gt; @@ -303,6 +338,14 @@ grub_multiboot_load (grub_file_t file, const char=
 *filename)<br>
&gt;=C2=A0 =C2=A0 else if (entry_specified)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 grub_multiboot_payload_eip =3D entry;<br>
&gt;<br>
&gt; +=C2=A0 if (relocatable)<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (base_addr &gt; min_addr)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0grub_multiboot_payload_eip +=3D base_addr - min_a=
ddr;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 else<br>
&gt; +=C2=A0 =C2=A0 =C2=A0grub_multiboot_payload_eip -=3D min_addr - base_a=
ddr;<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +<br>
&gt;=C2=A0 =C2=A0 if (fbtag)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 err =3D grub_multiboot_set_console (GRUB_MULTIBOOT=
_CONSOLE_FRAMEBUFFER,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0accepted_cons=
oles,<br>
&gt; @@ -409,6 +452,7 @@ grub_multiboot_get_mbi_size (void)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 + grub_get_mult=
iboot_mmap_count ()<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * sizeof (struc=
t multiboot_mmap_entry)), MULTIBOOT_TAG_ALIGN)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 + ALIGN_UP (sizeof (struct multiboot_tag_framebuff=
er), MULTIBOOT_TAG_ALIGN)<br>
&gt; +=C2=A0 =C2=A0 + ALIGN_UP (sizeof (struct multiboot_tag_base_addr), MU=
LTIBOOT_TAG_ALIGN)<br>
&gt;=C2=A0 #ifdef GRUB_MACHINE_EFI<br>
&gt;=C2=A0 #ifdef __i386__<br>
&gt;=C2=A0 =C2=A0 =C2=A0 + ALIGN_UP (sizeof (struct multiboot_tag_efi32), M=
ULTIBOOT_TAG_ALIGN)<br>
&gt; @@ -698,6 +742,15 @@ grub_multiboot_make_mbi (grub_uint32_t *target)<b=
r>
&gt;=C2=A0 =C2=A0 ptrorig +=3D (2 * sizeof (grub_uint32_t)) / sizeof (grub_=
properly_aligned_t);<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 struct multiboot_tag_base_addr *tag =3D (struct multibo=
ot_tag_base_addr *) ptrorig;<br>
&gt; +=C2=A0 =C2=A0 tag-&gt;type =3D MULTIBOOT_TAG_TYPE_BASE_ADDR;<br>
&gt; +=C2=A0 =C2=A0 tag-&gt;size =3D sizeof (struct multiboot_tag_base_addr=
);<br>
&gt; +=C2=A0 =C2=A0 tag-&gt;base_addr =3D base_addr;<br>
&gt; +=C2=A0 =C2=A0 ptrorig +=3D ALIGN_UP (tag-&gt;size, MULTIBOOT_TAG_ALIG=
N)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0/ sizeof (grub_properly_aligned_t);<br>
&gt; +=C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 struct multiboot_tag_string *tag =3D (struct multi=
boot_tag_string *) ptrorig;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 tag-&gt;type =3D MULTIBOOT_TAG_TYPE_CMDLINE;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 tag-&gt;size =3D sizeof (struct multiboot_tag_stri=
ng) + cmdline_size;<br>
&gt; diff --git a/include/grub/multiboot.h b/include/grub/multiboot.h<br>
&gt; index e13c084..ec322b0 100644<br>
&gt; --- a/include/grub/multiboot.h<br>
&gt; +++ b/include/grub/multiboot.h<br>
&gt; @@ -94,7 +94,9 @@ grub_multiboot_load (grub_file_t file, const char *f=
ilename);<br>
&gt;=C2=A0 /* Load ELF32 or ELF64.=C2=A0 */<br>
&gt;=C2=A0 grub_err_t<br>
&gt;=C2=A0 grub_multiboot_load_elf (grub_file_t file, const char *filename,=
<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 void *buffer);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 void *buffer, int relocatable, grub_uint32_t min_addr,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 grub_uint32_t max_addr, grub_size_t align, grub_uint32_t preference=
,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 grub_uint32_t *base_addr, int avoid_efi_boot_services);<br>
&gt;=C2=A0 extern grub_size_t grub_multiboot_pure_size;<br>
&gt;=C2=A0 extern grub_size_t grub_multiboot_alloc_mbi;<br>
&gt;=C2=A0 extern grub_uint32_t grub_multiboot_payload_eip;<br>
&gt; diff --git a/include/multiboot2.h b/include/multiboot2.h<br>
&gt; index 36a174f..c09bdbc 100644<br>
&gt; --- a/include/multiboot2.h<br>
&gt; +++ b/include/multiboot2.h<br>
&gt; @@ -62,6 +62,7 @@<br>
&gt;=C2=A0 #define MULTIBOOT_TAG_TYPE_EFI_BS=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 18<br>
&gt;=C2=A0 #define MULTIBOOT_TAG_TYPE_EFI32_IH=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 19<br>
&gt;=C2=A0 #define MULTIBOOT_TAG_TYPE_EFI64_IH=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 20<br>
&gt; +#define MULTIBOOT_TAG_TYPE_BASE_ADDR=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A021<br>
&gt;<br>
&gt;=C2=A0 #define MULTIBOOT_HEADER_TAG_END=C2=A0 0<br>
&gt;=C2=A0 #define MULTIBOOT_HEADER_TAG_INFORMATION_REQUEST=C2=A0 1<br>
&gt; @@ -72,11 +73,16 @@<br>
&gt;=C2=A0 #define MULTIBOOT_HEADER_TAG_MODULE_ALIGN=C2=A0 6<br>
&gt;=C2=A0 #define MULTIBOOT_HEADER_TAG_EFI_BS=C2=A0 7<br>
&gt;=C2=A0 #define MULTIBOOT_HEADER_TAG_ENTRY_ADDRESS_EFI64=C2=A0 9<br>
&gt; +#define MULTIBOOT_HEADER_TAG_RELOCATABLE=C2=A0 10<br>
&gt;<br>
&gt;=C2=A0 #define MULTIBOOT_ARCHITECTURE_I386=C2=A0 0<br>
&gt;=C2=A0 #define MULTIBOOT_ARCHITECTURE_MIPS32=C2=A0 4<br>
&gt;=C2=A0 #define MULTIBOOT_HEADER_TAG_OPTIONAL 1<br>
&gt;<br>
&gt; +#define MULTIBOOT_LOAD_PREFERENCE_NONE 0<br>
&gt; +#define MULTIBOOT_LOAD_PREFERENCE_LOW 1<br>
&gt; +#define MULTIBOOT_LOAD_PREFERENCE_HIGH 2<br>
&gt; +<br>
&gt;=C2=A0 #define MULTIBOOT_CONSOLE_FLAGS_CONSOLE_REQUIRED 1<br>
&gt;=C2=A0 #define MULTIBOOT_CONSOLE_FLAGS_EGA_TEXT_SUPPORTED 2<br>
&gt;<br>
&gt; @@ -161,6 +167,17 @@ struct multiboot_header_tag_module_align<br>
&gt;=C2=A0 =C2=A0 multiboot_uint32_t size;<br>
&gt;=C2=A0 };<br>
&gt;<br>
&gt; +struct multiboot_header_tag_relocatable<br>
&gt; +{<br>
&gt; +=C2=A0 multiboot_uint16_t type;<br>
&gt; +=C2=A0 multiboot_uint16_t flags;<br>
&gt; +=C2=A0 multiboot_uint32_t size;<br>
&gt; +=C2=A0 multiboot_uint32_t min_addr;<br>
&gt; +=C2=A0 multiboot_uint32_t max_addr;<br>
&gt; +=C2=A0 multiboot_uint32_t align;<br>
&gt; +=C2=A0 multiboot_uint32_t preference;<br>
&gt; +};<br>
&gt; +<br>
&gt;=C2=A0 struct multiboot_color<br>
&gt;=C2=A0 {<br>
&gt;=C2=A0 =C2=A0 multiboot_uint8_t red;<br>
&gt; @@ -387,6 +404,13 @@ struct multiboot_tag_efi64_ih<br>
&gt;=C2=A0 =C2=A0 multiboot_uint64_t pointer;<br>
&gt;=C2=A0 };<br>
&gt;<br>
&gt; +struct multiboot_tag_base_addr<br>
&gt; +{<br>
&gt; +=C2=A0 multiboot_uint32_t type;<br>
&gt; +=C2=A0 multiboot_uint32_t size;<br>
&gt; +=C2=A0 multiboot_uint32_t base_addr;<br>
&gt; +};<br>
&gt; +<br>
&gt;=C2=A0 #endif /* ! ASM_FILE */<br>
&gt;<br>
&gt;=C2=A0 #endif /* ! MULTIBOOT_HEADER */<br>
&gt;<br>
<br>
</blockquote><br><br>-- <br>Regards<br>Vladimir &#39;phcoder&#39; Serbinenk=
o<br><br>

--047d7b86c8da1ca2ae052db7db7f--

