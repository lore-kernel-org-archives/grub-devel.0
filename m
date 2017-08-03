Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ddHuW-0005uP-TH
	for mharc-grub-devel@gnu.org; Thu, 03 Aug 2017 11:19:40 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55288)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ddHuU-0005su-9N
	for grub-devel@gnu.org; Thu, 03 Aug 2017 11:19:39 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ddHuS-0002NT-QY
	for grub-devel@gnu.org; Thu, 03 Aug 2017 11:19:38 -0400
Received: from mail-yw0-x243.google.com ([2607:f8b0:4002:c05::243]:34003)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1ddHuS-0002Mt-LV
	for grub-devel@gnu.org; Thu, 03 Aug 2017 11:19:36 -0400
Received: by mail-yw0-x243.google.com with SMTP id t139so1011990ywg.1
	for <grub-devel@gnu.org>; Thu, 03 Aug 2017 08:19:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=M2gc6BLbPFF7cqjGAzvT3NAoVY+I0HiNWaoJ3/zfyFs=;
	b=cKkJEaniFNKTwPWIxE1xmlR/ZNJtRkXZOg5pdYnGq/APeDrrP/GNsviOOxlh+SABqi
	SGbgcLQjH6xxzlad9L1TTKK9YpcSN0HEdWTyqDUoJYiQGfEJo+DMn1H0yOeziPJOQm7j
	oZ6mD27Jpy53iVU1E3WGyJZludynml9CCVDCNekeuz7jIcgT2sOfmVJj5dnTUO2B+1Jn
	+XsixS4yhTuBJC7tuqk0cgrU2jdwuwE/Pg3hI+XpSG5zgeJhabKIAdJjdgIse3NriatZ
	1oYTrdcQds142Ktnwn/TIfiSJyldPE9Tv2IyKKpcqZ0W1Y5dX3KybBCS6tVvJmemaUrP
	3/pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=M2gc6BLbPFF7cqjGAzvT3NAoVY+I0HiNWaoJ3/zfyFs=;
	b=qbqxlxAl9Juw1NegGLlIDtwIxW2zwUXMI8MASIjdGJYkYSIc0AHDyXFUavZkz4y/ZT
	2vNOEYrC1eb4JtQxTjcd9ete6JAQOlA+/X8nU1GVDqO85yvFhdiK0/o1wSaKacfW1PKb
	F+3MNB/H7d2KWyAP4JXOa2PE9rYCLdurnncwaoyPVgVBrbndtUrTh4i99/W/Q5vHncAg
	TgY9N/HR6C+jyhe/xXXINd67Bgc4svSk0r9mLi6wUBNqrrpYwDfcDdHHN2ssVyYjc5cM
	Grx/yo/KacT5zC42cKEa03i+L7i4h/IwGxpbzG8w3rgWIPYE7m6PR7N06zEu2likyeVC
	qD6Q==
X-Gm-Message-State: AIVw112VLu827RPEluMmCZps9kcgg8VVZE6pFRdoCn5U6ZGnMMeP829F
	ock0VzQRmJtpGt1/UKRRIcyZKUGvKUuV
X-Received: by 10.37.196.130 with SMTP id u124mr1446074ybf.135.1501773575848; 
	Thu, 03 Aug 2017 08:19:35 -0700 (PDT)
MIME-Version: 1.0
References: <20170803100432.29913-1-leif.lindholm@linaro.org>
	<20170803100432.29913-3-leif.lindholm@linaro.org>
In-Reply-To: <20170803100432.29913-3-leif.lindholm@linaro.org>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 03 Aug 2017 15:19:25 +0000
Message-ID: <CAEaD8JNOjaz_iOwLPNL-jvZwgJpDQ7XkLWc9oc2=atOe3zNa9A@mail.gmail.com>
Subject: Re: [PATCH v2 02/14] efi: add central copy of grub_efi_find_mmap_size
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <dkiper@net-space.pl>
Content-Type: multipart/alternative; boundary="94eb2c0541f085a1a10555dae8c2"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c05::243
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
X-List-Received-Date: Thu, 03 Aug 2017 15:19:40 -0000

--94eb2c0541f085a1a10555dae8c2
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Looks good. But out of context the name is not descriptive enough. Can we
add a comment near declaration to clarify what this functions is for?

Le Thu, Aug 3, 2017 =C3=A0 12:07 PM, Leif Lindholm <leif.lindholm@linaro.or=
g> a
=C3=A9crit :

