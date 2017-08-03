Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ddHvB-0006O2-3n
	for mharc-grub-devel@gnu.org; Thu, 03 Aug 2017 11:20:21 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56261)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ddHv6-0006MB-EY
	for grub-devel@gnu.org; Thu, 03 Aug 2017 11:20:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ddHv4-0003Lr-Ox
	for grub-devel@gnu.org; Thu, 03 Aug 2017 11:20:16 -0400
Received: from mail-yw0-x241.google.com ([2607:f8b0:4002:c05::241]:35328)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1ddHv4-0003LW-J3
	for grub-devel@gnu.org; Thu, 03 Aug 2017 11:20:14 -0400
Received: by mail-yw0-x241.google.com with SMTP id l82so1011245ywc.2
	for <grub-devel@gnu.org>; Thu, 03 Aug 2017 08:20:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=zNN8Lhic0mg8kExqTn9qYH+Y9NH2zoeYfYxvTAbDmqk=;
	b=TXVhnDN5BqGfdPYscz5PSOqlu4Pl+x1ufVFkZe4mqTT+rJI8FFGP71TPM6MfmYTIaO
	hO+w6awSCLSqNdeJu+QUPDKdqk2cbPHE5xsLVIQHAsqwhOy3Kq3thU5gvlT6y0QEwSjc
	DFtqYZUguoPJfBy4SJ6CLNqkyneGcDLKHPzXplWh/iijmDqeEeUtNM9Edgng8FFuphlO
	eJVQcxD1KSaT9HIckm/ivZ7kx0WqDDdaH+xW6+4CC/wvHEFyu+k9iGjyoUHGjZfdoB5K
	4m/edd6E1+Mi8JDnNTSsbQlt1ruDupJr2fPHG2+vulIr92VKwYFKSHD3hRUUHqsrsxxX
	Se8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=zNN8Lhic0mg8kExqTn9qYH+Y9NH2zoeYfYxvTAbDmqk=;
	b=e2SEsBC2sahvM5cYeUhpQTKZRVMZ3nqjMqOYUllGVQJQDvyzyhotN57wa/9qNAWICF
	jsxg82L5t+GLuV6KW5Hbx6+KiKHncWOJfQpJhoIgJcbhv/jYOiApkdd1x1NP6ILK5ASq
	9FpnTdDDIE0n3vEC8s+GEDegUSSY0qjeZFKntf5iNvRt1OASEkRtSX/mzWBOWmbBDKbm
	u2zCreYgWfEm9bEgl4cXpCNLvkr92OiVSyWhnk14cw7+Ozs36wH2rSKknO+Yg3c5O2G1
	9uVc1qPwc3YCqXcRdFcNrIhCNqexrz1Uae7fIiOKueXn/5YW8e+HfL2T1z1hf/s+BhrW
	JPZA==
X-Gm-Message-State: AIVw1134Y63ETivL/2iUYZ3GYpVUYZyxM7T52456Ky4XgYpZm/4MduHE
	o6fGDIW30y84o5xuke7knUyntJa0Geli
X-Received: by 10.13.216.85 with SMTP id a82mr1478129ywe.122.1501773613664;
	Thu, 03 Aug 2017 08:20:13 -0700 (PDT)
MIME-Version: 1.0
References: <20170803100432.29913-1-leif.lindholm@linaro.org>
	<20170803100432.29913-4-leif.lindholm@linaro.org>
In-Reply-To: <20170803100432.29913-4-leif.lindholm@linaro.org>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 03 Aug 2017 15:20:03 +0000
Message-ID: <CAEaD8JPtOrO-9j9RhVxDCmjr+Q9GxjSK6RK5TyHYwNvjgd4Gjg@mail.gmail.com>
Subject: Re: [PATCH v2 03/14] loader: drop local implementations of
	find_efi_mmap_size
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <dkiper@net-space.pl>
Content-Type: multipart/alternative; boundary="001a114e3d8ac6b2e80555daeafa"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c05::241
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
X-List-Received-Date: Thu, 03 Aug 2017 15:20:18 -0000

--001a114e3d8ac6b2e80555daeafa
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

LGTM

Le Thu, Aug 3, 2017 =C3=A0 12:07 PM, Leif Lindholm <leif.lindholm@linaro.or=
g> a
=C3=A9crit :

