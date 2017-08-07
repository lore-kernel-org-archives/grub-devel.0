Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1deikm-0008FM-TD
	for mharc-grub-devel@gnu.org; Mon, 07 Aug 2017 10:11:32 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60946)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1deikj-0008Ej-NJ
	for grub-devel@gnu.org; Mon, 07 Aug 2017 10:11:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1deiki-0000UA-CU
	for grub-devel@gnu.org; Mon, 07 Aug 2017 10:11:29 -0400
Received: from mail-yw0-x22e.google.com ([2607:f8b0:4002:c05::22e]:36429)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1deiki-0000TY-88
	for grub-devel@gnu.org; Mon, 07 Aug 2017 10:11:28 -0400
Received: by mail-yw0-x22e.google.com with SMTP id u207so3353785ywc.3
	for <grub-devel@gnu.org>; Mon, 07 Aug 2017 07:11:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=qDleiokuBsuzsbk1opkfUw2ydKLkKCC+UJfrurk0hjQ=;
	b=FakS3bD06LHvjtYOAEfobQkcuOc5klvlJVOlne7FPNZYUl88ZNJV6ClEddPmdKIB5O
	XuCXTK7JWY1sdr18w9X3JpMgNgD1jwyA09q340qjaU6fJXzlaNK4i4onW9ZhE8DXCZHB
	+SwZZgA1QoYqk7ZT8ZyiMDtiXdfG30O22Q93w7I3DMGEdTo6slcRe7HJvSPV6D2/d8j9
	g6+pSIA+j5fF68bJt/cg68QcVBcxomvHecWjaQF9lE0mGLgjCsN1gtD9MiyS8XZLhjOk
	NTuTb9gKqx/GEXg3Y0FLwhkVSxv8WX+gi+F5B2QN0tsc+jU0zCQBD6mC/DDDFKjtVHXE
	50UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=qDleiokuBsuzsbk1opkfUw2ydKLkKCC+UJfrurk0hjQ=;
	b=hFd42kBkhMzjdGgYUW0ToefEY8Cv5dDeRtn55U5E9ab+UlszIV9F6dzRrOeWXZcIe8
	PunrZf4JS21OoyfeqGWrz7nPyl7YOXgIBYnsVidzX91iFMqyPMRjqAuAzFRug+Rq40YO
	ifr8N0iAxh4NBGnY8Fui5ZRbAFRs5KAibu4I0CJVRd+MYuaAH+QHE+KE3P43Yyjzfd45
	XDGTKGruSW79o5szRcMzuTFQOnezD7xsvXk0GNAu9fb7VP+vtMJTtpI2N26aZ2xJgxv+
	1SBH/M92kiBdpm/RGJ/DHOu9umudtky49bbhkRCkrexnJgJ7xNrx4VSZ2F4C8yR2/YOi
	LKIw==
X-Gm-Message-State: AHYfb5jCHtvyXOAp8vDSwbIo3a2QS/vmsbVujgW3L5LrV7QabV+nJ2Xm
	2LtdeLIlcRYZzbYEhIefG98wd5IfstXS
X-Received: by 10.37.196.130 with SMTP id u124mr538449ybf.135.1502115087233;
	Mon, 07 Aug 2017 07:11:27 -0700 (PDT)
MIME-Version: 1.0
References: <20170803100432.29913-1-leif.lindholm@linaro.org>
	<20170803100432.29913-15-leif.lindholm@linaro.org>
In-Reply-To: <20170803100432.29913-15-leif.lindholm@linaro.org>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 07 Aug 2017 14:11:16 +0000
Message-ID: <CAEaD8JMV8fcDy=RdAJ-R-zMW6=n2O2Hw+frPa-na8HRwkc4kMQ@mail.gmail.com>
Subject: Re: [PATCH v2 14/14] efi: change heap allocation type to
	GRUB_EFI_LOADER_CODE
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <dkiper@net-space.pl>
Content-Type: multipart/alternative; boundary="94eb2c0541f02fc68305562a6c98"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c05::22e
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
X-List-Received-Date: Mon, 07 Aug 2017 14:11:31 -0000

--94eb2c0541f02fc68305562a6c98
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

LGTM

Le Thu, Aug 3, 2017 =C3=A0 12:09 PM, Leif Lindholm <leif.lindholm@linaro.or=
g> a
=C3=A9crit :

> With upcoming changes to EDK2, allocations of type EFI_LOADER_DATA may
> not return regions with execute ability. Since modules are loaded onto
> the heap, change the heap allocation type to GRUB_EFI_LOADER_CODE in
> order to permit execution on systems with this feature enabled.
>
> Closes: 50420
>
> Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
> ---
>  grub-core/kern/efi/mm.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
> index c8fffe902..f1424f2e4 100644
> --- a/grub-core/kern/efi/mm.c
> +++ b/grub-core/kern/efi/mm.c
> @@ -448,7 +448,9 @@ add_memory_regions (grub_efi_memory_descriptor_t
> *memory_map,
>           pages =3D required_pages;
>         }
>
> -      addr =3D grub_efi_allocate_pages (start, pages);
> +      addr =3D grub_efi_allocate_pages_real (start, pages,
> +                                          GRUB_EFI_ALLOCATE_ADDRESS,
> +                                          GRUB_EFI_LOADER_CODE);
>        if (! addr)
>         grub_fatal ("cannot allocate conventional memory %p with %u pages=
",
>                     (void *) ((grub_addr_t) start),
> --
> 2.11.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--94eb2c0541f02fc68305562a6c98
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">LGTM</div><br><div class=3D"gmail_quote"><div dir=3D"ltr">=
Le=C2=A0Thu, Aug 3, 2017 =C3=A0=C2=A012:09 PM, Leif Lindholm &lt;<a href=3D=
"mailto:leif.lindholm@linaro.org">leif.lindholm@linaro.org</a>&gt; a =C3=A9=
crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 =
0 .8ex;border-left:1px #ccc solid;padding-left:1ex">With upcoming changes t=
o EDK2, allocations of type EFI_LOADER_DATA may<br>
not return regions with execute ability. Since modules are loaded onto<br>
the heap, change the heap allocation type to GRUB_EFI_LOADER_CODE in<br>
order to permit execution on systems with this feature enabled.<br>
<br>
Closes: 50420<br>
<br>
Signed-off-by: Leif Lindholm &lt;<a href=3D"mailto:leif.lindholm@linaro.org=
" target=3D"_blank">leif.lindholm@linaro.org</a>&gt;<br>
---<br>
=C2=A0grub-core/kern/efi/mm.c | 4 +++-<br>
=C2=A01 file changed, 3 insertions(+), 1 deletion(-)<br>
<br>
diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c<br>
index c8fffe902..f1424f2e4 100644<br>
--- a/grub-core/kern/efi/mm.c<br>
+++ b/grub-core/kern/efi/mm.c<br>
@@ -448,7 +448,9 @@ add_memory_regions (grub_efi_memory_descriptor_t *memor=
y_map,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 pages =3D required_pages;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
<br>
-=C2=A0 =C2=A0 =C2=A0 addr =3D grub_efi_allocate_pages (start, pages);<br>
+=C2=A0 =C2=A0 =C2=A0 addr =3D grub_efi_allocate_pages_real (start, pages,<=
br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 G=
RUB_EFI_ALLOCATE_ADDRESS,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 G=
RUB_EFI_LOADER_CODE);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (! addr)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_fatal (&quot;cannot allocate conventional =
memory %p with %u pages&quot;,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (void=
 *) ((grub_addr_t) start),<br>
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

--94eb2c0541f02fc68305562a6c98--