> There are several implementations of this function in the tree.
> Add a central version in grub-core/efi/mm.c.
>
> Taken from grub-core/loader/i386/linux.c, changing some hard-coded
> constants
> to use macros from efi/memory.h.
>
> Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
> ---
>  grub-core/kern/efi/mm.c | 44 +++++++++++++++++++++++++++++++++++++++++++=
+
>  include/grub/efi/efi.h  |  1 +
>  2 files changed, 45 insertions(+)
>
> diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
> index 20a47aaf5..31ca703ec 100644
> --- a/grub-core/kern/efi/mm.c
> +++ b/grub-core/kern/efi/mm.c
> @@ -217,6 +217,50 @@ grub_efi_finish_boot_services (grub_efi_uintn_t
> *outbuf_size, void *outbuf,
>    return GRUB_ERR_NONE;
>  }
>
> +grub_efi_uintn_t
> +grub_efi_find_mmap_size (void)
> +{
> +  static grub_efi_uintn_t mmap_size =3D 0;
> +
> +  if (mmap_size !=3D 0)
> +    return mmap_size;
> +
> +  mmap_size =3D 1 * GRUB_EFI_PAGE_SIZE;
> +  while (1)
> +    {
> +      int ret;
> +      grub_efi_memory_descriptor_t *mmap;
> +      grub_efi_uintn_t desc_size;
> +      grub_efi_uintn_t cur_mmap_size =3D mmap_size;
> +
> +      mmap =3D grub_malloc (cur_mmap_size);
> +      if (! mmap)
> +       return 0;
> +
> +      ret =3D grub_efi_get_memory_map (&cur_mmap_size, mmap, 0, &desc_si=
ze,
> 0);
> +      grub_free (mmap);
> +
> +      if (ret < 0)
> +       {
> +         grub_error (GRUB_ERR_IO, "cannot get memory map");
> +         return 0;
> +       }
> +      else if (ret > 0)
> +       break;
> +
> +      if (mmap_size < cur_mmap_size)
> +       mmap_size =3D cur_mmap_size;
> +      mmap_size +=3D GRUB_EFI_PAGE_SIZE;
> +    }
> +
> +  /* Increase the size a bit for safety, because GRUB allocates more on
> +     later, and EFI itself may allocate more.  */
> +  mmap_size +=3D 3 * GRUB_EFI_PAGE_SIZE;
> +
> +  mmap_size =3D ALIGN_UP (mmap_size, GRUB_EFI_PAGE_SIZE);
> +  return mmap_size;
> +}
> +
>  /* Get the memory map as defined in the EFI spec. Return 1 if successful=
,
>     return 0 if partial, or return -1 if an error occurs.  */
>  int
> diff --git a/include/grub/efi/efi.h b/include/grub/efi/efi.h
> index e9c601f34..3984de083 100644
> --- a/include/grub/efi/efi.h
> +++ b/include/grub/efi/efi.h
> @@ -42,6 +42,7 @@ EXPORT_FUNC(grub_efi_allocate_pages)
> (grub_efi_physical_address_t address,
>                                       grub_efi_uintn_t pages);
>  void EXPORT_FUNC(grub_efi_free_pages) (grub_efi_physical_address_t
> address,
>                                        grub_efi_uintn_t pages);
> +grub_efi_uintn_t EXPORT_FUNC(grub_efi_find_mmap_size) (void);
>  int
>  EXPORT_FUNC(grub_efi_get_memory_map) (grub_efi_uintn_t *memory_map_size,
>                                       grub_efi_memory_descriptor_t
> *memory_map,
> --
> 2.11.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--94eb2c0541f085a1a10555dae8c2
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Looks good. But out of context the name is not descriptive=
 enough. Can we add a comment near declaration to clarify what this functio=
ns is for?</div><br><div class=3D"gmail_quote"><div dir=3D"ltr">Le=C2=A0Thu=
, Aug 3, 2017 =C3=A0=C2=A012:07 PM, Leif Lindholm &lt;<a href=3D"mailto:lei=
f.lindholm@linaro.org">leif.lindholm@linaro.org</a>&gt; a =C3=A9crit=C2=A0:=
<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;bord=
er-left:1px #ccc solid;padding-left:1ex">There are several implementations =
of this function in the tree.<br>
Add a central version in grub-core/efi/mm.c.<br>
<br>
Taken from grub-core/loader/i386/linux.c, changing some hard-coded constant=
s<br>
to use macros from efi/memory.h.<br>
<br>
Signed-off-by: Leif Lindholm &lt;<a href=3D"mailto:leif.lindholm@linaro.org=
" target=3D"_blank">leif.lindholm@linaro.org</a>&gt;<br>
---<br>
=C2=A0grub-core/kern/efi/mm.c | 44 ++++++++++++++++++++++++++++++++++++++++=
++++<br>
=C2=A0include/grub/efi/efi.h=C2=A0 |=C2=A0 1 +<br>
=C2=A02 files changed, 45 insertions(+)<br>
<br>
diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c<br>
index 20a47aaf5..31ca703ec 100644<br>
--- a/grub-core/kern/efi/mm.c<br>
+++ b/grub-core/kern/efi/mm.c<br>
@@ -217,6 +217,50 @@ grub_efi_finish_boot_services (grub_efi_uintn_t *outbu=
f_size, void *outbuf,<br>
=C2=A0 =C2=A0return GRUB_ERR_NONE;<br>
=C2=A0}<br>
<br>
+grub_efi_uintn_t<br>
+grub_efi_find_mmap_size (void)<br>
+{<br>
+=C2=A0 static grub_efi_uintn_t mmap_size =3D 0;<br>
+<br>
+=C2=A0 if (mmap_size !=3D 0)<br>
+=C2=A0 =C2=A0 return mmap_size;<br>
+<br>
+=C2=A0 mmap_size =3D 1 * GRUB_EFI_PAGE_SIZE;<br>
+=C2=A0 while (1)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 int ret;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_efi_memory_descriptor_t *mmap;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_efi_uintn_t desc_size;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_efi_uintn_t cur_mmap_size =3D mmap_size;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 mmap =3D grub_malloc (cur_mmap_size);<br>
+=C2=A0 =C2=A0 =C2=A0 if (! mmap)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return 0;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 ret =3D grub_efi_get_memory_map (&amp;cur_mmap_size, =
mmap, 0, &amp;desc_size, 0);<br>
+=C2=A0 =C2=A0 =C2=A0 grub_free (mmap);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 if (ret &lt; 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_error (GRUB_ERR_IO, &quot;cannot ge=
t memory map&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return 0;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 else if (ret &gt; 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 if (mmap_size &lt; cur_mmap_size)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0mmap_size =3D cur_mmap_size;<br>
+=C2=A0 =C2=A0 =C2=A0 mmap_size +=3D GRUB_EFI_PAGE_SIZE;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 /* Increase the size a bit for safety, because GRUB allocates more =
on<br>
+=C2=A0 =C2=A0 =C2=A0later, and EFI itself may allocate more.=C2=A0 */<br>
+=C2=A0 mmap_size +=3D 3 * GRUB_EFI_PAGE_SIZE;<br>
+<br>
+=C2=A0 mmap_size =3D ALIGN_UP (mmap_size, GRUB_EFI_PAGE_SIZE);<br>
+=C2=A0 return mmap_size;<br>
+}<br>
+<br>
=C2=A0/* Get the memory map as defined in the EFI spec. Return 1 if success=
ful,<br>
=C2=A0 =C2=A0 return 0 if partial, or return -1 if an error occurs.=C2=A0 *=
/<br>
=C2=A0int<br>
diff --git a/include/grub/efi/efi.h b/include/grub/efi/efi.h<br>
index e9c601f34..3984de083 100644<br>
--- a/include/grub/efi/efi.h<br>
+++ b/include/grub/efi/efi.h<br>
@@ -42,6 +42,7 @@ EXPORT_FUNC(grub_efi_allocate_pages) (grub_efi_physical_a=
ddress_t address,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_efi_uintn_=
t pages);<br>
=C2=A0void EXPORT_FUNC(grub_efi_free_pages) (grub_efi_physical_address_t ad=
dress,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_efi_=
uintn_t pages);<br>
+grub_efi_uintn_t EXPORT_FUNC(grub_efi_find_mmap_size) (void);<br>
=C2=A0int<br>
=C2=A0EXPORT_FUNC(grub_efi_get_memory_map) (grub_efi_uintn_t *memory_map_si=
ze,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_efi_memory=
_descriptor_t *memory_map,<br>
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
</blockquote></div>

--94eb2c0541f085a1a10555dae8c2--

