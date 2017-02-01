Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cZ4CF-0000xJ-2G
	for mharc-grub-devel@gnu.org; Wed, 01 Feb 2017 18:20:15 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39379)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cZ4CA-0000uU-DT
	for grub-devel@gnu.org; Wed, 01 Feb 2017 18:20:11 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cZ4C8-00063H-Td
	for grub-devel@gnu.org; Wed, 01 Feb 2017 18:20:10 -0500
Received: from mail-vk0-x243.google.com ([2607:f8b0:400c:c05::243]:33030)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1cZ4C8-00062k-OL
	for grub-devel@gnu.org; Wed, 01 Feb 2017 18:20:08 -0500
Received: by mail-vk0-x243.google.com with SMTP id t8so32977328vke.0
	for <grub-devel@gnu.org>; Wed, 01 Feb 2017 15:20:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=AAj0hNnB1OTrJQE4ORWw3bvJDaHQgV7zvBzvSBj79H8=;
	b=Vn86PIoM0GPQY3kHWkQhSjqxW1TWpXCtbRyyen4gVxboz3flTKdEZSN3wkTXa4J7GW
	REzQLDvKGG+QRbkG04mPn8AB6CapDTNZbkDSEGsKDI5f2MPO9Kr6Pxl/OhTtrQDGi+pC
	Or46iVkFfCBS+iYZ5OUecoW1Da/heCGTWU/P8Hcgm+CopWDxK+IcT4nR1KZFWZAQlVNN
	277pkASeoZYXZYuzHsDZsVw9dBQqnbbjc+0UO20rVzk3oX87PRlL6CIL2Xy9M6zFrnaK
	s8B8JohtsW9Qu346V5biZTV5aCLDe7WaPdqC29L2nAQsasvIkasrHyx+ZW7HSk6Kzuzx
	bvxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=AAj0hNnB1OTrJQE4ORWw3bvJDaHQgV7zvBzvSBj79H8=;
	b=Tu5/tKdOSob68s6Os2EXrWMrxJ9f1ojUHtDP5b0O1Rl4XB154V28rIBtdebpqZEp+h
	prvZQM0P1o1ERHSAui8Ra4Jh3Ysm8vzXQC19R1ftNsfnJkUMDNyyUfojDbPn3CpdDlif
	OXwhSImNGksyQB26bof+l5Hih7qTL+FCoHVYM14pz9/gMTGsSMHZyebV6B3UU6zGS4zq
	mf9HbjSRV+ksmWBdgw+xdEWsaRg7QoO3805EZcgBxsVTXNTZ6wd1LTftIgtlnppd1yKc
	b9gqvqhES61M0lI1WAODh7fZZnZY50hznuLFUr6ZZ9c6wRshldOQfuddLUJwmYfiREyl
	2Fdg==
X-Gm-Message-State: AIkVDXK/M/fyfw+tLI6zh24+lulA/Jmfim/CDBkpOP8D+bEhcjg72mijoH30DI62wGuQL+yMcKRi8Ugz2cEhXA==
X-Received: by 10.31.83.66 with SMTP id h63mr2632862vkb.72.1485991208044; Wed,
	01 Feb 2017 15:20:08 -0800 (PST)
MIME-Version: 1.0
References: <1485987247-16230-1-git-send-email-agraf@suse.de>
In-Reply-To: <1485987247-16230-1-git-send-email-agraf@suse.de>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 01 Feb 2017 23:19:57 +0000
Message-ID: <CAEaD8JMHqDRPKymgc8N1daPymWM96kqJT0DOdix1kQxAquMAkg@mail.gmail.com>
Subject: Re: [PATCH] grub-core/video/efi_gop.c: Add support for BLT_ONLY
	adapters
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: arvidjaar@gmail.com, dkiper@net-space.pl, leif.lindholm@linaro.org, 
	lersek@redhat.com
Content-Type: multipart/alternative; boundary=001a114e5a54184fc00547804a25
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c05::243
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
X-List-Received-Date: Wed, 01 Feb 2017 23:20:11 -0000

--001a114e5a54184fc00547804a25
Content-Type: text/plain; charset=UTF-8

On Wed, 1 Feb 2017, 23:14 Alexander Graf <agraf@suse.de> wrote:

> EFI GOP has support for multiple different bitness types of frame buffers
> and for a special "BLT only" type which is always defined to be RGBx.
>
> Because grub2 doesn't ever directly access the frame buffer but instead
> only renders graphics via the BLT interface anyway, we can easily support
> these adapters.
>
We do use direct framebuffer.

