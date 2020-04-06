Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jLYnf-0003yp-6P
	for mharc-grub-devel@gnu.org; Mon, 06 Apr 2020 16:56:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34582)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <pmenzel@molgen.mpg.de>) id 1jLYnb-0003ye-Pi
 for grub-devel@gnu.org; Mon, 06 Apr 2020 16:56:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <pmenzel@molgen.mpg.de>) id 1jLYnY-0001EJ-4P
 for grub-devel@gnu.org; Mon, 06 Apr 2020 16:56:51 -0400
Received: from mx3.molgen.mpg.de ([141.14.17.11]:50065 helo=mx1.molgen.mpg.de)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1jLYnX-00016P-Qp
 for grub-devel@gnu.org; Mon, 06 Apr 2020 16:56:48 -0400
Received: from [192.168.0.4] (ip5f5af55f.dynamic.kabel-deutschland.de
 [95.90.245.95])
 (using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id 18CC02000C137;
 Mon,  6 Apr 2020 22:56:37 +0200 (CEST)
Subject: Re: [PATCHv2] multiboot2: enable quirk-modules-after-kernel
To: Zide Chen <zide.chen@intel.com>
References: <20200403073539.110-1-zide.chen@intel.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
From: Paul Menzel <pmenzel@molgen.mpg.de>
Message-ID: <30c37fec-cefb-80f7-6177-8fb6d758ea80@molgen.mpg.de>
Date: Mon, 6 Apr 2020 22:56:36 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.6.0
MIME-Version: 1.0
In-Reply-To: <20200403073539.110-1-zide.chen@intel.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 141.14.17.11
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
X-List-Received-Date: Mon, 06 Apr 2020 20:56:53 -0000

Dear Zide,


Thank you for posting version 2 of your patch. (Please add v2 to the=20
patch tag next time.)

Maybe use the commit message summary below.

> multiboot2: Implement quirk-modules-after-kernel

Am 03.04.20 um 09:35 schrieb Zide Chen:
> In multiboot2, currently there is no way to control where to load the

Maybe start with: In contrast to Mulitboot (v1), in Mulitboot 2, there=20
is currently =E2=80=A6

> modules. In case of user wants to reserve low address for particular
> usage, this quirk is useful to load the modules to higher address.
>=20
> This patch makes the quirk to multiboot2 by:

So, implement the quirk quirk-modules-after-kernel to load modules after=20
the kernel for Multiboot 2 by reusing the implementation for Multiboot (v=
1).

> - remove "ifndef GRUB_USE_MULTIBOOT2" that is related to this logic.
> - define separate variables for both multiboot and multiboot2, e.g.
>    grub_multiboot_quirks, highest_load, etc.
> - in grub_multiboot2_load(): calculate the highest load address of raw
>    image and assign it to grub_multiboot2_highest_load.
> - the existing code in multiboot_elfxx.c is able to calculate the
>    highest_load for mutiboot2 already.
>=20
> At the end, the adjusted GRUB_MULTIBOOT(highest_load) is used as the
> lowest address to allocate memory for loading modules.

Tested with VMware. ;-)

