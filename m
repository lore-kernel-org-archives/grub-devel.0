Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jJPyx-0001YR-2h
	for mharc-grub-devel@gnu.org; Tue, 31 Mar 2020 19:07:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:49794)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <zide.chen@intel.com>) id 1jJPyt-0001Xs-3W
 for grub-devel@gnu.org; Tue, 31 Mar 2020 19:07:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <zide.chen@intel.com>) id 1jJPyq-0005PG-It
 for grub-devel@gnu.org; Tue, 31 Mar 2020 19:07:38 -0400
Received: from mga04.intel.com ([192.55.52.120]:18833)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <zide.chen@intel.com>) id 1jJPyp-00053X-98
 for grub-devel@gnu.org; Tue, 31 Mar 2020 19:07:36 -0400
IronPort-SDR: B3IABwpemrN4n8FBWp2asfwUbcqHBHgleKS/KlHeeTSLf92E69zSY4zm9SzSAN0bqLkuJBO1gA
 WsgwOgNFeNvQ==
X-Amp-Result: SKIPPED(no attachment in message)
X-Amp-File-Uploaded: False
Received: from orsmga007.jf.intel.com ([10.7.209.58])
 by fmsmga104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 31 Mar 2020 16:07:28 -0700
IronPort-SDR: R6cm3MIC+y+yc3wjd4vkl1TU4/d2FUtxuIzfmUGiN9uZBOxobxWG8mRhdKH5EE45TJgnNYpazX
 Y9FFC2tbtpwA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="5.72,329,1580803200"; d="scan'208";a="237862187"
Received: from orsmsx106.amr.corp.intel.com ([10.22.225.133])
 by orsmga007.jf.intel.com with ESMTP; 31 Mar 2020 16:07:28 -0700
Received: from orsmsx115.amr.corp.intel.com (10.22.240.11) by
 ORSMSX106.amr.corp.intel.com (10.22.225.133) with Microsoft SMTP Server (TLS)
 id 14.3.439.0; Tue, 31 Mar 2020 16:07:27 -0700
Received: from orsmsx102.amr.corp.intel.com ([169.254.3.165]) by
 ORSMSX115.amr.corp.intel.com ([169.254.4.102]) with mapi id 14.03.0439.000;
 Tue, 31 Mar 2020 16:07:27 -0700
From: "Chen, Zide" <zide.chen@intel.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: RE: [PATCH] multiboot2: enable quirk-modules-after-kernel
Thread-Topic: [PATCH] multiboot2: enable quirk-modules-after-kernel
Thread-Index: AQHWA8BdcuKF6GTq70enh6M4X5YQ3KhjWA3w
Date: Tue, 31 Mar 2020 23:07:27 +0000
Message-ID: <636297D5EBADD745BF4BDD83AA58243931FC4CCA@ORSMSX102.amr.corp.intel.com>
References: <1585262776-191-1-git-send-email-zide.chen@intel.com>
In-Reply-To: <1585262776-191-1-git-send-email-zide.chen@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
dlp-product: dlpe-windows
dlp-version: 11.2.0.6
dlp-reaction: no-action
x-originating-ip: [10.22.254.139]
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: FreeBSD 9.x [fuzzy]
X-Received-From: 192.55.52.120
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
X-List-Received-Date: Tue, 31 Mar 2020 23:07:41 -0000

Hi,

It will be very helpful to upstream this feature for our use case.=20
Could you please help to review this patch?

Best Regards,
Zide