> Now we have a grub_efi_find_mmap_size, replace near-identical
> implementations
> in i386/linux and mbi2 loaders with calls to that one.
>
> Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
> ---
>  grub-core/loader/i386/linux.c     | 51
> +--------------------------------------
>  grub-core/loader/multiboot_mbi2.c | 38 +----------------------------
>  2 files changed, 2 insertions(+), 87 deletions(-)
>
> diff --git a/grub-core/loader/i386/linux.c b/grub-core/loader/i386/linux.=
c
> index 083f9417c..dfd50472f 100644
> --- a/grub-core/loader/i386/linux.c
> +++ b/grub-core/loader/i386/linux.c
> @@ -101,55 +101,6 @@ page_align (grub_size_t size)
>    return (size + (1 << 12) - 1) & (~((1 << 12) - 1));
>  }
>
> -#ifdef GRUB_MACHINE_EFI
> -/* Find the optimal number of pages for the memory map. Is it better to
> -   move this code to efi/mm.c?  */
> -static grub_efi_uintn_t
> -find_efi_mmap_size (void)
> -{
> -  static grub_efi_uintn_t mmap_size =3D 0;
> -
> -  if (mmap_size !=3D 0)
> -    return mmap_size;
> -
> -  mmap_size =3D (1 << 12);
> -  while (1)
> -    {
> -      int ret;
> -      grub_efi_memory_descriptor_t *mmap;
> -      grub_efi_uintn_t desc_size;
> -      grub_efi_uintn_t cur_mmap_size =3D mmap_size;
> -
> -      mmap =3D grub_malloc (cur_mmap_size);
> -      if (! mmap)
> -       return 0;
> -
> -      ret =3D grub_efi_get_memory_map (&cur_mmap_size, mmap, 0, &desc_si=
ze,
> 0);
> -      grub_free (mmap);
> -
> -      if (ret < 0)
> -       {
> -         grub_error (GRUB_ERR_IO, "cannot get memory map");
> -         return 0;
> -       }
> -      else if (ret > 0)
> -       break;
> -
> -      if (mmap_size < cur_mmap_size)
> -       mmap_size =3D cur_mmap_size;
> -      mmap_size +=3D (1 << 12);
> -    }
> -
> -  /* Increase the size a bit for safety, because GRUB allocates more on
> -     later, and EFI itself may allocate more.  */
> -  mmap_size +=3D (3 << 12);
> -
> -  mmap_size =3D page_align (mmap_size);
> -  return mmap_size;
> -}
> -
> -#endif
> -
>  /* Helper for find_mmap_size.  */
>  static int
>  count_hook (grub_uint64_t addr __attribute__ ((unused)),
> @@ -560,7 +511,7 @@ grub_linux_boot (void)
>    ctx.real_size =3D ALIGN_UP (cl_offset + maximal_cmdline_size, 4096);
>
>  #ifdef GRUB_MACHINE_EFI
> -  efi_mmap_size =3D find_efi_mmap_size ();
> +  efi_mmap_size =3D grub_efi_find_mmap_size ();
>    if (efi_mmap_size =3D=3D 0)
>      return grub_errno;
>  #endif
> diff --git a/grub-core/loader/multiboot_mbi2.c
> b/grub-core/loader/multiboot_mbi2.c
> index b0679a9f6..b5f961494 100644
> --- a/grub-core/loader/multiboot_mbi2.c
> +++ b/grub-core/loader/multiboot_mbi2.c
> @@ -407,42 +407,6 @@ acpiv2_size (void)
>
>  static grub_efi_uintn_t efi_mmap_size =3D 0;
>
> -/* Find the optimal number of pages for the memory map. Is it better to
> -   move this code to efi/mm.c?  */
> -static void
> -find_efi_mmap_size (void)
> -{
> -  efi_mmap_size =3D (1 << 12);
> -  while (1)
> -    {
> -      int ret;
> -      grub_efi_memory_descriptor_t *mmap;
> -      grub_efi_uintn_t desc_size;
> -      grub_efi_uintn_t cur_mmap_size =3D efi_mmap_size;
> -
> -      mmap =3D grub_malloc (cur_mmap_size);
> -      if (! mmap)
> -       return;
> -
> -      ret =3D grub_efi_get_memory_map (&cur_mmap_size, mmap, 0, &desc_si=
ze,
> 0);
> -      grub_free (mmap);
> -
> -      if (ret < 0)
> -       return;
> -      else if (ret > 0)
> -       break;
> -
> -      if (efi_mmap_size < cur_mmap_size)
> -       efi_mmap_size =3D cur_mmap_size;
> -      efi_mmap_size +=3D (1 << 12);
> -    }
> -
> -  /* Increase the size a bit for safety, because GRUB allocates more on
> -     later, and EFI itself may allocate more.  */
> -  efi_mmap_size +=3D (3 << 12);
> -
> -  efi_mmap_size =3D ALIGN_UP (efi_mmap_size, 4096);
> -}
>  #endif
>
>  static grub_size_t
> @@ -463,7 +427,7 @@ grub_multiboot_get_mbi_size (void)
>  {
>  #ifdef GRUB_MACHINE_EFI
>    if (!keep_bs && !efi_mmap_size)
> -    find_efi_mmap_size ();
> +    efi_mmap_size =3D grub_efi_find_mmap_size ();
>  #endif
>    return 2 * sizeof (grub_uint32_t) + sizeof (struct multiboot_tag)
>      + sizeof (struct multiboot_tag)
> --
> 2.11.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a114e3d8ac6b2e80555daeafa
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">LGTM</div><br><div class=3D"gmail_quote"><div dir=3D"ltr">=
Le=C2=A0Thu, Aug 3, 2017 =C3=A0=C2=A012:07 PM, Leif Lindholm &lt;<a href=3D=
"mailto:leif.lindholm@linaro.org">leif.lindholm@linaro.org</a>&gt; a =C3=A9=
crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 =
0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Now we have a grub_efi_=
find_mmap_size, replace near-identical implementations<br>
in i386/linux and mbi2 loaders with calls to that one.<br>
<br>
Signed-off-by: Leif Lindholm &lt;<a href=3D"mailto:leif.lindholm@linaro.org=
" target=3D"_blank">leif.lindholm@linaro.org</a>&gt;<br>
---<br>
=C2=A0grub-core/loader/i386/linux.c=C2=A0 =C2=A0 =C2=A0| 51 +--------------=
------------------------<br>
=C2=A0grub-core/loader/multiboot_mbi2.c | 38 +----------------------------<=
br>
=C2=A02 files changed, 2 insertions(+), 87 deletions(-)<br>
<br>
diff --git a/grub-core/loader/i386/linux.c b/grub-core/loader/i386/linux.c<=
br>
index 083f9417c..dfd50472f 100644<br>
--- a/grub-core/loader/i386/linux.c<br>
+++ b/grub-core/loader/i386/linux.c<br>
@@ -101,55 +101,6 @@ page_align (grub_size_t size)<br>
=C2=A0 =C2=A0return (size + (1 &lt;&lt; 12) - 1) &amp; (~((1 &lt;&lt; 12) -=
 1));<br>
=C2=A0}<br>
<br>
-#ifdef GRUB_MACHINE_EFI<br>
-/* Find the optimal number of pages for the memory map. Is it better to<br=
>
-=C2=A0 =C2=A0move this code to efi/mm.c?=C2=A0 */<br>
-static grub_efi_uintn_t<br>
-find_efi_mmap_size (void)<br>
-{<br>
-=C2=A0 static grub_efi_uintn_t mmap_size =3D 0;<br>
-<br>
-=C2=A0 if (mmap_size !=3D 0)<br>
-=C2=A0 =C2=A0 return mmap_size;<br>
-<br>
-=C2=A0 mmap_size =3D (1 &lt;&lt; 12);<br>
-=C2=A0 while (1)<br>
-=C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 int ret;<br>
-=C2=A0 =C2=A0 =C2=A0 grub_efi_memory_descriptor_t *mmap;<br>
-=C2=A0 =C2=A0 =C2=A0 grub_efi_uintn_t desc_size;<br>
-=C2=A0 =C2=A0 =C2=A0 grub_efi_uintn_t cur_mmap_size =3D mmap_size;<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 mmap =3D grub_malloc (cur_mmap_size);<br>
-=C2=A0 =C2=A0 =C2=A0 if (! mmap)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0return 0;<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 ret =3D grub_efi_get_memory_map (&amp;cur_mmap_size, =
mmap, 0, &amp;desc_size, 0);<br>
-=C2=A0 =C2=A0 =C2=A0 grub_free (mmap);<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 if (ret &lt; 0)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_error (GRUB_ERR_IO, &quot;cannot ge=
t memory map&quot;);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return 0;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
-=C2=A0 =C2=A0 =C2=A0 else if (ret &gt; 0)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 if (mmap_size &lt; cur_mmap_size)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0mmap_size =3D cur_mmap_size;<br>
-=C2=A0 =C2=A0 =C2=A0 mmap_size +=3D (1 &lt;&lt; 12);<br>
-=C2=A0 =C2=A0 }<br>
-<br>
-=C2=A0 /* Increase the size a bit for safety, because GRUB allocates more =
on<br>
-=C2=A0 =C2=A0 =C2=A0later, and EFI itself may allocate more.=C2=A0 */<br>
-=C2=A0 mmap_size +=3D (3 &lt;&lt; 12);<br>
-<br>
-=C2=A0 mmap_size =3D page_align (mmap_size);<br>
-=C2=A0 return mmap_size;<br>
-}<br>
-<br>
-#endif<br>
-<br>
=C2=A0/* Helper for find_mmap_size.=C2=A0 */<br>
=C2=A0static int<br>
=C2=A0count_hook (grub_uint64_t addr __attribute__ ((unused)),<br>
@@ -560,7 +511,7 @@ grub_linux_boot (void)<br>
=C2=A0 =C2=A0ctx.real_size =3D ALIGN_UP (cl_offset + maximal_cmdline_size, =
4096);<br>
<br>
=C2=A0#ifdef GRUB_MACHINE_EFI<br>
-=C2=A0 efi_mmap_size =3D find_efi_mmap_size ();<br>
+=C2=A0 efi_mmap_size =3D grub_efi_find_mmap_size ();<br>
=C2=A0 =C2=A0if (efi_mmap_size =3D=3D 0)<br>
=C2=A0 =C2=A0 =C2=A0return grub_errno;<br>
=C2=A0#endif<br>
diff --git a/grub-core/loader/multiboot_mbi2.c b/grub-core/loader/multiboot=
_mbi2.c<br>
index b0679a9f6..b5f961494 100644<br>
--- a/grub-core/loader/multiboot_mbi2.c<br>
+++ b/grub-core/loader/multiboot_mbi2.c<br>
@@ -407,42 +407,6 @@ acpiv2_size (void)<br>
<br>
=C2=A0static grub_efi_uintn_t efi_mmap_size =3D 0;<br>
<br>
-/* Find the optimal number of pages for the memory map. Is it better to<br=
>
-=C2=A0 =C2=A0move this code to efi/mm.c?=C2=A0 */<br>
-static void<br>
-find_efi_mmap_size (void)<br>
-{<br>
-=C2=A0 efi_mmap_size =3D (1 &lt;&lt; 12);<br>
-=C2=A0 while (1)<br>
-=C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 int ret;<br>
-=C2=A0 =C2=A0 =C2=A0 grub_efi_memory_descriptor_t *mmap;<br>
-=C2=A0 =C2=A0 =C2=A0 grub_efi_uintn_t desc_size;<br>
-=C2=A0 =C2=A0 =C2=A0 grub_efi_uintn_t cur_mmap_size =3D efi_mmap_size;<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 mmap =3D grub_malloc (cur_mmap_size);<br>
-=C2=A0 =C2=A0 =C2=A0 if (! mmap)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0return;<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 ret =3D grub_efi_get_memory_map (&amp;cur_mmap_size, =
mmap, 0, &amp;desc_size, 0);<br>
-=C2=A0 =C2=A0 =C2=A0 grub_free (mmap);<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 if (ret &lt; 0)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0return;<br>
-=C2=A0 =C2=A0 =C2=A0 else if (ret &gt; 0)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 if (efi_mmap_size &lt; cur_mmap_size)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0efi_mmap_size =3D cur_mmap_size;<br>
-=C2=A0 =C2=A0 =C2=A0 efi_mmap_size +=3D (1 &lt;&lt; 12);<br>
-=C2=A0 =C2=A0 }<br>
-<br>
-=C2=A0 /* Increase the size a bit for safety, because GRUB allocates more =
on<br>
-=C2=A0 =C2=A0 =C2=A0later, and EFI itself may allocate more.=C2=A0 */<br>
-=C2=A0 efi_mmap_size +=3D (3 &lt;&lt; 12);<br>
-<br>
-=C2=A0 efi_mmap_size =3D ALIGN_UP (efi_mmap_size, 4096);<br>
-}<br>
=C2=A0#endif<br>
<br>
=C2=A0static grub_size_t<br>
@@ -463,7 +427,7 @@ grub_multiboot_get_mbi_size (void)<br>
=C2=A0{<br>
=C2=A0#ifdef GRUB_MACHINE_EFI<br>
=C2=A0 =C2=A0if (!keep_bs &amp;&amp; !efi_mmap_size)<br>
-=C2=A0 =C2=A0 find_efi_mmap_size ();<br>
+=C2=A0 =C2=A0 efi_mmap_size =3D grub_efi_find_mmap_size ();<br>
=C2=A0#endif<br>
=C2=A0 =C2=A0return 2 * sizeof (grub_uint32_t) + sizeof (struct multiboot_t=
ag)<br>
=C2=A0 =C2=A0 =C2=A0+ sizeof (struct multiboot_tag)<br>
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

--001a114e3d8ac6b2e80555daeafa--

