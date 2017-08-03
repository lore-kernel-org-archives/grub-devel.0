Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ddI5Q-0004CL-Uy
	for mharc-grub-devel@gnu.org; Thu, 03 Aug 2017 11:30:56 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43982)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ddI5O-0004AV-1N
	for grub-devel@gnu.org; Thu, 03 Aug 2017 11:30:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ddI5M-00086z-Hg
	for grub-devel@gnu.org; Thu, 03 Aug 2017 11:30:54 -0400
Received: from mail-yw0-x242.google.com ([2607:f8b0:4002:c05::242]:33193)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1ddI5M-00086F-2w
	for grub-devel@gnu.org; Thu, 03 Aug 2017 11:30:52 -0400
Received: by mail-yw0-x242.google.com with SMTP id u207so1034996ywc.0
	for <grub-devel@gnu.org>; Thu, 03 Aug 2017 08:30:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=m8JXv9mNXuQDJIPlInQunKccwc0PJVhOpu6Pwam3EBw=;
	b=N4RHFiBWiDT9bZi/MrPf+2GyGR+EBG4sWD9+GoY3OuC6GTwY4pBx/O5ACXpE4JK9Xn
	hn2GtUracE2uYzu/RNrXUAPJr8RHjkJFlJDMA0I7otYZ0J9LaKERlzF6m+5/i2ZdYs4N
	cPdP1ZroFaBsUBru6Hy0/JH1WYc+6OCSCmZ8vrqJJXMqqxd23eIQ5soHQMI5rehXGL5I
	RLuN7OVEX0/2JSUAVCpnUtnONMEZGaEAX84Au5iiEkSDoLOC70GOZfNFjce64QdQz8pP
	KZ0ZUgKT7jCEEY1ko6vMv5xWUhsQsLOJD11AsvInQJAp00c7nQ8Rx5mMB1O5/I7ISYPF
	Ncgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=m8JXv9mNXuQDJIPlInQunKccwc0PJVhOpu6Pwam3EBw=;
	b=SL27paiQlv2gDx4q7kL1fS5rVBZ6Qn97ZYDwo0wwHm4R+oiLOmt7pYBgNdaL73vyg0
	niphoQCeJMxKXyOR7eOMcqfrOpzPnp/eISMHI+LOFK4P89ZVj+IZp9o1j+ccIezk7k8c
	2LxjE9EzzXQY/0J5xqTsd+vXfRYsDmXhcGA0uhMI50q5XPgJI6I6lp7RA8JI5Adm4Ba5
	pIDDHSCIioTLqFLHyZvF9mNqGTbtCRWoCinfApPOBJBVvwtJj6Zj6FRoG4lcM9QNB9+4
	m7W1hprHq6hvup/Ja2CqnxqnNGndFvaqb5hVZt6zwuM5ZhAE0XwjujG7egVfd75+rQEo
	QUNA==
X-Gm-Message-State: AIVw110GaJVbD1qJ/k8YebvndeFMY2v20usDhhnz2K6xGSJYJqzSny+T
	whisMQpA+iIHVHppjEQxP/deLZ601bxF
X-Received: by 10.129.78.137 with SMTP id c131mr1454857ywb.464.1501774251086; 
	Thu, 03 Aug 2017 08:30:51 -0700 (PDT)
MIME-Version: 1.0
References: <20170803100432.29913-1-leif.lindholm@linaro.org>
	<20170803100432.29913-5-leif.lindholm@linaro.org>
In-Reply-To: <20170803100432.29913-5-leif.lindholm@linaro.org>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 03 Aug 2017 15:30:40 +0000
Message-ID: <CAEaD8JOs1EmpYKkiDex+TgX=mxLkeDUpXhNdMhvsuhM48+vfpg@mail.gmail.com>
Subject: Re: [PATCH v2 04/14] efi: add grub_efi_get_ram_base() function for
	arm*
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <dkiper@net-space.pl>
Content-Type: multipart/alternative; boundary="001a114dc0eec4e4fc0555db1004"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c05::242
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
X-List-Received-Date: Thu, 03 Aug 2017 15:30:55 -0000

