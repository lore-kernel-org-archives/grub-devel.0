Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ciqcq-000716-Ux
	for mharc-grub-devel@gnu.org; Tue, 28 Feb 2017 17:52:09 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41018)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ciqcn-0006z9-Dt
	for grub-devel@gnu.org; Tue, 28 Feb 2017 17:52:07 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ciqcl-0002Au-Uw
	for grub-devel@gnu.org; Tue, 28 Feb 2017 17:52:05 -0500
Received: from mail-ua0-x22e.google.com ([2607:f8b0:400c:c08::22e]:36219)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1ciqcl-0002An-P1
	for grub-devel@gnu.org; Tue, 28 Feb 2017 17:52:03 -0500
Received: by mail-ua0-x22e.google.com with SMTP id 72so30732696uaf.3
	for <grub-devel@gnu.org>; Tue, 28 Feb 2017 14:52:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=wxgBV4H3e3waUeOBUoDwLu+Vxg2zycfByk2NpwmOfCI=;
	b=kCtMBG82G17xklCT73ZJhlsmhK+QBKSs0tcfS8mi/Jdk9codyim6XdY/AElJgopbFx
	/6ctXyf0JoZ6XzVH0usp7qy09ELxZPtJNf6tIY5l1yQYwgQRzaJX9I1F9xZGH36wMw2p
	2NxG0YJYas6+kaxs+8kJUp3e2cMPLpBtMcZpP2KK6F/AGidh9LfkueWqgWAx4SB319GX
	OnlxuVYsOdUPkcVjn8TSBz8ZuLmIRW+FVZ3bzpmndBxcemGgE0EoAyOhQhLXhydMB8UU
	bJHo79lmO3HyESm5GrE3slwR7+xR6Bwy+rWyLJE0AOgLoJGcTdGVKN0ecIHVVM+4PWNC
	pCtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=wxgBV4H3e3waUeOBUoDwLu+Vxg2zycfByk2NpwmOfCI=;
	b=SgIy3YL0oUQZ/zHxaozUWy44L6seSufor3DTvWQcwK6UvKfX2/g1+VT2x0HCLgJg7B
	j7D2LouYeAhIKzThd9TXpdOPc8Bm2O8LlGBCh7cytWChrAgIks+lolfa6JWyEPIX9J4D
	hMh9uX7zuBpAEIpT8PrtzkP+0KzlLfxPYYFrX7lm+1N8NJpeQjU99pfgZNgoor8JROdf
	DgalQfpD+hpj8IxvnnNMxY4JpBAubQYzvCa5b6YkqI6gKkAngrAO1Y7r/UssJEArluzT
	PnlVkDSE8fnIw/FT+BtA1T6Ld/1m2cKhKDPJa+WMfNP0LTpG8kt1F2dCQnv4D+h4M59H
	NFcg==
X-Gm-Message-State: AMke39kG3HPhKEu56UVfn/Yzlen22QcHFGTlf41s0ACzwBWlyDqwU6zK1kyHGfn6eGGLvKGBtsj8N+nyjVKLRQ==
X-Received: by 10.176.3.81 with SMTP id 75mr1991410uat.163.1488322323023; Tue,
	28 Feb 2017 14:52:03 -0800 (PST)
MIME-Version: 1.0
References: <20170228223537.9685-1-leif.lindholm@linaro.org>
In-Reply-To: <20170228223537.9685-1-leif.lindholm@linaro.org>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 28 Feb 2017 22:51:51 +0000
Message-ID: <CAEaD8JNY1nhbGJjjiNfwbyoDZ1dHLutcRgr7KNcWfp3kxHJDtA@mail.gmail.com>
Subject: Re: [PATCH 0/7] efi: improved correctness, arm unification,
	and cleanup
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Alexander Graf <agraf@suse.de>, Gerd Hoffmann <kraxel@redhat.com>,
	Laszlo Ersek <lersek@redhat.com>, ard.biesheuvel@linaro.org
