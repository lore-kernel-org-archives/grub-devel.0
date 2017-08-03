Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ddICW-0007Xt-EB
	for mharc-grub-devel@gnu.org; Thu, 03 Aug 2017 11:38:16 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53752)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ddICS-0007UQ-M0
	for grub-devel@gnu.org; Thu, 03 Aug 2017 11:38:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ddICQ-0007Hb-KN
	for grub-devel@gnu.org; Thu, 03 Aug 2017 11:38:12 -0400
Received: from mail-yw0-x244.google.com ([2607:f8b0:4002:c05::244]:36532)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1ddICQ-0007GZ-Fg
	for grub-devel@gnu.org; Thu, 03 Aug 2017 11:38:10 -0400
Received: by mail-yw0-x244.google.com with SMTP id n83so1042448ywn.3
	for <grub-devel@gnu.org>; Thu, 03 Aug 2017 08:38:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=sQgYZOw95fAzRq7DWDTtroprXz+acVum1NJiaUMXF44=;
	b=UuhO+ACaHfagbuDHc2uoGxr5uu1+GFn6OdDF0B2mi2gbE0w9MSf/QpqA7xs8D+mjGs
	OsmVGGL9yIat+HyNcIRuZXEjwDPyHrUjDbl6ammV+sHxppkWbPwpqzbm9PCc4umI8you
	QvZlhyR44fuUGY2354SlDYGZX2THv1Y9L8dh/lWxl3gN7TxsUHJqMJ/ST+DbGmVdIcf+
	vnS9V3dzvW6aJ8+jGZoZaUp7gOPIyLxsfMT1F2/Pl8846oPF3VHwhIw2+ULK4vJPdkBa
	lD/HXYU9gFiIgGB5TgBvvYm9VaPU/k0JK2i5g/3M1DIWwQYPYIe1CQgbziRhSDem32ma
	FFQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=sQgYZOw95fAzRq7DWDTtroprXz+acVum1NJiaUMXF44=;
	b=imM9hLoym6y4YeEU+Y+F03zh8SI6c/Pw/QST5L6vH6TEGcgte6cE5FuSreS/SNd7bF
	NknNsn+wPztIL4DQgLSM3KRbZl5fU3zPNLFQOEDts3facxR49ih9lRCZCkWGjd1Zakl5
	O6NdJ62ebUDpijSnh6cbRooaA2Zfr3VAxxEKJiFsM6IjhXina/R8pOhsZQJKrFtqaMjo
	TQv4QAcImsaLQsNb2WdDLnyDDMrWY3nbs9d5xn8zY0Ol6KQgjOa8ab0OMeNiy8vW2lei
	5PiXso6ePbipe/reZkziuYdDeECFqo7dQAss/OPIyU2KKA3AGMxqHqjWbS0MTlTXTnen
	BD2w==
X-Gm-Message-State: AIVw112Lj1RBQ001NS7TrhBI+ezNXKoqhwULI1GuCjsDAjU+WOuULgdn
	BQVY9rMWOTAX/eKlkeBBRoWGw8ZEbad3
X-Received: by 10.37.175.139 with SMTP id g11mr1659428ybh.93.1501774689441;
	Thu, 03 Aug 2017 08:38:09 -0700 (PDT)
MIME-Version: 1.0
References: <20170803100432.29913-1-leif.lindholm@linaro.org>
	<20170803100432.29913-6-leif.lindholm@linaro.org>
In-Reply-To: <20170803100432.29913-6-leif.lindholm@linaro.org>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 03 Aug 2017 15:37:58 +0000
Message-ID: <CAEaD8JNbe+NLCkymapFtpsMDCi0TpGFrRkLzD9J9A9dbHJynOQ@mail.gmail.com>
Subject: Re: [PATCH v2 05/14] efi: refactor grub_efi_allocate_pages
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <dkiper@net-space.pl>
Content-Type: multipart/alternative; boundary="089e082401e0e5bc800555db2a0a"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c05::244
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
X-List-Received-Date: Thu, 03 Aug 2017 15:38:14 -0000

--089e082401e0e5bc800555db2a0a
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le Thu, Aug 3, 2017 =C3=A0 12:09 PM, Leif Lindholm <leif.lindholm@linaro.or=
g> a
=C3=A9crit :

