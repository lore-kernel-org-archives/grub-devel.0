Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2A8DBC369C2
	for <grub-devel@archiver.kernel.org>; Tue, 22 Apr 2025 21:03:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u7Km4-0005eV-BY; Tue, 22 Apr 2025 17:03:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u7Km2-0005dU-VK
 for grub-devel@gnu.org; Tue, 22 Apr 2025 17:03:23 -0400
Received: from mail-lj1-x22b.google.com ([2a00:1450:4864:20::22b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u7Km0-0007wa-Ci
 for grub-devel@gnu.org; Tue, 22 Apr 2025 17:03:22 -0400
Received: by mail-lj1-x22b.google.com with SMTP id
 38308e7fff4ca-30effbfaf61so3377941fa.0
 for <grub-devel@gnu.org>; Tue, 22 Apr 2025 14:03:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1745355794; x=1745960594; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=KxO+9JsJeF3ARdjnbqDAAoXSq7Ck07GxGu2oSYG6TQw=;
 b=ng1B/DNk3LoQKPwD4bAfaoOcE3yt4tpPZrZHjgY0Z2AMvJAaoTUKyksKS6Q9DuSeVI
 85zO2VFxsQ/0zwQsBR4lXvU8SQmWrKbDNJIH4V7PMeeXNIIGNVp+DNK5leQCJMO6Jk2Q
 84JBl1RVZJkGCI+anIo9IgDKsW5rnW17gdr1lFvWCti/IZFlDKvDJSeCqshvrDwOUuHg
 vxgopD++AcJNKsp3djcHlW0oCWDah6IWmKCf/RsIWRTCubPwGfWQGeJoPfAPsrwYVhFd
 MLeJgxipHVfjIeuNlNDPylfvONSVD//KMInTKUTNxsAEfSV2QbRojKCmEHH8w0VuY5N7
 FE0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1745355794; x=1745960594;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=KxO+9JsJeF3ARdjnbqDAAoXSq7Ck07GxGu2oSYG6TQw=;
 b=OcvnEBU+QBkYNSa32dcQBeJKe6Gb8Levioom2kZWZNrDt+Fkr0fkTouIxMibQH/sXP
 64mwZ9j9Sv47/Rk+pJF/s/o7xryNyZzbxohlOmzUzMMto/1UUov4B48Q+QkLj0w2OB2w
 K1LbD4z0KPftYPb63ZdVycnOSoKb7ttFIhGHGbbltxYTU7uOdJlIN6T7pYCPWDNYRo+M
 4qEkZLS5UwyceDTGu65d3G5pIVd1eXNy+BXdv9XM7TG3QvVm/NAgKm1QcGrFIesS0g/v
 WFBNAPJ4O9rN45fCzEzbpEqLDYns+xG25c+iPtniIx3km7GTDgs/2qkOJVhC+qho4kw2
 /ImQ==
X-Gm-Message-State: AOJu0YyhyaK2X3Wq7P6x/SInmp2/kR6IlfJdBZuoZ8hGx18VXs3P5lX5
 smL6i73+OvGQg2prpOM3gueiE1K9/LjkwO4OzI0JfmC2fzypDAvYJSEWtEBLZZLAoxopP/FK+/L
 FprtEeUSJUDubV27xF6VbEVz+csOS50AU
X-Gm-Gg: ASbGnct05v/XRSP6JrExSvEXD9i0K6QOnh1SVaGGAyp2vyD14/KE/XISThfGAV3aWXN
 gIImrOGAyYWLB7IKf0NUfIvs2BKB6+uCu0XIEmJi6FKolR6Avm2RB1PsRs3KweFzUItV0v2eU1X
 6IVY9HCRq6CKdLVtcf6L2TWdw=
X-Google-Smtp-Source: AGHT+IFSqSGX0lxtxozwaxJw4amRoAdRm7y1exmtijYZjgjrS2OqqJtx7P5pjZwz6qZLK6o4V5+yzLEUpRQmio2yeHc=
X-Received: by 2002:a05:651c:20dc:20b0:30b:f2d7:1e7c with SMTP id
 38308e7fff4ca-3166e536038mr949071fa.5.1745355793952; Tue, 22 Apr 2025
 14:03:13 -0700 (PDT)
MIME-Version: 1.0
References: <20250422203331.947496-1-paymon@encs.concordia.ca>
In-Reply-To: <20250422203331.947496-1-paymon@encs.concordia.ca>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 23 Apr 2025 00:03:03 +0300
X-Gm-Features: ATxdqUHLjfYFEn-KU3E8V0rNUaMxJ_i60egyC0pp3H2pOdEvNbM39KncwQvgCZM
Message-ID: <CAEaD8JMvD=1jz2nXkSjW5QSBFFtiHODN2tKkZ17d9xQUBEFr0A@mail.gmail.com>
Subject: Re: [PATCH 1/2] x86_64-efi: Ensure that memory is mapped when
 allocating
To: Paymon MARANDI <paymon@encs.concordia.ca>
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::22b;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============5767085565481558622=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============5767085565481558622==
Content-Type: multipart/alternative; boundary="0000000000001af90006336450da"

--0000000000001af90006336450da
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

This will need fixes. I already have a newer version. Real problem though
is testing it

Regards
Vladimir 'phcoder' Serbinenko

Le mar. 22 avr. 2025, 23:33, Paymon MARANDI <paymon@encs.concordia.ca> a
=C3=A9crit :

> From: Vladimir Serbinenko <phcoder@gmail.com>
>
> This is a replacement workaround for EFIs that do not map memory above 4G
> and allows to increase maximum available address to 128TiB
> ---
>  grub-core/Makefile.core.def    |  1 +
>  grub-core/kern/efi/mm.c        | 10 ++++
>  grub-core/kern/x86_64/efi/mm.c | 84 ++++++++++++++++++++++++++++++++++
>  include/grub/efi/memory.h      |  5 ++
>  4 files changed, 100 insertions(+)
>  create mode 100644 grub-core/kern/x86_64/efi/mm.c
>
> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> index 7f8cb3f7d..57e76dda5 100644
> --- a/grub-core/Makefile.core.def
> +++ b/grub-core/Makefile.core.def
> @@ -219,6 +219,7 @@ kernel =3D {
>    efi =3D kern/efi/acpi.c;
>    efi =3D kern/efi/sb.c;
>    efi =3D kern/lockdown.c;
> +  x86_64_efi =3D kern/x86_64/efi/mm.c;
>    i386_coreboot =3D kern/i386/pc/acpi.c;
>    i386_multiboot =3D kern/i386/pc/acpi.c;
>    i386_coreboot =3D kern/acpi.c;
> diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
> index df238b165..60ac7ed00 100644
> --- a/grub-core/kern/efi/mm.c
> +++ b/grub-core/kern/efi/mm.c
> @@ -160,6 +160,16 @@ grub_efi_allocate_pages_real
> (grub_efi_physical_address_t address,
>         }
>      }
>
> +#ifdef __x86_64__
> +  status =3D grub_efi_arch_ensure_mapping (address, pages);
> +  if (status !=3D GRUB_EFI_SUCCESS)
> +    {
> +      b->free_pages (address, pages);
> +      grub_error (GRUB_ERR_OUT_OF_MEMORY, N_("out of memory"));
> +      return NULL;
> +    }
> +#endif
> +
>    grub_efi_store_alloc (address, pages);
>
>    return (void *) ((grub_addr_t) address);
> diff --git a/grub-core/kern/x86_64/efi/mm.c
> b/grub-core/kern/x86_64/efi/mm.c
> new file mode 100644
> index 000000000..01e2b9ac4
> --- /dev/null
> +++ b/grub-core/kern/x86_64/efi/mm.c
> @@ -0,0 +1,84 @@
> +/*
> + *  GRUB  --  GRand Unified Bootloader
> + *  Copyright (C) 2025  Free Software Foundation, Inc.
> + *
> + *  GRUB is free software: you can redistribute it and/or modify
> + *  it under the terms of the GNU General Public License as published by
> + *  the Free Software Foundation, either version 3 of the License, or
> + *  (at your option) any later version.
> + *
> + *  GRUB is distributed in the hope that it will be useful,
> + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> + *  GNU General Public License for more details.
> + *
> + *  You should have received a copy of the GNU General Public License
> + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> + */
> +
> +#include <grub/types.h>
> +#include <grub/misc.h>
> +#include <grub/mm.h>
> +#include <grub/err.h>
> +#include <grub/dl.h>
> +#include <grub/cache.h>
> +#include <grub/kernel.h>
> +#include <grub/efi/efi.h>
> +
> +static grub_efi_status_t
> +create_paging_entry(grub_uint64_t *entry)
> +{
> +  grub_efi_status_t status;
> +  grub_efi_boot_services_t *b;
> +
> +  grub_uint64_t address =3D 0xffffffff;
> +
> +  b =3D grub_efi_system_table->boot_services;
> +  /* TODO: Which type should it be?  */
> +  status =3D b->allocate_pages (GRUB_EFI_ALLOCATE_MAX_ADDRESS,
> GRUB_EFI_LOADER_DATA, 1, &address);
> +  if (status !=3D GRUB_EFI_SUCCESS)
> +    return status;
> +  *entry =3D address | 7;
> +  return GRUB_EFI_SUCCESS;
> +}
> +
> +grub_efi_status_t
> +grub_efi_arch_ensure_mapping (grub_efi_physical_address_t address,
> +                             grub_efi_uintn_t pages)
> +{
> +  grub_uint64_t cr3;
> +  asm volatile("movq   %%cr3, %0\n" : "=3Dr"(cr3));
> +  for (grub_uint64_t page =3D 0; page < pages; page++)
> +    {
> +      grub_uint64_t pageidx =3D (address >> 12) + page;
> +      grub_uint64_t *pt4 =3D (grub_uint64_t *) cr3;
> +      if (!(pt4[pageidx >> 27] & 1)) {
> +       grub_efi_status_t status =3D create_paging_entry(&pt4[pageidx >>
> 27]);
> +       if (status !=3D GRUB_EFI_SUCCESS)
> +         return status;
> +      }
> +      grub_uint64_t *pt3 =3D (grub_uint64_t *) (pt4[pageidx >> 27] &
> ~0xfff);
> +      if (!(pt3[pageidx >> 18] & 1)) {
> +       grub_efi_status_t status =3D create_paging_entry(&pt3[pageidx >>
> 18]);
> +       if (status !=3D GRUB_EFI_SUCCESS)
> +         return status;
> +      }
> +      if (pt3[pageidx >> 18] & 0x80)
> +       continue;
> +      grub_uint64_t *pt2 =3D (grub_uint64_t *) (pt3[pageidx >> 18] &
> ~0xfff);
> +      if (!(pt2[pageidx >> 9] & 1)) {
> +       grub_efi_status_t status =3D create_paging_entry(&pt3[pageidx >> =
9]);
> +       if (status !=3D GRUB_EFI_SUCCESS)
> +         return status;
> +      }
> +      if (pt2[pageidx >> 9] & 0x80)
> +       continue;
> +
> +      grub_uint64_t *pt1 =3D (grub_uint64_t *) (pt2[pageidx >> 9] & ~0xf=
ff);
> +      if (!(pt1[pageidx] & 1)) {
> +       pt1[pageidx] =3D (pageidx << 12) | 7;
> +      }
> +    }
> +
> +  return GRUB_EFI_SUCCESS;
> +}
> diff --git a/include/grub/efi/memory.h b/include/grub/efi/memory.h
> index 08fe62277..2e5e4f84a 100644
> --- a/include/grub/efi/memory.h
> +++ b/include/grub/efi/memory.h
> @@ -21,6 +21,7 @@
>
>  #include <grub/err.h>
>  #include <grub/types.h>
> +#include <grub/efi/api.h>
>
>  /* The term "page" in UEFI refers only to a 4 KiB-aligned 4 KiB size
> region of
>     memory. It is not concerned with underlying translation management
> concepts,
> @@ -35,4 +36,8 @@ grub_err_t grub_machine_mmap_register (grub_uint64_t
> start, grub_uint64_t size,
>                                        int type, int handle);
>  grub_err_t grub_machine_mmap_unregister (int handle);
>
> +grub_efi_status_t
> +grub_efi_arch_ensure_mapping (grub_efi_physical_address_t address,
> +                             grub_efi_uintn_t pages);
> +
>  #endif /* ! GRUB_MEMORY_MACHINE_HEADER */
> --
> 2.49.0
>
>

--0000000000001af90006336450da
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>This will need fixes. I already have a newer version=
. Real problem though is testing it</div><div><br></div><div data-smartmail=
=3D"gmail_signature">Regards<br>Vladimir &#39;phcoder&#39; Serbinenko<br></=
div></div><br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"=
ltr" class=3D"gmail_attr">Le mar. 22 avr. 2025, 23:33, Paymon MARANDI &lt;<=
a href=3D"mailto:paymon@encs.concordia.ca">paymon@encs.concordia.ca</a>&gt;=
 a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"ma=
rgin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">From: Vladimir=
 Serbinenko &lt;<a href=3D"mailto:phcoder@gmail.com" target=3D"_blank" rel=
=3D"noreferrer">phcoder@gmail.com</a>&gt;<br>
<br>
This is a replacement workaround for EFIs that do not map memory above 4G<b=
r>
and allows to increase maximum available address to 128TiB<br>
---<br>
=C2=A0grub-core/Makefile.core.def=C2=A0 =C2=A0 |=C2=A0 1 +<br>
=C2=A0grub-core/kern/efi/mm.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 | 10 ++++<br>
=C2=A0grub-core/kern/x86_64/efi/mm.c | 84 +++++++++++++++++++++++++++++++++=
+<br>
=C2=A0include/grub/efi/memory.h=C2=A0 =C2=A0 =C2=A0 |=C2=A0 5 ++<br>
=C2=A04 files changed, 100 insertions(+)<br>
=C2=A0create mode 100644 grub-core/kern/x86_64/efi/mm.c<br>
<br>
diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def<br>
index 7f8cb3f7d..57e76dda5 100644<br>
--- a/grub-core/Makefile.core.def<br>
+++ b/grub-core/Makefile.core.def<br>
@@ -219,6 +219,7 @@ kernel =3D {<br>
=C2=A0 =C2=A0efi =3D kern/efi/acpi.c;<br>
=C2=A0 =C2=A0efi =3D kern/efi/sb.c;<br>
=C2=A0 =C2=A0efi =3D kern/lockdown.c;<br>
+=C2=A0 x86_64_efi =3D kern/x86_64/efi/mm.c;<br>
=C2=A0 =C2=A0i386_coreboot =3D kern/i386/pc/acpi.c;<br>
=C2=A0 =C2=A0i386_multiboot =3D kern/i386/pc/acpi.c;<br>
=C2=A0 =C2=A0i386_coreboot =3D kern/acpi.c;<br>
diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c<br>
index df238b165..60ac7ed00 100644<br>
--- a/grub-core/kern/efi/mm.c<br>
+++ b/grub-core/kern/efi/mm.c<br>
@@ -160,6 +160,16 @@ grub_efi_allocate_pages_real (grub_efi_physical_addres=
s_t address,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0 =C2=A0}<br>
<br>
+#ifdef __x86_64__<br>
+=C2=A0 status =3D grub_efi_arch_ensure_mapping (address, pages);<br>
+=C2=A0 if (status !=3D GRUB_EFI_SUCCESS)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 b-&gt;free_pages (address, pages);<br>
+=C2=A0 =C2=A0 =C2=A0 grub_error (GRUB_ERR_OUT_OF_MEMORY, N_(&quot;out of m=
emory&quot;));<br>
+=C2=A0 =C2=A0 =C2=A0 return NULL;<br>
+=C2=A0 =C2=A0 }<br>
+#endif<br>
+<br>
=C2=A0 =C2=A0grub_efi_store_alloc (address, pages);<br>
<br>
=C2=A0 =C2=A0return (void *) ((grub_addr_t) address);<br>
diff --git a/grub-core/kern/x86_64/efi/mm.c b/grub-core/kern/x86_64/efi/mm.=
c<br>
new file mode 100644<br>
index 000000000..01e2b9ac4<br>
--- /dev/null<br>
+++ b/grub-core/kern/x86_64/efi/mm.c<br>
@@ -0,0 +1,84 @@<br>
+/*<br>
+ *=C2=A0 GRUB=C2=A0 --=C2=A0 GRand Unified Bootloader<br>
+ *=C2=A0 Copyright (C) 2025=C2=A0 Free Software Foundation, Inc.<br>
+ *<br>
+ *=C2=A0 GRUB is free software: you can redistribute it and/or modify<br>
+ *=C2=A0 it under the terms of the GNU General Public License as published=
 by<br>
+ *=C2=A0 the Free Software Foundation, either version 3 of the License, or=
<br>
+ *=C2=A0 (at your option) any later version.<br>
+ *<br>
+ *=C2=A0 GRUB is distributed in the hope that it will be useful,<br>
+ *=C2=A0 but WITHOUT ANY WARRANTY; without even the implied warranty of<br=
>
+ *=C2=A0 MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.=C2=A0 See th=
e<br>
+ *=C2=A0 GNU General Public License for more details.<br>
+ *<br>
+ *=C2=A0 You should have received a copy of the GNU General Public License=
<br>
+ *=C2=A0 along with GRUB.=C2=A0 If not, see &lt;<a href=3D"http://www.gnu.=
org/licenses/" rel=3D"noreferrer noreferrer" target=3D"_blank">http://www.g=
nu.org/licenses/</a>&gt;.<br>
+ */<br>
+<br>
+#include &lt;grub/types.h&gt;<br>
+#include &lt;grub/misc.h&gt;<br>
+#include &lt;grub/mm.h&gt;<br>
+#include &lt;grub/err.h&gt;<br>
+#include &lt;grub/dl.h&gt;<br>
+#include &lt;grub/cache.h&gt;<br>
+#include &lt;grub/kernel.h&gt;<br>
+#include &lt;grub/efi/efi.h&gt;<br>
+<br>
+static grub_efi_status_t<br>
+create_paging_entry(grub_uint64_t *entry)<br>
+{<br>
+=C2=A0 grub_efi_status_t status;<br>
+=C2=A0 grub_efi_boot_services_t *b;<br>
+<br>
+=C2=A0 grub_uint64_t address =3D 0xffffffff;<br>
+<br>
+=C2=A0 b =3D grub_efi_system_table-&gt;boot_services;<br>
+=C2=A0 /* TODO: Which type should it be?=C2=A0 */<br>
+=C2=A0 status =3D b-&gt;allocate_pages (GRUB_EFI_ALLOCATE_MAX_ADDRESS, GRU=
B_EFI_LOADER_DATA, 1, &amp;address);<br>
+=C2=A0 if (status !=3D GRUB_EFI_SUCCESS)<br>
+=C2=A0 =C2=A0 return status;<br>
+=C2=A0 *entry =3D address | 7;<br>
+=C2=A0 return GRUB_EFI_SUCCESS;<br>
+}<br>
+<br>
+grub_efi_status_t<br>
+grub_efi_arch_ensure_mapping (grub_efi_physical_address_t address,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_efi_uintn_t pages)<br>
+{<br>
+=C2=A0 grub_uint64_t cr3;<br>
+=C2=A0 asm volatile(&quot;movq=C2=A0 =C2=A0%%cr3, %0\n&quot; : &quot;=3Dr&=
quot;(cr3));<br>
+=C2=A0 for (grub_uint64_t page =3D 0; page &lt; pages; page++)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_uint64_t pageidx =3D (address &gt;&gt; 12) + pag=
e;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_uint64_t *pt4 =3D (grub_uint64_t *) cr3;<br>
+=C2=A0 =C2=A0 =C2=A0 if (!(pt4[pageidx &gt;&gt; 27] &amp; 1)) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_efi_status_t status =3D create_paging_entr=
y(&amp;pt4[pageidx &gt;&gt; 27]);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (status !=3D GRUB_EFI_SUCCESS)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return status;<br>
+=C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 =C2=A0 grub_uint64_t *pt3 =3D (grub_uint64_t *) (pt4[pageidx=
 &gt;&gt; 27] &amp; ~0xfff);<br>
+=C2=A0 =C2=A0 =C2=A0 if (!(pt3[pageidx &gt;&gt; 18] &amp; 1)) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_efi_status_t status =3D create_paging_entr=
y(&amp;pt3[pageidx &gt;&gt; 18]);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (status !=3D GRUB_EFI_SUCCESS)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return status;<br>
+=C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 =C2=A0 if (pt3[pageidx &gt;&gt; 18] &amp; 0x80)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0continue;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_uint64_t *pt2 =3D (grub_uint64_t *) (pt3[pageidx=
 &gt;&gt; 18] &amp; ~0xfff);<br>
+=C2=A0 =C2=A0 =C2=A0 if (!(pt2[pageidx &gt;&gt; 9] &amp; 1)) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_efi_status_t status =3D create_paging_entr=
y(&amp;pt3[pageidx &gt;&gt; 9]);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (status !=3D GRUB_EFI_SUCCESS)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return status;<br>
+=C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 =C2=A0 if (pt2[pageidx &gt;&gt; 9] &amp; 0x80)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0continue;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 grub_uint64_t *pt1 =3D (grub_uint64_t *) (pt2[pageidx=
 &gt;&gt; 9] &amp; ~0xfff);<br>
+=C2=A0 =C2=A0 =C2=A0 if (!(pt1[pageidx] &amp; 1)) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0pt1[pageidx] =3D (pageidx &lt;&lt; 12) | 7;<br>
+=C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 return GRUB_EFI_SUCCESS;<br>
+}<br>
diff --git a/include/grub/efi/memory.h b/include/grub/efi/memory.h<br>
index 08fe62277..2e5e4f84a 100644<br>
--- a/include/grub/efi/memory.h<br>
+++ b/include/grub/efi/memory.h<br>
@@ -21,6 +21,7 @@<br>
<br>
=C2=A0#include &lt;grub/err.h&gt;<br>
=C2=A0#include &lt;grub/types.h&gt;<br>
+#include &lt;grub/efi/api.h&gt;<br>
<br>
=C2=A0/* The term &quot;page&quot; in UEFI refers only to a 4 KiB-aligned 4=
 KiB size region of<br>
=C2=A0 =C2=A0 memory. It is not concerned with underlying translation manag=
ement concepts,<br>
@@ -35,4 +36,8 @@ grub_err_t grub_machine_mmap_register (grub_uint64_t star=
t, grub_uint64_t size,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0int type,=
 int handle);<br>
=C2=A0grub_err_t grub_machine_mmap_unregister (int handle);<br>
<br>
+grub_efi_status_t<br>
+grub_efi_arch_ensure_mapping (grub_efi_physical_address_t address,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_efi_uintn_t pages);<br>
+<br>
=C2=A0#endif /* ! GRUB_MEMORY_MACHINE_HEADER */<br>
-- <br>
2.49.0<br>
<br>
</blockquote></div>

--0000000000001af90006336450da--


--===============5767085565481558622==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5767085565481558622==--