> -----Original Message-----
> From: Chen, Zide <zide.chen@intel.com>
> Sent: Thursday, March 26, 2020 3:46 PM
> To: grub-devel@gnu.org
> Cc: Chen, Zide <zide.chen@intel.com>
> Subject: [PATCH] multiboot2: enable quirk-modules-after-kernel
>=20
> In multiboot2, currently there is no way to control where to load the
> modules. In case of user wants to reserve low address for specific
> usage, this quirk is useful.
>=20
> Signed-off-by: Zide Chen <zide.chen@intel.com>
> ---
>  grub-core/loader/i386/multiboot_mbi.c |  1 -
>  grub-core/loader/multiboot.c          | 23 ++++++++++++-----------
>  grub-core/loader/multiboot_elfxx.c    |  7 ++++---
>  grub-core/loader/multiboot_mbi2.c     |  2 ++
>  include/grub/multiboot.h              |  1 +
>  include/grub/multiboot2.h             |  8 ++++++++
>  6 files changed, 27 insertions(+), 15 deletions(-)
>=20
> diff --git a/grub-core/loader/i386/multiboot_mbi.c b/grub-core/loader/i38=
6/multiboot_mbi.c
> index ad3cc292fd18..18aaac847011 100644
> --- a/grub-core/loader/i386/multiboot_mbi.c
> +++ b/grub-core/loader/i386/multiboot_mbi.c
> @@ -63,7 +63,6 @@ static int bootdev_set;
>  static grub_size_t elf_sec_num, elf_sec_entsize;
>  static unsigned elf_sec_shstrndx;
>  static void *elf_sections;
> -grub_multiboot_quirks_t grub_multiboot_quirks;
>=20
>  static grub_err_t
>  load_kernel (grub_file_t file, const char *filename,
> diff --git a/grub-core/loader/multiboot.c b/grub-core/loader/multiboot.c
> index 4a98d7082598..f9f66378dfb2 100644
> --- a/grub-core/loader/multiboot.c
> +++ b/grub-core/loader/multiboot.c
> @@ -32,6 +32,8 @@
>  #include <grub/multiboot2.h>
>  #define GRUB_MULTIBOOT_CONSOLE_FRAMEBUFFER GRUB_MULTIBOOT2_CONSOLE_FRAME=
BUFFER
>  #define GRUB_MULTIBOOT_CONSOLE_EGA_TEXT GRUB_MULTIBOOT2_CONSOLE_EGA_TEXT
> +#define GRUB_MULTIBOOT_QUIRKS_NONE GRUB_MULTIBOOT2_QUIRKS_NONE
> +#define GRUB_MULTIBOOT_QUIRK_MODULES_AFTER_KERNEL GRUB_MULTIBOOT2_QUIRK_=
MODULES_AFTER_KERNEL
>  #define GRUB_MULTIBOOT(x) grub_multiboot2_ ## x
>  #else
>  #include <grub/multiboot.h>
> @@ -210,7 +212,8 @@ grub_multiboot_unload (void)
>    return GRUB_ERR_NONE;
>  }
>=20
> -static grub_uint64_t highest_load;
> +GRUB_MULTIBOOT (quirks_t) GRUB_MULTIBOOT (quirks);
> +grub_uint64_t GRUB_MULTIBOOT (highest_load);
>=20
>  #define MULTIBOOT_LOAD_ELF64
>  #include "multiboot_elfxx.c"
> @@ -291,32 +294,32 @@ grub_cmd_multiboot (grub_command_t cmd __attribute_=
_ ((unused)),
>=20
>    grub_loader_unset ();
>=20
> -  highest_load =3D 0;
> +  GRUB_MULTIBOOT (highest_load) =3D 0;
>=20
> -#ifndef GRUB_USE_MULTIBOOT2
> -  grub_multiboot_quirks =3D GRUB_MULTIBOOT_QUIRKS_NONE;
> +  GRUB_MULTIBOOT (quirks) =3D GRUB_MULTIBOOT_QUIRKS_NONE;
>    int option_found =3D 0;
>=20
>    do
>      {
>        option_found =3D 0;
> +#ifndef GRUB_USE_MULTIBOOT2
>        if (argc !=3D 0 && grub_strcmp (argv[0], "--quirk-bad-kludge") =3D=
=3D 0)
>  	{
>  	  argc--;
>  	  argv++;
>  	  option_found =3D 1;
> -	  grub_multiboot_quirks |=3D GRUB_MULTIBOOT_QUIRK_BAD_KLUDGE;
> +	  GRUB_MULTIBOOT (quirks) |=3D GRUB_MULTIBOOT_QUIRK_BAD_KLUDGE;
>  	}
> +#endif
>=20
>        if (argc !=3D 0 && grub_strcmp (argv[0], "--quirk-modules-after-ke=
rnel") =3D=3D 0)
>  	{
>  	  argc--;
>  	  argv++;
>  	  option_found =3D 1;
> -	  grub_multiboot_quirks |=3D GRUB_MULTIBOOT_QUIRK_MODULES_AFTER_KERNEL;
> +	  GRUB_MULTIBOOT (quirks) |=3D GRUB_MULTIBOOT_QUIRK_MODULES_AFTER_KERNE=
L;
>  	}
>      } while (option_found);
> -#endif
>=20
>    if (argc =3D=3D 0)
>      return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("filename expected"));
> @@ -392,11 +395,9 @@ grub_cmd_module (grub_command_t cmd __attribute__ ((=
unused)),
>    if (! file)
>      return grub_errno;
>=20
> -#ifndef GRUB_USE_MULTIBOOT2
>    lowest_addr =3D 0x100000;
> -  if (grub_multiboot_quirks & GRUB_MULTIBOOT_QUIRK_MODULES_AFTER_KERNEL)
> -    lowest_addr =3D ALIGN_UP (highest_load + 1048576, 4096);
> -#endif
> +  if (GRUB_MULTIBOOT (quirks) & GRUB_MULTIBOOT_QUIRK_MODULES_AFTER_KERNE=
L)
> +    lowest_addr =3D ALIGN_UP (GRUB_MULTIBOOT (highest_load) + 1048576, 4=
096);
>=20
>    size =3D grub_file_size (file);
>    if (size)
> diff --git a/grub-core/loader/multiboot_elfxx.c b/grub-core/loader/multib=
oot_elfxx.c
> index 70cd1db513e6..8adce7b3489b 100644
> --- a/grub-core/loader/multiboot_elfxx.c
> +++ b/grub-core/loader/multiboot_elfxx.c
> @@ -89,17 +89,18 @@ CONCAT(grub_multiboot_load_elf, XX) (mbi_load_data_t =
*mld)
>      if (phdr(i)->p_type =3D=3D PT_LOAD)
>        {
>  	mld->link_base_addr =3D grub_min (mld->link_base_addr, phdr(i)->p_paddr=
);
> -	highest_load =3D grub_max (highest_load, phdr(i)->p_paddr + phdr(i)->p_=
memsz);
> +	GRUB_MULTIBOOT (highest_load) =3D grub_max (GRUB_MULTIBOOT (highest_loa=
d),
> +			phdr(i)->p_paddr + phdr(i)->p_memsz);
>        }
>=20
>  #ifdef MULTIBOOT_LOAD_ELF64
> -  if (highest_load >=3D 0x100000000)
> +  if (GRUB_MULTIBOOT(highest_load) >=3D 0x100000000)
>      return grub_error (GRUB_ERR_BAD_OS, "segment crosses 4 GiB border");
>  #endif
>=20
>    if (mld->relocatable)
>      {
> -      load_size =3D highest_load - mld->link_base_addr;
> +      load_size =3D GRUB_MULTIBOOT(highest_load) - mld->link_base_addr;
>=20
>        grub_dprintf ("multiboot_loader", "align=3D0x%lx, preference=3D0x%=
x, "
>  		    "load_size=3D0x%x, avoid_efi_boot_services=3D%d\n",
> diff --git a/grub-core/loader/multiboot_mbi2.c b/grub-core/loader/multibo=
ot_mbi2.c
> index 18e766c7b31c..3883732df531 100644
> --- a/grub-core/loader/multiboot_mbi2.c
> +++ b/grub-core/loader/multiboot_mbi2.c
> @@ -315,8 +315,10 @@ grub_multiboot2_load (grub_file_t file, const char *=
filename)
>  	  grub_free (mld.buffer);
>  	  return err;
>  	}
> +
>        mld.link_base_addr =3D load_addr;
>        mld.load_base_addr =3D get_physical_target_address (ch);
> +      grub_multiboot2_highest_load =3D mld.load_base_addr + code_size;
>        source =3D get_virtual_current_address (ch);
>=20
>        grub_dprintf ("multiboot_loader", "link_base_addr=3D0x%x, load_bas=
e_addr=3D0x%x, "
> diff --git a/include/grub/multiboot.h b/include/grub/multiboot.h
> index bd0a9873e6c1..3d7c5ad29318 100644
> --- a/include/grub/multiboot.h
> +++ b/include/grub/multiboot.h
> @@ -107,6 +107,7 @@ grub_multiboot_load_elf (mbi_load_data_t *mld);
>  extern grub_size_t grub_multiboot_pure_size;
>  extern grub_size_t grub_multiboot_alloc_mbi;
>  extern grub_uint32_t grub_multiboot_payload_eip;
> +extern grub_uint64_t grub_multiboot_highest_load;
>=20
>=20
>  #endif /* ! GRUB_MULTIBOOT_HEADER */
> diff --git a/include/grub/multiboot2.h b/include/grub/multiboot2.h
> index 502d34ef1804..fa74508afcda 100644
> --- a/include/grub/multiboot2.h
> +++ b/include/grub/multiboot2.h
> @@ -27,6 +27,13 @@
>  #include <grub/types.h>
>  #include <grub/err.h>
>=20
> +typedef enum
> +  {
> +    GRUB_MULTIBOOT2_QUIRKS_NONE =3D 0,
> +    GRUB_MULTIBOOT2_QUIRK_MODULES_AFTER_KERNEL =3D 1
> +  } grub_multiboot2_quirks_t;
> +extern grub_multiboot2_quirks_t grub_multiboot2_quirks;
> +
>  extern struct grub_relocator *grub_multiboot2_relocator;
>=20
>  void grub_multiboot2 (int argc, char *argv[]);
> @@ -99,6 +106,7 @@ grub_multiboot2_load_elf (mbi_load_data_t *mld);
>  extern grub_size_t grub_multiboot2_pure_size;
>  extern grub_size_t grub_multiboot2_alloc_mbi;
>  extern grub_uint32_t grub_multiboot2_payload_eip;
> +extern grub_uint64_t grub_multiboot2_highest_load;
>=20
>=20
>  #endif /* ! GRUB_MULTIBOOT_HEADER */
> --
> 2.17.1