Content-Type: multipart/alternative; boundary=001a1135208a600d2805499f0bda
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c08::22e
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 28 Feb 2017 22:52:07 -0000

--001a1135208a600d2805499f0bda
Content-Type: text/plain; charset=UTF-8

I will review your patches later. There might be some overlap with my "arm"
branch. Can you have a look whether it diverges a lot?

On Tue, Feb 28, 2017, 14:48 Leif Lindholm <leif.lindholm@linaro.org> wrote:

> This patch series is really three different ones, but they unite around
> the need for (and the implementation) of more flexible control of memory
> allocation on UEFI systems.
>
> 1: Adding new interfaces
> - A function for detecting the start address of RAM
>   Since ARM platforms have no standardised memory map, implement a
>   function that picks the lowest-address region supporting the
>   write-back cache atribute from the UEFI memory map.
> - Implement and expose a new memory allocation function giving access to
>   the allocation type and memory type arguments to the AllocatePages
>   boot service.
>
> 2: ARM unificatios
> - The fdt helper library for arm64/efi is really an efi/fdt function.
>   So move it to neutral ground in loader/efi.
> - The arm64 efi linux loader was written for arm64 only, so clean it up a
>   bit with regards to 32/64-bit portability, and abstract out some
>   definitions and function prototypes.
> - Move the arm efi port to use the arm64 linux loader instead of the one
>   shared with the u-boot port. Clean up the u-boot loder by deleting the
>   efi-specific bits and other code only used by that.
>
> 3: Correctness improvements
> - There are some restrictions on the placement of initrd images in
>   relation to the runtime kernel images, for both arm and arm64 - but the
>   arm64 one did not use to be explicitly documented (and only triggerable
>   on systems with > 40GB of RAM), and the u-boot loader always placed the
>   images nearly adjacent. Use the new interfaces to place the initrd as
>   approrpiate for each architecture.
> - The allocation of memory for the grub heap is done of memory type
>   GRUB_EFI_LOADER_DATA. Since UEFI can return memory with non-executable
>   mappings for this request, and modules are loaded onto the heap, change
>   this allocation GRUB_EFI_LOADER_CODE instead.
>
> Leif Lindholm (7):
>   efi: add grub_efi_get_dram_base() function for arm*
>   efi: refactor grub_efi_allocate_pages
>   efi: move fdt helper library
>   arm64: make efi linux loader more generic
>   arm: reuse arm64 linux loader on efi systems
>   efi: restrict arm/arm64 linux loader initrd placement
>   efi: change heap allocation type to GRUB_EFI_LOADER_CODE
>
>  grub-core/Makefile.am                 |   1 -
>  grub-core/Makefile.core.def           |   6 +-
>  grub-core/kern/arm/efi/misc.c         | 202
> ----------------------------------
>  grub-core/kern/efi/mm.c               |  92 ++++++++++++----
>  grub-core/loader/arm/linux.c          |  48 +-------
>  grub-core/loader/arm64/linux.c        |  73 ++++++++----
>  grub-core/loader/arm64/xen_boot.c     |  15 +--
>  grub-core/loader/{arm64 => efi}/fdt.c |  11 +-
>  include/grub/arm/efi/loader.h         |  26 -----
>  include/grub/arm/efi/memory.h         |   3 +
>  include/grub/arm/linux.h              |  30 ++---
>  include/grub/arm64/efi/memory.h       |   3 +
>  include/grub/arm64/linux.h            |  13 +--
>  include/grub/efi/efi.h                |  10 ++
>  include/grub/{arm64 => efi}/fdtload.h |   3 -
>  include/grub/efi/pe32.h               |   2 +
>  16 files changed, 176 insertions(+), 362 deletions(-)
>  delete mode 100644 grub-core/kern/arm/efi/misc.c
>  rename grub-core/loader/{arm64 => efi}/fdt.c (93%)
>  delete mode 100644 include/grub/arm/efi/loader.h
>  rename include/grub/{arm64 => efi}/fdtload.h (89%)
>
> --
> 2.11.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a1135208a600d2805499f0bda
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