> Expose a new function, grub_efi_allocate_pages_real(), making it possible
> to specify allocation type and memory type as supported by the UEFI
> AllocatePages boot service.
>
> Make grub_efi_allocate_pages() a consumer of the new function,
> maintaining its old functionality.
>
> Also delete some left-around #if 1/#else blocks in the affected
> functions.
>
> Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
> ---
>  grub-core/kern/efi/mm.c | 46
> ++++++++++++++++++++++++----------------------
>  include/grub/efi/efi.h  |  5 +++++
>  2 files changed, 29 insertions(+), 22 deletions(-)
>
> diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
> index 8413c19e5..1e62eff8f 100644
> --- a/grub-core/kern/efi/mm.c
> +++ b/grub-core/kern/efi/mm.c
> @@ -51,36 +51,20 @@ int grub_efi_is_finished =3D 0;
>
>  /* Allocate pages. Return the pointer to the first of allocated pages.  =
*/
>  void *
> -grub_efi_allocate_pages (grub_efi_physical_address_t address,
> -                        grub_efi_uintn_t pages)
> +grub_efi_allocate_pages_real (grub_efi_physical_address_t address,
> +                             grub_efi_uintn_t pages,
> +                             grub_efi_allocate_type_t alloctype,
> +                             grub_efi_memory_type_t memtype)
>  {
> -  grub_efi_allocate_type_t type;
>    grub_efi_status_t status;
>    grub_efi_boot_services_t *b;
>
> -#if 1
>    /* Limit the memory access to less than 4GB for 32-bit platforms.  */
>    if (address > GRUB_EFI_MAX_USABLE_ADDRESS)
>      return 0;
> -#endif
> -
> -#if 1
> -  if (address =3D=3D 0)
> -    {
> -      type =3D GRUB_EFI_ALLOCATE_MAX_ADDRESS;
> -      address =3D GRUB_EFI_MAX_USABLE_ADDRESS;
> -    }
> -  else
> -    type =3D GRUB_EFI_ALLOCATE_ADDRESS;
> -#else
> -  if (address =3D=3D 0)
> -    type =3D GRUB_EFI_ALLOCATE_ANY_PAGES;
> -  else
> -    type =3D GRUB_EFI_ALLOCATE_ADDRESS;
> -#endif
>
>    b =3D grub_efi_system_table->boot_services;
> -  status =3D efi_call_4 (b->allocate_pages, type, GRUB_EFI_LOADER_DATA,
> pages, &address);
> +  status =3D efi_call_4 (b->allocate_pages, alloctype, memtype, pages,
> &address);
>    if (status !=3D GRUB_EFI_SUCCESS)
>      return 0;
>
> @@ -89,7 +73,7 @@ grub_efi_allocate_pages (grub_efi_physical_address_t
> address,
>        /* Uggh, the address 0 was allocated... This is too annoying,
>          so reallocate another one.  */
>        address =3D GRUB_EFI_MAX_USABLE_ADDRESS;
> -      status =3D efi_call_4 (b->allocate_pages, type, GRUB_EFI_LOADER_DA=
TA,
> pages, &address);
> +      status =3D efi_call_4 (b->allocate_pages, alloctype, memtype, page=
s,
> &address);
>        grub_efi_free_pages (0, pages);
>        if (status !=3D GRUB_EFI_SUCCESS)
>         return 0;
> @@ -98,6 +82,24 @@ grub_efi_allocate_pages (grub_efi_physical_address_t
> address,
>    return (void *) ((grub_addr_t) address);
>  }
>
> +void *
> +grub_efi_allocate_pages (grub_efi_physical_address_t address,
> +                        grub_efi_uintn_t pages)
> +{
> +  grub_efi_allocate_type_t alloctype;
> +
> +  if (address =3D=3D 0)
> +    {
> +      alloctype =3D GRUB_EFI_ALLOCATE_MAX_ADDRESS;
> +      address =3D GRUB_EFI_MAX_USABLE_ADDRESS;
> +    }
> +  else
> +    alloctype =3D GRUB_EFI_ALLOCATE_ADDRESS;
>
I think this function needs to be split into 2:  grub_efi_allocate_fixed,
grub_efi_allocate_any_pages. Then _real suffix on the other function can be
dropped. However I'm fine if it's done at a later time

> +
> +  return grub_efi_allocate_pages_real (address, pages, alloctype,
> +                                      GRUB_EFI_LOADER_DATA);
> +}
> +
>  /* Free pages starting from ADDRESS.  */
>  void
>  grub_efi_free_pages (grub_efi_physical_address_t address,
> diff --git a/include/grub/efi/efi.h b/include/grub/efi/efi.h
> index 80ab56795..a58774efc 100644
> --- a/include/grub/efi/efi.h
> +++ b/include/grub/efi/efi.h
> @@ -38,6 +38,11 @@ void *EXPORT_FUNC(grub_efi_open_protocol)
> (grub_efi_handle_t handle,
>  int EXPORT_FUNC(grub_efi_set_text_mode) (int on);
>  void EXPORT_FUNC(grub_efi_stall) (grub_efi_uintn_t microseconds);
>  void *
> +EXPORT_FUNC(grub_efi_allocate_pages_real) (grub_efi_physical_address_t
> address,
> +                                          grub_efi_uintn_t pages,
> +                                          grub_efi_allocate_type_t
> alloctype,
> +                                          grub_efi_memory_type_t memtype=
);
> +void *
>  EXPORT_FUNC(grub_efi_allocate_pages) (grub_efi_physical_address_t addres=
s,
>                                       grub_efi_uintn_t pages);
>  void EXPORT_FUNC(grub_efi_free_pages) (grub_efi_physical_address_t
> address,
> --
> 2.11.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--089e082401e0e5bc800555db2a0a
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><br><br><div class=3D"gmail_quote"><div dir=3D"ltr">Le=C2=
=A0Thu, Aug 3, 2017 =C3=A0=C2=A012:09 PM, Leif Lindholm &lt;<a href=3D"mail=
to:leif.lindholm@linaro.org">leif.lindholm@linaro.org</a>&gt; a =C3=A9crit=
=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8=
ex;border-left:1px #ccc solid;padding-left:1ex">Expose a new function, grub=
_efi_allocate_pages_real(), making it possible<br>
to specify allocation type and memory type as supported by the UEFI<br>
AllocatePages boot service.<br>
<br>
Make grub_efi_allocate_pages() a consumer of the new function,<br>
maintaining its old functionality.<br>
<br>
Also delete some left-around #if 1/#else blocks in the affected<br>
functions.<br>
<br>
Signed-off-by: Leif Lindholm &lt;<a href=3D"mailto:leif.lindholm@linaro.org=
" target=3D"_blank">leif.lindholm@linaro.org</a>&gt;<br>
---<br>
=C2=A0grub-core/kern/efi/mm.c | 46 ++++++++++++++++++++++++----------------=
------<br>
=C2=A0include/grub/efi/efi.h=C2=A0 |=C2=A0 5 +++++<br>
=C2=A02 files changed, 29 insertions(+), 22 deletions(-)<br>
<br>
diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c<br>
index 8413c19e5..1e62eff8f 100644<br>
--- a/grub-core/kern/efi/mm.c<br>
+++ b/grub-core/kern/efi/mm.c<br>
@@ -51,36 +51,20 @@ int grub_efi_is_finished =3D 0;<br>
<br>
=C2=A0/* Allocate pages. Return the pointer to the first of allocated pages=
.=C2=A0 */<br>
=C2=A0void *<br>
-grub_efi_allocate_pages (grub_efi_physical_address_t address,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 grub_efi_uintn_t pages)<br>
+grub_efi_allocate_pages_real (grub_efi_physical_address_t address,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_efi_uintn_t pages,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_efi_allocate_type_t alloctype,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_efi_memory_type_t memtype)<br>
=C2=A0{<br>
-=C2=A0 grub_efi_allocate_type_t type;<br>
=C2=A0 =C2=A0grub_efi_status_t status;<br>
=C2=A0 =C2=A0grub_efi_boot_services_t *b;<br>
<br>
-#if 1<br>
=C2=A0 =C2=A0/* Limit the memory access to less than 4GB for 32-bit platfor=
ms.=C2=A0 */<br>
=C2=A0 =C2=A0if (address &gt; GRUB_EFI_MAX_USABLE_ADDRESS)<br>
=C2=A0 =C2=A0 =C2=A0return 0;<br>
-#endif<br>
-<br>
-#if 1<br>
-=C2=A0 if (address =3D=3D 0)<br>
-=C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 type =3D GRUB_EFI_ALLOCATE_MAX_ADDRESS;<br>
-=C2=A0 =C2=A0 =C2=A0 address =3D GRUB_EFI_MAX_USABLE_ADDRESS;<br>
-=C2=A0 =C2=A0 }<br>
-=C2=A0 else<br>
-=C2=A0 =C2=A0 type =3D GRUB_EFI_ALLOCATE_ADDRESS;<br>
-#else<br>
-=C2=A0 if (address =3D=3D 0)<br>
-=C2=A0 =C2=A0 type =3D GRUB_EFI_ALLOCATE_ANY_PAGES;<br>
-=C2=A0 else<br>
-=C2=A0 =C2=A0 type =3D GRUB_EFI_ALLOCATE_ADDRESS;<br>
-#endif<br>
<br>
=C2=A0 =C2=A0b =3D grub_efi_system_table-&gt;boot_services;<br>
-=C2=A0 status =3D efi_call_4 (b-&gt;allocate_pages, type, GRUB_EFI_LOADER_=
DATA, pages, &amp;address);<br>
+=C2=A0 status =3D efi_call_4 (b-&gt;allocate_pages, alloctype, memtype, pa=
ges, &amp;address);<br>
=C2=A0 =C2=A0if (status !=3D GRUB_EFI_SUCCESS)<br>
=C2=A0 =C2=A0 =C2=A0return 0;<br>
<br>
@@ -89,7 +73,7 @@ grub_efi_allocate_pages (grub_efi_physical_address_t addr=
ess,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0/* Uggh, the address 0 was allocated... This is =
too annoying,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0so reallocate another one.=C2=A0 */<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0address =3D GRUB_EFI_MAX_USABLE_ADDRESS;<br>
-=C2=A0 =C2=A0 =C2=A0 status =3D efi_call_4 (b-&gt;allocate_pages, type, GR=
UB_EFI_LOADER_DATA, pages, &amp;address);<br>
+=C2=A0 =C2=A0 =C2=A0 status =3D efi_call_4 (b-&gt;allocate_pages, alloctyp=
e, memtype, pages, &amp;address);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_efi_free_pages (0, pages);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (status !=3D GRUB_EFI_SUCCESS)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 return 0;<br>
@@ -98,6 +82,24 @@ grub_efi_allocate_pages (grub_efi_physical_address_t add=
ress,<br>
=C2=A0 =C2=A0return (void *) ((grub_addr_t) address);<br>
=C2=A0}<br>
<br>
+void *<br>
+grub_efi_allocate_pages (grub_efi_physical_address_t address,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 grub_efi_uintn_t pages)<br>
+{<br>
+=C2=A0 grub_efi_allocate_type_t alloctype;<br>
+<br>
+=C2=A0 if (address =3D=3D 0)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 alloctype =3D GRUB_EFI_ALLOCATE_MAX_ADDRESS;<br>
+=C2=A0 =C2=A0 =C2=A0 address =3D GRUB_EFI_MAX_USABLE_ADDRESS;<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 else<br>
+=C2=A0 =C2=A0 alloctype =3D GRUB_EFI_ALLOCATE_ADDRESS;<br></blockquote><di=
v>I think this function needs to be split into 2: =C2=A0grub_efi_allocate_f=
ixed, grub_efi_allocate_any_pages. Then _real suffix on the other function =
can be dropped. However I&#39;m fine if it&#39;s done at a later time</div>=
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
+<br>
+=C2=A0 return grub_efi_allocate_pages_real (address, pages, alloctype,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 GRUB_EFI_LOADER=
_DATA);<br>
+}<br>
+<br>
=C2=A0/* Free pages starting from ADDRESS.=C2=A0 */<br>
=C2=A0void<br>
=C2=A0grub_efi_free_pages (grub_efi_physical_address_t address,<br>
diff --git a/include/grub/efi/efi.h b/include/grub/efi/efi.h<br>
index 80ab56795..a58774efc 100644<br>
--- a/include/grub/efi/efi.h<br>
+++ b/include/grub/efi/efi.h<br>
@@ -38,6 +38,11 @@ void *EXPORT_FUNC(grub_efi_open_protocol) (grub_efi_hand=
le_t handle,<br>
=C2=A0int EXPORT_FUNC(grub_efi_set_text_mode) (int on);<br>
=C2=A0void EXPORT_FUNC(grub_efi_stall) (grub_efi_uintn_t microseconds);<br>
=C2=A0void *<br>
+EXPORT_FUNC(grub_efi_allocate_pages_real) (grub_efi_physical_address_t add=
ress,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 g=
rub_efi_uintn_t pages,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 g=
rub_efi_allocate_type_t alloctype,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 g=
rub_efi_memory_type_t memtype);<br>
+void *<br>
=C2=A0EXPORT_FUNC(grub_efi_allocate_pages) (grub_efi_physical_address_t add=
ress,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_efi_uintn_=
t pages);<br>
=C2=A0void EXPORT_FUNC(grub_efi_free_pages) (grub_efi_physical_address_t ad=
dress,<br>
--<br>
2.11.0<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div></div>

--089e082401e0e5bc800555db2a0a--