> Signed-off-by: Zide Chen <zide.chen@intel.com>
> ---
>   grub-core/loader/i386/multiboot_mbi.c |  1 -
>   grub-core/loader/multiboot.c          | 23 ++++++++++++-----------
>   grub-core/loader/multiboot_elfxx.c    |  7 ++++---
>   grub-core/loader/multiboot_mbi2.c     |  2 ++
>   include/grub/multiboot.h              |  1 +
>   include/grub/multiboot2.h             |  8 ++++++++
>   6 files changed, 27 insertions(+), 15 deletions(-)
>=20
> diff --git a/grub-core/loader/i386/multiboot_mbi.c b/grub-core/loader/i=
386/multiboot_mbi.c
> index ad3cc292fd18..18aaac847011 100644
> --- a/grub-core/loader/i386/multiboot_mbi.c
> +++ b/grub-core/loader/i386/multiboot_mbi.c
> @@ -63,7 +63,6 @@ static int bootdev_set;
>   static grub_size_t elf_sec_num, elf_sec_entsize;
>   static unsigned elf_sec_shstrndx;
>   static void *elf_sections;
> -grub_multiboot_quirks_t grub_multiboot_quirks;
>  =20
>   static grub_err_t
>   load_kernel (grub_file_t file, const char *filename,
> diff --git a/grub-core/loader/multiboot.c b/grub-core/loader/multiboot.=
c
> index 4a98d7082598..f9f66378dfb2 100644
> --- a/grub-core/loader/multiboot.c
> +++ b/grub-core/loader/multiboot.c
> @@ -32,6 +32,8 @@
>   #include <grub/multiboot2.h>
>   #define GRUB_MULTIBOOT_CONSOLE_FRAMEBUFFER GRUB_MULTIBOOT2_CONSOLE_FR=
AMEBUFFER
>   #define GRUB_MULTIBOOT_CONSOLE_EGA_TEXT GRUB_MULTIBOOT2_CONSOLE_EGA_T=
EXT
> +#define GRUB_MULTIBOOT_QUIRKS_NONE GRUB_MULTIBOOT2_QUIRKS_NONE
> +#define GRUB_MULTIBOOT_QUIRK_MODULES_AFTER_KERNEL GRUB_MULTIBOOT2_QUIR=
K_MODULES_AFTER_KERNEL
>   #define GRUB_MULTIBOOT(x) grub_multiboot2_ ## x
>   #else
>   #include <grub/multiboot.h>
> @@ -210,7 +212,8 @@ grub_multiboot_unload (void)
>     return GRUB_ERR_NONE;
>   }
>  =20
> -static grub_uint64_t highest_load;
> +GRUB_MULTIBOOT (quirks_t) GRUB_MULTIBOOT (quirks);
> +grub_uint64_t GRUB_MULTIBOOT (highest_load);
>  =20
>   #define MULTIBOOT_LOAD_ELF64
>   #include "multiboot_elfxx.c"
> @@ -291,32 +294,32 @@ grub_cmd_multiboot (grub_command_t cmd __attribut=
e__ ((unused)),
>  =20
>     grub_loader_unset ();
>  =20
> -  highest_load =3D 0;
> +  GRUB_MULTIBOOT (highest_load) =3D 0;
>  =20
> -#ifndef GRUB_USE_MULTIBOOT2
> -  grub_multiboot_quirks =3D GRUB_MULTIBOOT_QUIRKS_NONE;
> +  GRUB_MULTIBOOT (quirks) =3D GRUB_MULTIBOOT_QUIRKS_NONE;
>     int option_found =3D 0;
>  =20
>     do
>       {
>         option_found =3D 0;
> +#ifndef GRUB_USE_MULTIBOOT2
>         if (argc !=3D 0 && grub_strcmp (argv[0], "--quirk-bad-kludge") =
=3D=3D 0)
>   	{
>   	  argc--;
>   	  argv++;
>   	  option_found =3D 1;
> -	  grub_multiboot_quirks |=3D GRUB_MULTIBOOT_QUIRK_BAD_KLUDGE;
> +	  GRUB_MULTIBOOT (quirks) |=3D GRUB_MULTIBOOT_QUIRK_BAD_KLUDGE;
>   	}
> +#endif
>  =20
>         if (argc !=3D 0 && grub_strcmp (argv[0], "--quirk-modules-after=
-kernel") =3D=3D 0)
>   	{
>   	  argc--;
>   	  argv++;
>   	  option_found =3D 1;
> -	  grub_multiboot_quirks |=3D GRUB_MULTIBOOT_QUIRK_MODULES_AFTER_KERNE=
L;
> +	  GRUB_MULTIBOOT (quirks) |=3D GRUB_MULTIBOOT_QUIRK_MODULES_AFTER_KER=
NEL;
>   	}
>       } while (option_found);
> -#endif
>  =20
>     if (argc =3D=3D 0)
>       return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("filename expected")=
);
> @@ -392,11 +395,9 @@ grub_cmd_module (grub_command_t cmd __attribute__ =
((unused)),
>     if (! file)
>       return grub_errno;
>  =20
> -#ifndef GRUB_USE_MULTIBOOT2
>     lowest_addr =3D 0x100000;
> -  if (grub_multiboot_quirks & GRUB_MULTIBOOT_QUIRK_MODULES_AFTER_KERNE=
L)
> -    lowest_addr =3D ALIGN_UP (highest_load + 1048576, 4096);
> -#endif
> +  if (GRUB_MULTIBOOT (quirks) & GRUB_MULTIBOOT_QUIRK_MODULES_AFTER_KER=
NEL)
> +    lowest_addr =3D ALIGN_UP (GRUB_MULTIBOOT (highest_load) + 1048576,=
 4096);
>  =20
>     size =3D grub_file_size (file);
>     if (size)
> diff --git a/grub-core/loader/multiboot_elfxx.c b/grub-core/loader/mult=
iboot_elfxx.c
> index 70cd1db513e6..8adce7b3489b 100644
> --- a/grub-core/loader/multiboot_elfxx.c
> +++ b/grub-core/loader/multiboot_elfxx.c
> @@ -89,17 +89,18 @@ CONCAT(grub_multiboot_load_elf, XX) (mbi_load_data_=
t *mld)
>       if (phdr(i)->p_type =3D=3D PT_LOAD)
>         {
>   	mld->link_base_addr =3D grub_min (mld->link_base_addr, phdr(i)->p_pa=
ddr);
> -	highest_load =3D grub_max (highest_load, phdr(i)->p_paddr + phdr(i)->=
p_memsz);
> +	GRUB_MULTIBOOT (highest_load) =3D grub_max (GRUB_MULTIBOOT (highest_l=
oad),
> +			phdr(i)->p_paddr + phdr(i)->p_memsz);
>         }
>  =20
>   #ifdef MULTIBOOT_LOAD_ELF64
> -  if (highest_load >=3D 0x100000000)
> +  if (GRUB_MULTIBOOT(highest_load) >=3D 0x100000000)
>       return grub_error (GRUB_ERR_BAD_OS, "segment crosses 4 GiB border=
");
>   #endif
>  =20
>     if (mld->relocatable)
>       {
> -      load_size =3D highest_load - mld->link_base_addr;
> +      load_size =3D GRUB_MULTIBOOT(highest_load) - mld->link_base_addr=
;
>  =20
>         grub_dprintf ("multiboot_loader", "align=3D0x%lx, preference=3D=
0x%x, "
>   		    "load_size=3D0x%x, avoid_efi_boot_services=3D%d\n",
> diff --git a/grub-core/loader/multiboot_mbi2.c b/grub-core/loader/multi=
boot_mbi2.c
> index 18e766c7b31c..3883732df531 100644
> --- a/grub-core/loader/multiboot_mbi2.c
> +++ b/grub-core/loader/multiboot_mbi2.c
> @@ -315,8 +315,10 @@ grub_multiboot2_load (grub_file_t file, const char=
 *filename)
>   	  grub_free (mld.buffer);
>   	  return err;
>   	}
> +
>         mld.link_base_addr =3D load_addr;
>         mld.load_base_addr =3D get_physical_target_address (ch);
> +      grub_multiboot2_highest_load =3D mld.load_base_addr + code_size;
>         source =3D get_virtual_current_address (ch);
>  =20
>         grub_dprintf ("multiboot_loader", "link_base_addr=3D0x%x, load_=
base_addr=3D0x%x, "
> diff --git a/include/grub/multiboot.h b/include/grub/multiboot.h
> index bd0a9873e6c1..3d7c5ad29318 100644
> --- a/include/grub/multiboot.h
> +++ b/include/grub/multiboot.h
> @@ -107,6 +107,7 @@ grub_multiboot_load_elf (mbi_load_data_t *mld);
>   extern grub_size_t grub_multiboot_pure_size;
>   extern grub_size_t grub_multiboot_alloc_mbi;
>   extern grub_uint32_t grub_multiboot_payload_eip;
> +extern grub_uint64_t grub_multiboot_highest_load;
>  =20
>  =20
>   #endif /* ! GRUB_MULTIBOOT_HEADER */
> diff --git a/include/grub/multiboot2.h b/include/grub/multiboot2.h
> index 502d34ef1804..fa74508afcda 100644
> --- a/include/grub/multiboot2.h
> +++ b/include/grub/multiboot2.h
> @@ -27,6 +27,13 @@
>   #include <grub/types.h>
>   #include <grub/err.h>
>  =20
> +typedef enum
> +  {
> +    GRUB_MULTIBOOT2_QUIRKS_NONE =3D 0,
> +    GRUB_MULTIBOOT2_QUIRK_MODULES_AFTER_KERNEL =3D 1
> +  } grub_multiboot2_quirks_t;
> +extern grub_multiboot2_quirks_t grub_multiboot2_quirks;
> +
>   extern struct grub_relocator *grub_multiboot2_relocator;
>  =20
>   void grub_multiboot2 (int argc, char *argv[]);
> @@ -99,6 +106,7 @@ grub_multiboot2_load_elf (mbi_load_data_t *mld);
>   extern grub_size_t grub_multiboot2_pure_size;
>   extern grub_size_t grub_multiboot2_alloc_mbi;
>   extern grub_uint32_t grub_multiboot2_payload_eip;
> +extern grub_uint64_t grub_multiboot2_highest_load;
>  =20
>  =20
>   #endif /* ! GRUB_MULTIBOOT_HEADER */

Does this need to be documented somewhere? (Multiboot 2 does not seem to=20
be separately documented in `docs/grub.texi`, so maybe not.

It=E2=80=99d be great if you added a separate second patch on top, adding=
 a=20
Multiboot 2 example with this quirk to the documentation.

Please post a v3 patch with the improved commit message, and add the=20
line below to it.

Reviewed-by: Paul Menzel <pmenzel@molgen.mpg.de>


Kind regards,

Paul