--001a114dc0eec4e4fc0555db1004
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Any reason to use plain error numbers without grub_error?

Le Thu, Aug 3, 2017 =C3=A0 12:09 PM, Leif Lindholm <leif.lindholm@linaro.or=
g> a
=C3=A9crit :

> Since ARM platforms do not have a common memory map, add a helper
> function that finds the lowest address region with the EFI_MEMORY_WB
> attribute set in the UEFI memory map.
>
> Required for the arm/arm64 linux loader to restrict the initrd
> location to where it will be accessible by the kernel at runtime.
>
> Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
> ---
>  grub-core/kern/efi/mm.c | 36 ++++++++++++++++++++++++++++++++++++
>  include/grub/efi/efi.h  |  3 +++
>  2 files changed, 39 insertions(+)
>
> diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
> index 31ca703ec..8413c19e5 100644
> --- a/grub-core/kern/efi/mm.c
> +++ b/grub-core/kern/efi/mm.c
> @@ -569,3 +569,39 @@ grub_efi_mm_init (void)
>    grub_efi_free_pages ((grub_addr_t) memory_map,
>                        2 * BYTES_TO_PAGES (MEMORY_MAP_SIZE));
>  }
> +
> +#if defined (__aarch64__)
> +grub_err_t
> +grub_efi_get_ram_base(grub_addr_t *base_addr)
> +{
> +  grub_efi_memory_descriptor_t *memory_map;
> +  grub_efi_memory_descriptor_t *desc;
> +  grub_efi_uintn_t mmap_size;
> +  grub_efi_uintn_t desc_size;
> +  int ret;
> +
> +  mmap_size =3D grub_efi_find_mmap_size();
> +
> +  memory_map =3D grub_malloc (mmap_size);
> +  if (! memory_map)
> +    return GRUB_ERR_OUT_OF_MEMORY;
> +  ret =3D grub_efi_get_memory_map (&mmap_size, memory_map, NULL,
> +                                &desc_size, NULL);
> +
> +  if (ret < 1)
> +    return GRUB_ERR_BUG;
> +
> +  for (desc =3D memory_map, *base_addr =3D GRUB_UINT_MAX;
> +       (grub_addr_t) desc < ((grub_addr_t) memory_map + mmap_size);
> +       desc =3D NEXT_MEMORY_DESCRIPTOR (desc, desc_size))
> +    {
> +      if (desc->attribute & GRUB_EFI_MEMORY_WB)
> +       if (desc->physical_start < *base_addr)
> +         *base_addr =3D desc->physical_start;
> +    }
> +
> +  grub_free(memory_map);
> +
> +  return GRUB_ERR_NONE;
> +}
> +#endif
> diff --git a/include/grub/efi/efi.h b/include/grub/efi/efi.h
> index 3984de083..80ab56795 100644
> --- a/include/grub/efi/efi.h
> +++ b/include/grub/efi/efi.h
> @@ -85,6 +85,9 @@ extern void (*EXPORT_VAR(grub_efi_net_config))
> (grub_efi_handle_t hnd,
>  #if defined(__arm__) || defined(__aarch64__)
>  void *EXPORT_FUNC(grub_efi_get_firmware_fdt)(void);
>  #endif
> +#if defined(__aarch64__)
> +grub_err_t EXPORT_FUNC(grub_efi_get_ram_base)(grub_addr_t *);
> +#endif
>
>  grub_addr_t grub_efi_modules_addr (void);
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

--001a114dc0eec4e4fc0555db1004
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Any reason to use plain error numbers without grub_error?<=
/div><br><div class=3D"gmail_quote"><div dir=3D"ltr">Le=C2=A0Thu, Aug 3, 20=
17 =C3=A0=C2=A012:09 PM, Leif Lindholm &lt;<a href=3D"mailto:leif.lindholm@=
linaro.org">leif.lindholm@linaro.org</a>&gt; a =C3=A9crit=C2=A0:<br></div><=
blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px=
 #ccc solid;padding-left:1ex">Since ARM platforms do not have a common memo=
ry map, add a helper<br>
function that finds the lowest address region with the EFI_MEMORY_WB<br>
attribute set in the UEFI memory map.<br>
<br>
Required for the arm/arm64 linux loader to restrict the initrd<br>
location to where it will be accessible by the kernel at runtime.<br>
<br>
Signed-off-by: Leif Lindholm &lt;<a href=3D"mailto:leif.lindholm@linaro.org=
" target=3D"_blank">leif.lindholm@linaro.org</a>&gt;<br>
---<br>
=C2=A0grub-core/kern/efi/mm.c | 36 ++++++++++++++++++++++++++++++++++++<br>
=C2=A0include/grub/efi/efi.h=C2=A0 |=C2=A0 3 +++<br>
=C2=A02 files changed, 39 insertions(+)<br>
<br>
diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c<br>
index 31ca703ec..8413c19e5 100644<br>
--- a/grub-core/kern/efi/mm.c<br>
+++ b/grub-core/kern/efi/mm.c<br>
@@ -569,3 +569,39 @@ grub_efi_mm_init (void)<br>
=C2=A0 =C2=A0grub_efi_free_pages ((grub_addr_t) memory_map,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A02 * BYTES_TO_PAGES (MEMORY_MAP_SIZE));<br>
=C2=A0}<br>
+<br>
+#if defined (__aarch64__)<br>
+grub_err_t<br>
+grub_efi_get_ram_base(grub_addr_t *base_addr)<br>
+{<br>
+=C2=A0 grub_efi_memory_descriptor_t *memory_map;<br>
+=C2=A0 grub_efi_memory_descriptor_t *desc;<br>
+=C2=A0 grub_efi_uintn_t mmap_size;<br>
+=C2=A0 grub_efi_uintn_t desc_size;<br>
+=C2=A0 int ret;<br>
+<br>
+=C2=A0 mmap_size =3D grub_efi_find_mmap_size();<br>
+<br>
+=C2=A0 memory_map =3D grub_malloc (mmap_size);<br>
+=C2=A0 if (! memory_map)<br>
+=C2=A0 =C2=A0 return GRUB_ERR_OUT_OF_MEMORY;<br>
+=C2=A0 ret =3D grub_efi_get_memory_map (&amp;mmap_size, memory_map, NULL,<=
br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &amp;desc_size, NULL);<br>
+<br>
+=C2=A0 if (ret &lt; 1)<br>
+=C2=A0 =C2=A0 return GRUB_ERR_BUG;<br>
+<br>
+=C2=A0 for (desc =3D memory_map, *base_addr =3D GRUB_UINT_MAX;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0(grub_addr_t) desc &lt; ((grub_addr_t) memory_m=
ap + mmap_size);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0desc =3D NEXT_MEMORY_DESCRIPTOR (desc, desc_siz=
e))<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 if (desc-&gt;attribute &amp; GRUB_EFI_MEMORY_WB)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (desc-&gt;physical_start &lt; *base_addr)<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*base_addr =3D desc-&gt;physical_start;<=
br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 grub_free(memory_map);<br>
+<br>
+=C2=A0 return GRUB_ERR_NONE;<br>
+}<br>
+#endif<br>
diff --git a/include/grub/efi/efi.h b/include/grub/efi/efi.h<br>
index 3984de083..80ab56795 100644<br>
--- a/include/grub/efi/efi.h<br>
+++ b/include/grub/efi/efi.h<br>
@@ -85,6 +85,9 @@ extern void (*EXPORT_VAR(grub_efi_net_config)) (grub_efi_=
handle_t hnd,<br>
=C2=A0#if defined(__arm__) || defined(__aarch64__)<br>
=C2=A0void *EXPORT_FUNC(grub_efi_get_firmware_fdt)(void);<br>
=C2=A0#endif<br>
+#if defined(__aarch64__)<br>
+grub_err_t EXPORT_FUNC(grub_efi_get_ram_base)(grub_addr_t *);<br>
+#endif<br>
<br>
=C2=A0grub_addr_t grub_efi_modules_addr (void);<br>
<br>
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

--001a114dc0eec4e4fc0555db1004--

