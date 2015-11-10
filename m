Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZwA4d-0001Oy-W3
	for mharc-grub-devel@gnu.org; Tue, 10 Nov 2015 09:39:04 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38279)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1ZwA4a-0001IC-R7
	for grub-devel@gnu.org; Tue, 10 Nov 2015 09:39:02 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1ZwA4V-00048s-EE
	for grub-devel@gnu.org; Tue, 10 Nov 2015 09:39:00 -0500
Received: from aserp1040.oracle.com ([141.146.126.69]:32539)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1ZwA4V-00048f-7B
	for grub-devel@gnu.org; Tue, 10 Nov 2015 09:38:55 -0500
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by aserp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id tAAEchT5029579
	(version=TLSv1 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK);
	Tue, 10 Nov 2015 14:38:44 GMT
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by userv0021.oracle.com (8.13.8/8.13.8) with ESMTP id tAAEch0e028400
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=FAIL);
	Tue, 10 Nov 2015 14:38:43 GMT
Received: from abhmp0008.oracle.com (abhmp0008.oracle.com [141.146.116.14])
	by userv0122.oracle.com (8.13.8/8.13.8) with ESMTP id tAAEcg85019322;
	Tue, 10 Nov 2015 14:38:42 GMT
Received: from olila.local.net-space.pl (/10.175.215.119)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 10 Nov 2015 06:38:41 -0800
Date: Tue, 10 Nov 2015 15:38:33 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: "Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko"
	<phcoder@gmail.com>
Subject: Re: [PATCH v2 3/6] i386/relocator: Add grub_relocator64_efi relocator
Message-ID: <20151110143833.GS26902@olila.local.net-space.pl>
References: <1437402954-7375-1-git-send-email-daniel.kiper@oracle.com>
	<1437402954-7375-4-git-send-email-daniel.kiper@oracle.com>
	<5640FC7B.9080206@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <5640FC7B.9080206@gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Source-IP: userv0021.oracle.com [156.151.31.71]
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by aserp1040.oracle.com id
	tAAEchT5029579
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 141.146.126.69
Cc: jgross@suse.com, grub-devel@gnu.org, keir@xen.org, ian.campbell@citrix.com,
	andrew.cooper3@citrix.com, stefano.stabellini@eu.citrix.com,
	roy.franz@linaro.org, ning.sun@intel.com,
	david.vrabel@citrix.com, jbeulich@suse.com, wei.liu2@citrix.com,
	xen-devel@lists.xenproject.org, qiaowei.ren@intel.com,
	richard.l.maliszewski@intel.com, gang.wei@intel.com, fu.wei@linaro.org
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
X-List-Received-Date: Tue, 10 Nov 2015 14:39:02 -0000