I will review your patches later. There might be some overlap with my &quot=
;arm&quot; branch. Can you have a look whether it diverges a lot?<br><br><d=
iv class=3D"gmail_quote"><div dir=3D"ltr">On Tue, Feb 28, 2017, 14:48 Leif =
Lindholm &lt;<a href=3D"mailto:leif.lindholm@linaro.org">leif.lindholm@lina=
ro.org</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"m=
argin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">This patch se=
ries is really three different ones, but they unite around<br class=3D"gmai=
l_msg">
the need for (and the implementation) of more flexible control of memory<br=
 class=3D"gmail_msg">
allocation on UEFI systems.<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
1: Adding new interfaces<br class=3D"gmail_msg">
- A function for detecting the start address of RAM<br class=3D"gmail_msg">
=C2=A0 Since ARM platforms have no standardised memory map, implement a<br =
class=3D"gmail_msg">
=C2=A0 function that picks the lowest-address region supporting the<br clas=
s=3D"gmail_msg">
=C2=A0 write-back cache atribute from the UEFI memory map.<br class=3D"gmai=
l_msg">
- Implement and expose a new memory allocation function giving access to<br=
 class=3D"gmail_msg">
=C2=A0 the allocation type and memory type arguments to the AllocatePages<b=
r class=3D"gmail_msg">
=C2=A0 boot service.<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
2: ARM unificatios<br class=3D"gmail_msg">
- The fdt helper library for arm64/efi is really an efi/fdt function.<br cl=
ass=3D"gmail_msg">
=C2=A0 So move it to neutral ground in loader/efi.<br class=3D"gmail_msg">
- The arm64 efi linux loader was written for arm64 only, so clean it up a<b=
r class=3D"gmail_msg">
=C2=A0 bit with regards to 32/64-bit portability, and abstract out some<br =
class=3D"gmail_msg">
=C2=A0 definitions and function prototypes.<br class=3D"gmail_msg">
- Move the arm efi port to use the arm64 linux loader instead of the one<br=
 class=3D"gmail_msg">