>
> The reason this has come up now is the emerging support for virtio-gpu
> in OVMF. That adapter does not have the notion of a memory mapped frame
> buffer and thus is BLT only.
>
> Signed-off-by: Alexander Graf <agraf@suse.de>
> ---
>  grub-core/video/efi_gop.c          | 2 ++
>  include/grub/efi/graphics_output.h | 3 ++-
>  2 files changed, 4 insertions(+), 1 deletion(-)
>
> diff --git a/grub-core/video/efi_gop.c b/grub-core/video/efi_gop.c
> index 7f9d1c2..c9e40e8 100644
> --- a/grub-core/video/efi_gop.c
> +++ b/grub-core/video/efi_gop.c
> @@ -121,6 +121,7 @@ grub_video_gop_get_bpp (struct grub_efi_gop_mode_info
> *in)
>      {
>      case GRUB_EFI_GOT_BGRA8:
>      case GRUB_EFI_GOT_RGBA8:
> +    case GRUB_EFI_GOT_BLT_ONLY:
>        return 32;
>
>      case GRUB_EFI_GOT_BITMASK:
> @@ -187,6 +188,7 @@ grub_video_gop_fill_real_mode_info (unsigned mode,
>    switch (in->pixel_format)
>      {
>      case GRUB_EFI_GOT_RGBA8:
> +    case GRUB_EFI_GOT_BLT_ONLY:
>        out->red_mask_size = 8;
>        out->red_field_pos = 0;
>        out->green_mask_size = 8;
> diff --git a/include/grub/efi/graphics_output.h
> b/include/grub/efi/graphics_output.h
> index 1297774..e438812 100644
> --- a/include/grub/efi/graphics_output.h
> +++ b/include/grub/efi/graphics_output.h
> @@ -28,7 +28,8 @@ typedef enum
>    {
>      GRUB_EFI_GOT_RGBA8,
>      GRUB_EFI_GOT_BGRA8,
> -    GRUB_EFI_GOT_BITMASK
> +    GRUB_EFI_GOT_BITMASK,
> +    GRUB_EFI_GOT_BLT_ONLY,
>    }
>    grub_efi_gop_pixel_format_t;
>
> --
> 1.8.5.6
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a114e5a54184fc00547804a25
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Wed, 1 Feb 2017, 23:=
14 Alexander Graf &lt;<a href=3D"mailto:agraf@suse.de">agraf@suse.de</a>&gt=
; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .=
8ex;border-left:1px #ccc solid;padding-left:1ex">EFI GOP has support for mu=
ltiple different bitness types of frame buffers<br class=3D"gmail_msg">
and for a special &quot;BLT only&quot; type which is always defined to be R=
GBx.<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
Because grub2 doesn&#39;t ever directly access the frame buffer but instead=
<br class=3D"gmail_msg">
only renders graphics via the BLT interface anyway, we can easily support<b=
r class=3D"gmail_msg">
these adapters.<br class=3D"gmail_msg"></blockquote></div><div>We do use di=
rect framebuffer.</div><div class=3D"gmail_quote"><blockquote class=3D"gmai=
l_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left=
:1ex">
<br class=3D"gmail_msg">
The reason this has come up now is the emerging support for virtio-gpu<br c=
lass=3D"gmail_msg">
in OVMF. That adapter does not have the notion of a memory mapped frame<br =
class=3D"gmail_msg">
buffer and thus is BLT only.<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
Signed-off-by: Alexander Graf &lt;<a href=3D"mailto:agraf@suse.de" class=3D=
"gmail_msg" target=3D"_blank">agraf@suse.de</a>&gt;<br class=3D"gmail_msg">
---<br class=3D"gmail_msg">
=C2=A0grub-core/video/efi_gop.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | 2 ++<br=
 class=3D"gmail_msg">
=C2=A0include/grub/efi/graphics_output.h | 3 ++-<br class=3D"gmail_msg">
=C2=A02 files changed, 4 insertions(+), 1 deletion(-)<br class=3D"gmail_msg=
">
<br class=3D"gmail_msg">
diff --git a/grub-core/video/efi_gop.c b/grub-core/video/efi_gop.c<br class=
=3D"gmail_msg">
index 7f9d1c2..c9e40e8 100644<br class=3D"gmail_msg">
--- a/grub-core/video/efi_gop.c<br class=3D"gmail_msg">
+++ b/grub-core/video/efi_gop.c<br class=3D"gmail_msg">
@@ -121,6 +121,7 @@ grub_video_gop_get_bpp (struct grub_efi_gop_mode_info *=
in)<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0{<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0case GRUB_EFI_GOT_BGRA8:<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0case GRUB_EFI_GOT_RGBA8:<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 case GRUB_EFI_GOT_BLT_ONLY:<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0return 32;<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0case GRUB_EFI_GOT_BITMASK:<br class=3D"gmail_msg">
@@ -187,6 +188,7 @@ grub_video_gop_fill_real_mode_info (unsigned mode,<br c=
lass=3D"gmail_msg">
=C2=A0 =C2=A0switch (in-&gt;pixel_format)<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0{<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0case GRUB_EFI_GOT_RGBA8:<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 case GRUB_EFI_GOT_BLT_ONLY:<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0out-&gt;red_mask_size =3D 8;<br class=3D"gmail_m=
sg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0out-&gt;red_field_pos =3D 0;<br class=3D"gmail_m=
sg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0out-&gt;green_mask_size =3D 8;<br class=3D"gmail=
_msg">
diff --git a/include/grub/efi/graphics_output.h b/include/grub/efi/graphics=
_output.h<br class=3D"gmail_msg">
index 1297774..e438812 100644<br class=3D"gmail_msg">
--- a/include/grub/efi/graphics_output.h<br class=3D"gmail_msg">
+++ b/include/grub/efi/graphics_output.h<br class=3D"gmail_msg">
@@ -28,7 +28,8 @@ typedef enum<br class=3D"gmail_msg">
=C2=A0 =C2=A0{<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0GRUB_EFI_GOT_RGBA8,<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0GRUB_EFI_GOT_BGRA8,<br class=3D"gmail_msg">
-=C2=A0 =C2=A0 GRUB_EFI_GOT_BITMASK<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 GRUB_EFI_GOT_BITMASK,<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 GRUB_EFI_GOT_BLT_ONLY,<br class=3D"gmail_msg">
=C2=A0 =C2=A0}<br class=3D"gmail_msg">
=C2=A0 =C2=A0grub_efi_gop_pixel_format_t;<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
--<br class=3D"gmail_msg">
1.8.5.6<br class=3D"gmail_msg">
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

--001a114e5a54184fc00547804a25--