On Mon, Nov 09, 2015 at 09:05:15PM +0100, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
> On 20.07.2015 16:35, Daniel Kiper wrote:
> > Add grub_relocator64_efi relocator. It will be used on EFI 64-bit pla=
tforms
> > when multiboot2 compatible image requests MULTIBOOT_TAG_TYPE_EFI_BS. =
Relocator
> > will set lower parts of %rax and %rbx accordingly to multiboot2 speci=
fication.
> > On the other hand processor mode, just before jumping into loaded ima=
ge, will
> > be set accordingly to Unified Extensible Firmware Interface Specifica=
tion,
> > Version 2.4 Errata B, section 2.3.4, x64 Platforms, boot services. Th=
is way
> > loaded image will be able to use EFI boot services without any issues.
> >
> > If idea is accepted I will prepare grub_relocator32_efi relocator too.
> >
> > Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> > ---
> >  grub-core/Makefile.core.def          |    1 +
> >  grub-core/lib/i386/relocator.c       |   53 +++++++++++++++++++++++
> >  grub-core/lib/i386/relocator64_efi.S |   77 ++++++++++++++++++++++++=
++++++++++
> >  grub-core/loader/multiboot.c         |   29 +++++++++++--
> >  grub-core/loader/multiboot_mbi2.c    |   19 +++++++--
> >  include/grub/i386/multiboot.h        |   11 +++++
> >  include/grub/i386/relocator.h        |   21 ++++++++++
> >  include/multiboot2.h                 |    9 ++++
> >  8 files changed, 213 insertions(+), 7 deletions(-)
> >  create mode 100644 grub-core/lib/i386/relocator64_efi.S
> >
> > diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.de=
f
> > index a6101de..d583549 100644
> > --- a/grub-core/Makefile.core.def
> > +++ b/grub-core/Makefile.core.def
> > @@ -1519,6 +1519,7 @@ module =3D {
> >    x86 =3D lib/i386/relocator_common_c.c;
> >    ieee1275 =3D lib/ieee1275/relocator.c;
> >    efi =3D lib/efi/relocator.c;
> > +  x86_64_efi =3D lib/i386/relocator64_efi.S;
> >    mips =3D lib/mips/relocator_asm.S;
> >    mips =3D lib/mips/relocator.c;
> >    powerpc =3D lib/powerpc/relocator_asm.S;
> > diff --git a/grub-core/lib/i386/relocator.c b/grub-core/lib/i386/relo=
cator.c
> > index 71dd4f0..459027e 100644
> > --- a/grub-core/lib/i386/relocator.c
> > +++ b/grub-core/lib/i386/relocator.c
> > @@ -69,6 +69,19 @@ extern grub_uint64_t grub_relocator64_rsi;
> >  extern grub_addr_t grub_relocator64_cr3;
> >  extern struct grub_i386_idt grub_relocator16_idt;
> >
> > +#ifdef GRUB_MACHINE_EFI
> > +#ifdef __x86_64__
> > +extern grub_uint8_t grub_relocator64_efi_start;
> > +extern grub_uint8_t grub_relocator64_efi_end;
> > +extern grub_uint64_t grub_relocator64_efi_rax;
> > +extern grub_uint64_t grub_relocator64_efi_rbx;
> > +extern grub_uint64_t grub_relocator64_efi_rcx;
> > +extern grub_uint64_t grub_relocator64_efi_rdx;
> > +extern grub_uint64_t grub_relocator64_efi_rip;
> > +extern grub_uint64_t grub_relocator64_efi_rsi;
> > +#endif
> > +#endif
> > +
> >  #define RELOCATOR_SIZEOF(x)	(&grub_relocator##x##_end - &grub_reloca=
tor##x##_start)
> >
> >  grub_err_t
> > @@ -214,3 +227,43 @@ grub_relocator64_boot (struct grub_relocator *re=
l,
> >    /* Not reached.  */
> >    return GRUB_ERR_NONE;
> >  }
> > +
> > +#ifdef GRUB_MACHINE_EFI
> > +#ifdef __x86_64__
> > +grub_err_t
> > +grub_relocator64_efi_boot (struct grub_relocator *rel,
> > +			   struct grub_relocator64_efi_state state)
> > +{
> > +  grub_err_t err;
> > +  void *relst;
> > +  grub_relocator_chunk_t ch;
> > +
> > +  err =3D grub_relocator_alloc_chunk_align (rel, &ch, 0,
> > +					  0x40000000 - RELOCATOR_SIZEOF (64_efi),
> > +					  RELOCATOR_SIZEOF (64_efi), 16,
> > +					  GRUB_RELOCATOR_PREFERENCE_NONE, 1);
> > +  if (err)
> > +    return err;
> > +
> > +  grub_relocator64_efi_rax =3D state.rax;
> > +  grub_relocator64_efi_rbx =3D state.rbx;
> > +  grub_relocator64_efi_rcx =3D state.rcx;
> > +  grub_relocator64_efi_rdx =3D state.rdx;
> > +  grub_relocator64_efi_rip =3D state.rip;
> > +  grub_relocator64_efi_rsi =3D state.rsi;
> > +
> > +  grub_memmove (get_virtual_current_address (ch), &grub_relocator64_=
efi_start,
> > +		RELOCATOR_SIZEOF (64_efi));
> > +
> > +  err =3D grub_relocator_prepare_relocs (rel, get_physical_target_ad=
dress (ch),
> > +				       &relst, NULL);
> > +  if (err)
> > +    return err;
> > +
> > +  ((void (*) (void)) relst) ();
> > +
> > +  /* Not reached.  */
> > +  return GRUB_ERR_NONE;
> > +}
> > +#endif
> > +#endif
> > diff --git a/grub-core/lib/i386/relocator64_efi.S b/grub-core/lib/i38=
6/relocator64_efi.S
> > new file mode 100644
> > index 0000000..fcd1964
> > --- /dev/null
> > +++ b/grub-core/lib/i386/relocator64_efi.S
> > @@ -0,0 +1,77 @@
> > +/*
> > + *  GRUB  --  GRand Unified Bootloader
> > + *  Copyright (C) 2009,2010  Free Software Foundation, Inc.
> > + *  Copyright (C) 2014,2015  Oracle Co.
> > + *      Author: Daniel Kiper
> > + *
> > + *  GRUB is free software: you can redistribute it and/or modify
> > + *  it under the terms of the GNU General Public License as publishe=
d by
> > + *  the Free Software Foundation, either version 3 of the License, o=
r
> > + *  (at your option) any later version.
> > + *
> > + *  GRUB is distributed in the hope that it will be useful,
> > + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> > + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> > + *  GNU General Public License for more details.
> > + *
> > + *  You should have received a copy of the GNU General Public Licens=
e
> > + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> > + */
> > +
> > +#include "relocator_common.S"
> > +
> > +	.p2align	4	/* force 16-byte alignment */
> > +
> > +VARIABLE(grub_relocator64_efi_start)
> > +	PREAMBLE
> > +
> > +	.code64
> > +
> > +	/* mov imm64, %rax */
> > +	.byte 	0x48
> > +	.byte	0xb8
> > +VARIABLE(grub_relocator64_efi_rsi)
> > +	.quad	0
> > +
> > +	movq	%rax, %rsi
> > +
> > +	/* mov imm64, %rax */
> > +	.byte 	0x48
> > +	.byte	0xb8
> > +VARIABLE(grub_relocator64_efi_rax)
> > +	.quad	0
> > +
> > +	/* mov imm64, %rbx */
> > +	.byte 	0x48
> > +	.byte	0xbb
> > +VARIABLE(grub_relocator64_efi_rbx)
> > +	.quad	0
> > +
> > +	/* mov imm64, %rcx */
> > +	.byte 	0x48
> > +	.byte	0xb9
> > +VARIABLE(grub_relocator64_efi_rcx)
> > +	.quad	0
> > +
> > +	/* mov imm64, %rdx */
> > +	.byte 	0x48
> > +	.byte	0xba
> > +VARIABLE(grub_relocator64_efi_rdx)
> > +	.quad	0
> > +
> > +	/* Cleared direction flag is of no problem with any current
> > +	   payload and makes this implementation easier.  */
> > +	cld
> > +
> > +#ifdef __APPLE__
> > +	.byte 0xff, 0x25
> > +	.quad 0
> > +#else
> > +	jmp *LOCAL(jump_addr) (%rip)
> > +#endif
> > +
> > +LOCAL(jump_addr):
> > +VARIABLE(grub_relocator64_efi_rip)
> > +	.quad	0
> > +
> This repeats relocator64 almost exactly. Can we avoid code duplication?
> It's fine to compile it twice but code duplication is bad.

I will try to do that.

> > +VARIABLE(grub_relocator64_efi_end)
> > diff --git a/grub-core/loader/multiboot.c b/grub-core/loader/multiboo=
t.c
> > index fd8f28e..ca7154f 100644
> > --- a/grub-core/loader/multiboot.c
> > +++ b/grub-core/loader/multiboot.c
> > @@ -118,21 +118,44 @@ grub_multiboot_set_video_mode (void)
> >    return err;
> >  }
> >
> > +#ifdef GRUB_MACHINE_EFI
> > +#ifdef __x86_64__
> > +#define grub_relocator_efi_boot	grub_relocator64_efi_boot
> > +#endif
> > +#endif
> > +
> >  static grub_err_t
> >  grub_multiboot_boot (void)
> >  {
> >    grub_err_t err;
> > +  grub_uint32_t target;
> >    struct grub_relocator32_state state =3D MULTIBOOT_INITIAL_STATE;
> > +#ifdef GRUB_MACHINE_EFI
> > +#ifdef __x86_64__
> > +  struct grub_relocator64_efi_state state_efi =3D MULTIBOOT_EFI_INIT=
IAL_STATE;
> > +#endif
> > +#endif
> >
> > -  state.MULTIBOOT_ENTRY_REGISTER =3D grub_multiboot_payload_eip;
> > -
> > -  err =3D grub_multiboot_make_mbi (&state.MULTIBOOT_MBI_REGISTER);
> > +  err =3D grub_multiboot_make_mbi (&target);
> >
> >    if (err)
> >      return err;
> >
> > +  state.MULTIBOOT_ENTRY_REGISTER =3D grub_multiboot_payload_eip;
> > +  state.MULTIBOOT_MBI_REGISTER =3D target;
> > +
> >  #if defined (__i386__) || defined (__x86_64__)
> > +#ifdef GRUB_MACHINE_EFI
> > +  state_efi.MULTIBOOT_EFI_ENTRY_REGISTER =3D grub_multiboot_payload_=
eip;
> > +  state_efi.MULTIBOOT_EFI_MBI_REGISTER =3D target;
> > +
> > +  if (grub_efi_is_finished)
> > +    grub_relocator32_boot (grub_multiboot_relocator, state, 0);
> > +  else
> > +    grub_relocator_efi_boot (grub_multiboot_relocator, state_efi);
> > +#else
> >    grub_relocator32_boot (grub_multiboot_relocator, state, 0);
> > +#endif
> >  #else
> >    grub_relocator32_boot (grub_multiboot_relocator, state);
> >  #endif
> This becomes hairy. I think it's time to split it into platform-specifi=
c
> functions and/or use tricks like
> #ifndef GRUB_MACHINE_EFI
> #define grub_efi_is_finished 0
> #endif

OK.

> > diff --git a/grub-core/loader/multiboot_mbi2.c b/grub-core/loader/mul=
tiboot_mbi2.c
> > index d7c19bc..8d66e3f 100644
> > --- a/grub-core/loader/multiboot_mbi2.c
> > +++ b/grub-core/loader/multiboot_mbi2.c
> > @@ -107,8 +107,8 @@ grub_multiboot_load (grub_file_t file, const char=
 *filename)
> >    grub_err_t err;
> >    struct multiboot_header_tag *tag;
> >    struct multiboot_header_tag_address *addr_tag =3D NULL;
> > -  int entry_specified =3D 0;
> > -  grub_addr_t entry =3D 0;
> > +  int entry_specified =3D 0, efi_entry_specified =3D 0;
> > +  grub_addr_t entry =3D 0, efi_entry =3D 0;
> >    grub_uint32_t console_required =3D 0;
> >    struct multiboot_header_tag_framebuffer *fbtag =3D NULL;
> >    int accepted_consoles =3D GRUB_MULTIBOOT_CONSOLE_EGA_TEXT;
> > @@ -192,6 +192,13 @@ grub_multiboot_load (grub_file_t file, const cha=
r *filename)
> >  	entry =3D ((struct multiboot_header_tag_entry_address *) tag)->entr=
y_addr;
> >  	break;
> >
> > +      case MULTIBOOT_HEADER_TAG_ENTRY_ADDRESS_EFI64:
> > +#if defined (GRUB_MACHINE_EFI) && defined (__x86_64__)
> > +	efi_entry_specified =3D 1;
> > +	efi_entry =3D ((struct multiboot_header_tag_entry_address_efi64 *) =
tag)->entry_addr;
> > +#endif
> > +	break;
> > +
> Why do we need separate handling of EFI entry point? Why can't we use
> the same structure?

Make sense.

> >        case MULTIBOOT_HEADER_TAG_CONSOLE_FLAGS:
> >  	if (!(((struct multiboot_header_tag_console_flags *) tag)->console_=
flags
> >  	    & MULTIBOOT_CONSOLE_FLAGS_EGA_TEXT_SUPPORTED))
> > @@ -211,7 +218,9 @@ grub_multiboot_load (grub_file_t file, const char=
 *filename)
> >  	break;
> >
> >        case MULTIBOOT_HEADER_TAG_EFI_BS:
> > +#ifdef GRUB_MACHINE_EFI
> >  	keep_bs =3D 1;
> > +#endif
> >  	break;
> >
> >        default:
> > @@ -224,7 +233,7 @@ grub_multiboot_load (grub_file_t file, const char=
 *filename)
> >  	break;
> >        }
> >
> > -  if (addr_tag && !entry_specified)
> > +  if (addr_tag && !entry_specified && !(keep_bs && efi_entry_specifi=
ed))
> >      {
> >        grub_free (buffer);
> >        return grub_error (GRUB_ERR_UNKNOWN_OS,
> > @@ -287,7 +296,9 @@ grub_multiboot_load (grub_file_t file, const char=
 *filename)
> >  	}
> >      }
> >
> > -  if (entry_specified)
> > +  if (keep_bs && efi_entry_specified)
> > +    grub_multiboot_payload_eip =3D efi_entry;
> > +  else if (entry_specified)
> >      grub_multiboot_payload_eip =3D entry;
> >
> This seems redundant.

What is wrong here?

Daniel