=C2=A0 shared with the u-boot port. Clean up the u-boot loder by deleting t=
he<br class=3D"gmail_msg">
=C2=A0 efi-specific bits and other code only used by that.<br class=3D"gmai=
l_msg">
<br class=3D"gmail_msg">
3: Correctness improvements<br class=3D"gmail_msg">
- There are some restrictions on the placement of initrd images in<br class=
=3D"gmail_msg">
=C2=A0 relation to the runtime kernel images, for both arm and arm64 - but =
the<br class=3D"gmail_msg">
=C2=A0 arm64 one did not use to be explicitly documented (and only triggera=
ble<br class=3D"gmail_msg">
=C2=A0 on systems with &gt; 40GB of RAM), and the u-boot loader always plac=
ed the<br class=3D"gmail_msg">
=C2=A0 images nearly adjacent. Use the new interfaces to place the initrd a=
s<br class=3D"gmail_msg">
=C2=A0 approrpiate for each architecture.<br class=3D"gmail_msg">
- The allocation of memory for the grub heap is done of memory type<br clas=
s=3D"gmail_msg">
=C2=A0 GRUB_EFI_LOADER_DATA. Since UEFI can return memory with non-executab=
le<br class=3D"gmail_msg">
=C2=A0 mappings for this request, and modules are loaded onto the heap, cha=
nge<br class=3D"gmail_msg">
=C2=A0 this allocation GRUB_EFI_LOADER_CODE instead.<br class=3D"gmail_msg"=
>
<br class=3D"gmail_msg">
Leif Lindholm (7):<br class=3D"gmail_msg">
=C2=A0 efi: add grub_efi_get_dram_base() function for arm*<br class=3D"gmai=
l_msg">
=C2=A0 efi: refactor grub_efi_allocate_pages<br class=3D"gmail_msg">
=C2=A0 efi: move fdt helper library<br class=3D"gmail_msg">
=C2=A0 arm64: make efi linux loader more generic<br class=3D"gmail_msg">
=C2=A0 arm: reuse arm64 linux loader on efi systems<br class=3D"gmail_msg">
=C2=A0 efi: restrict arm/arm64 linux loader initrd placement<br class=3D"gm=
ail_msg">
=C2=A0 efi: change heap allocation type to GRUB_EFI_LOADER_CODE<br class=3D=
"gmail_msg">
<br class=3D"gmail_msg">
=C2=A0grub-core/Makefile.am=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0|=C2=A0 =C2=A01 -<br class=3D"gmail_msg">
=C2=A0grub-core/Makefile.core.def=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=
=C2=A0 =C2=A06 +-<br class=3D"gmail_msg">
=C2=A0grub-core/kern/arm/efi/misc.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| 202 =
----------------------------------<br class=3D"gmail_msg">
=C2=A0grub-core/kern/efi/mm.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0|=C2=A0 92 ++++++++++++----<br class=3D"gmail_msg">
=C2=A0grub-core/loader/arm/linux.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=
=A0 48 +-------<br class=3D"gmail_msg">
=C2=A0grub-core/loader/arm64/linux.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 73 =
++++++++----<br class=3D"gmail_msg">
=C2=A0grub-core/loader/arm64/xen_boot.c=C2=A0 =C2=A0 =C2=A0|=C2=A0 15 +--<b=
r class=3D"gmail_msg">
=C2=A0grub-core/loader/{arm64 =3D&gt; efi}/fdt.c |=C2=A0 11 +-<br class=3D"=
gmail_msg">
=C2=A0include/grub/arm/efi/loader.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=
=A0 26 -----<br class=3D"gmail_msg">
=C2=A0include/grub/arm/efi/memory.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=
=A0 =C2=A03 +<br class=3D"gmail_msg">
=C2=A0include/grub/arm/linux.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 |=C2=A0 30 ++---<br class=3D"gmail_msg">
=C2=A0include/grub/arm64/efi/memory.h=C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=
=A03 +<br class=3D"gmail_msg">
=C2=A0include/grub/arm64/linux.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=
=C2=A0 13 +--<br class=3D"gmail_msg">
=C2=A0include/grub/efi/efi.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 |=C2=A0 10 ++<br class=3D"gmail_msg">
=C2=A0include/grub/{arm64 =3D&gt; efi}/fdtload.h |=C2=A0 =C2=A03 -<br class=
=3D"gmail_msg">
=C2=A0include/grub/efi/pe32.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0|=C2=A0 =C2=A02 +<br class=3D"gmail_msg">
=C2=A016 files changed, 176 insertions(+), 362 deletions(-)<br class=3D"gma=
il_msg">
=C2=A0delete mode 100644 grub-core/kern/arm/efi/misc.c<br class=3D"gmail_ms=
g">
=C2=A0rename grub-core/loader/{arm64 =3D&gt; efi}/fdt.c (93%)<br class=3D"g=
mail_msg">
=C2=A0delete mode 100644 include/grub/arm/efi/loader.h<br class=3D"gmail_ms=
g">
=C2=A0rename include/grub/{arm64 =3D&gt; efi}/fdtload.h (89%)<br class=3D"g=
mail_msg">
<br class=3D"gmail_msg">
--<br class=3D"gmail_msg">
2.11.0<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
_______________________________________________<br class=3D"gmail_msg">
Grub-devel mailing list<br class=3D"gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_blank"=
>Grub-devel@gnu.org</a><br class=3D"gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/l=
istinfo/grub-devel</a><br class=3D"gmail_msg">
</blockquote></div>

--001a1135208a600d2805499f0bda--

