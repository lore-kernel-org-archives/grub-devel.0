Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1d8suM-0005mA-5T
	for mharc-grub-devel@gnu.org; Thu, 11 May 2017 14:33:50 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55998)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1d8suJ-0005m2-Tb
	for grub-devel@gnu.org; Thu, 11 May 2017 14:33:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1d8suI-0006tr-NU
	for grub-devel@gnu.org; Thu, 11 May 2017 14:33:47 -0400
Received: from mail-yw0-x230.google.com ([2607:f8b0:4002:c05::230]:36673)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1d8suI-0006ti-Hi
	for grub-devel@gnu.org; Thu, 11 May 2017 14:33:46 -0400
Received: by mail-yw0-x230.google.com with SMTP id b68so630722ywe.3
	for <grub-devel@gnu.org>; Thu, 11 May 2017 11:33:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=RKSwVRDUDIxBmuimzDB9NMN7iFd2XhUDFTvgwMjVkg0=;
	b=pKYnSYXxYdH3lXZU87usZulU+Zbh6ObeIy50qKTJPGSIj8Vh+J5IPlowAXZWYYjMxr
	ZYE4caeT5l/lQN42V/DUGBfh/m2NzVVwarpzc3D93X/lTni8gTgOSDIDFH/ZrKJXhSkl
	RgUAow9GpQVy0L71xktD5Mqg2wDA+wDLukZTJw09vZAGyISQGe0RJFvmNfZsm5qSBw8M
	9Xe0eyNkIUPt3rofuXwc3d7QFsDkRaE9iYH/7mhkVyV0rHRe2dc2wuHSmcDHhkzyTCSe
	OutlwMh/2yNTCFXQHqa1OTqPu6XPW0ObG89qTBiax5eeohAaEtkBcyKJy+c+ag61MiKz
	Eu3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=RKSwVRDUDIxBmuimzDB9NMN7iFd2XhUDFTvgwMjVkg0=;
	b=MfEL6yvB3hwJiGhthuhv+I3EQVQ6qY4ngfz9Wq/sKGecb8zwnz9P3aZWCxk0zGYuu1
	5dhjZNYoZv1huNRkBrV7GRyH9Cp+5roZj6VhpCjHC9E6u/m4AZE6lbcqMbZg6G3FJgHz
	KH/tcyBej1lLH3S17YxTIGdQFZkKD06ZNS7bLCz86Gb8UEiYMj6ffKYbo71rVHzoLhFT
	PxF2LFd4p6Nqy2fvc8Go89fWOo10y+oQXd0Xu6/B8gkv6Yk3lzU7HS3sjC1pK1KKvtsp
	Feh5tku+K5zgLE6/Nl13Oe1c3R4LBVfcD9Ti27dz5oC2rgtOsSRYas726FHjpPcjIMdQ
	hxQQ==
X-Gm-Message-State: AODbwcCI1pwXiKttpfzbz+cqHixy6T15o8Q0kJ3RszuSkPZwWIrFcibl
	oHoh5bpBU8DrMj7rxYMmnQyE/8d/bZ9b
X-Received: by 10.129.160.207 with SMTP id x198mr160074ywg.253.1494527625065; 
	Thu, 11 May 2017 11:33:45 -0700 (PDT)
MIME-Version: 1.0
References: <CAF7UmSw0GfWDiLEwf2f6JnWrJ-Qpx3Rp1OZJ-DNUJx1VrerX3w@mail.gmail.com>
In-Reply-To: <CAF7UmSw0GfWDiLEwf2f6JnWrJ-Qpx3Rp1OZJ-DNUJx1VrerX3w@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 11 May 2017 18:33:34 +0000
Message-ID: <CAEaD8JNBu87EbiWZYGREkeZYF+6fnOFrkKhxEW5doWfb7zUQhQ@mail.gmail.com>
Subject: Re: "arm_coreboot: Support DMA" breaks arm64
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=94eb2c07f66832fab8054f43d4ce
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c05::230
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
X-List-Received-Date: Thu, 11 May 2017 18:33:49 -0000

--94eb2c07f66832fab8054f43d4ce
Content-Type: text/plain; charset=UTF-8

On Thu, May 11, 2017, 17:35 Leif Lindholm <leif.lindholm@linaro.org> wrote:

> Commit 265292f ("arm_coreboot: Support DMA") breaks arm64 grub-mkimage
> with:
> /work/local/bin/grub-mkimage: error: undefined symbol
> grub_arch_sync_dma_caches.
>
> This appears to be caused purely by the false symbol dependency
> created by the non-x86 version being an EXPORT_FUNC, in order to be
> usable by modules.
>
> A not very pretty but functional workaround is:
>
> diff --git a/include/grub/cache.h b/include/grub/cache.h
> index 1c98ce2..cc4c833 100644
> --- a/include/grub/cache.h
> +++ b/include/grub/cache.h
> @@ -40,7 +40,7 @@ grub_arch_sync_dma_caches (volatile void *address
> __attribute__ ((unused)),
>                            grub_size_t len __attribute__ ((unused)))
>  {
>  }
> -#else
> +#elif !defined (__aarch64__)
>  void EXPORT_FUNC(grub_arch_sync_dma_caches) (volatile void *address,
> grub_size_t len);
>  #endif
>  #endif
>
> Thoughts?
>
I don't think that functions in cache.h are used outside of kernel on arm64
currently. We can just remove cache.h from the list of exported headers

>
> /
>     Leif
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--94eb2c07f66832fab8054f43d4ce
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Thu, May 11, 2017, 1=
7:35 Leif Lindholm &lt;<a href=3D"mailto:leif.lindholm@linaro.org">leif.lin=
dholm@linaro.org</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" =
style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Com=
mit 265292f (&quot;arm_coreboot: Support DMA&quot;) breaks arm64 grub-mkima=
ge with:<br>
/work/local/bin/grub-mkimage: error: undefined symbol grub_arch_sync_dma_ca=
ches.<br>
<br>
This appears to be caused purely by the false symbol dependency<br>
created by the non-x86 version being an EXPORT_FUNC, in order to be<br>
usable by modules.<br>
<br>
A not very pretty but functional workaround is:<br>
<br>
diff --git a/include/grub/cache.h b/include/grub/cache.h<br>
index 1c98ce2..cc4c833 100644<br>
--- a/include/grub/cache.h<br>
+++ b/include/grub/cache.h<br>
@@ -40,7 +40,7 @@ grub_arch_sync_dma_caches (volatile void *address<br>
__attribute__ ((unused)),<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0grub_size_t len __attribute__ ((unused)))<br>
=C2=A0{<br>
=C2=A0}<br>
-#else<br>
+#elif !defined (__aarch64__)<br>
=C2=A0void EXPORT_FUNC(grub_arch_sync_dma_caches) (volatile void *address,<=
br>
grub_size_t len);<br>
=C2=A0#endif<br>
=C2=A0#endif<br>
<br>
Thoughts?<br></blockquote></div><div>I don&#39;t think that functions in ca=
che.h are used outside of kernel on arm64 currently. We can just remove cac=
he.h from the list of exported headers</div><div class=3D"gmail_quote"><blo=
ckquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #c=
cc solid;padding-left:1ex">
<br>
/<br>
=C2=A0 =C2=A0 Leif<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--94eb2c07f66832fab8054f43d4ce--

