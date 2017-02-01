Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cZ4G3-0003nC-8I
	for mharc-grub-devel@gnu.org; Wed, 01 Feb 2017 18:24:11 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41296)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cZ4G0-0003kj-7I
	for grub-devel@gnu.org; Wed, 01 Feb 2017 18:24:09 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cZ4Fy-0007se-Ts
	for grub-devel@gnu.org; Wed, 01 Feb 2017 18:24:08 -0500
Received: from mail-ua0-x244.google.com ([2607:f8b0:400c:c08::244]:34983)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1cZ4Fy-0007sM-OY
	for grub-devel@gnu.org; Wed, 01 Feb 2017 18:24:06 -0500
Received: by mail-ua0-x244.google.com with SMTP id 96so37154349uaq.2
	for <grub-devel@gnu.org>; Wed, 01 Feb 2017 15:24:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=mQqVAI6MiKzcPWaATXbuQq8vRe51c42Y+BXa3i9LR+U=;
	b=tamJqFx8MkafNqV5k9RxQ8n+1PoOcDpZ/fn6fyIeOvwSVEVTqlrBZljVRtmRWYDEqX
	E5XrR46fZFTtZlRe4H8r6tYnttl7+EJlUrX6oOL0EV27+RCY2ra0mN3ry0j7ZmkpNVu4
	jl8HAwCMFJoeOOb64U6Oa+KuATNqiUtaYH3IEC3EJXpmasNiOupWL9uc2QSxOooT93xB
	bAwomyyGsomtrrukCkQFiY1RRpX6JvRb36CdK7RjUL3qMxs1WNuLhP1fVbun7zkVNtG1
	BodejqeUM4L9Qtpob+p2wNUtYvrgYhhTP+w4mN3ldZLdp69Xp/bSz3t+7IDneaBIOGGW
	Es0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=mQqVAI6MiKzcPWaATXbuQq8vRe51c42Y+BXa3i9LR+U=;
	b=FCXLvJvLhKM/GZ+LEimoTcmmD46hM6Vm7L3+aoyHobwKxYIGGKBpyZjHh/DF9dpT0w
	r/K0FAR74D5bKEH0v2LdneMJOxCb36XhTXu521AMlnVlnutICf9AWQCiIM4heFa4dVM0
	k4YjKgIJ2vySlham+j1qJynqB7wwKfoC3cJ+D1rmSywb1mKvt7v1RfXVTOB0xQp8CxTv
	9rW/t0X6N90c0GuWtWoMMcmUy1kGu2lnhp59nLdut91/FC59Z/2gb85oaDJ768G58HjG
	y6wam0vbWK8nrc8A6m7xZ82wCFyePjJA/g8+i4wCw2Jh5jhs+RWNr8z0ef9TGwt6WsLi
	XrxQ==
X-Gm-Message-State: AIkVDXLZ6cylAFLq24FnQSLpggs5cI2tL+7Ye/EOa+rySRjqrOTS/qG5SaUr4IkHGWwAt/EldAbDvtVs2AfLZQ==
X-Received: by 10.176.81.234 with SMTP id h39mr2758726uaa.83.1485991446176;
	Wed, 01 Feb 2017 15:24:06 -0800 (PST)
MIME-Version: 1.0
References: <1485987247-16230-1-git-send-email-agraf@suse.de>
	<CAEaD8JMHqDRPKymgc8N1daPymWM96kqJT0DOdix1kQxAquMAkg@mail.gmail.com>
In-Reply-To: <CAEaD8JMHqDRPKymgc8N1daPymWM96kqJT0DOdix1kQxAquMAkg@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 01 Feb 2017 23:23:52 +0000
Message-ID: <CAEaD8JMP+U0mDkk0VenJprGuVkta3=oy1fAh3F0=CctNvpioGw@mail.gmail.com>
Subject: Re: [PATCH] grub-core/video/efi_gop.c: Add support for BLT_ONLY
	adapters
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: arvidjaar@gmail.com, dkiper@net-space.pl, leif.lindholm@linaro.org, 
	lersek@redhat.com
Content-Type: multipart/alternative; boundary=94eb2c19204c49eab1054780586a
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c08::244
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
X-List-Received-Date: Wed, 01 Feb 2017 23:24:09 -0000

--94eb2c19204c49eab1054780586a
Content-Type: text/plain; charset=UTF-8

On Thu, 2 Feb 2017, 00:19 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
wrote:

>
>
> On Wed, 1 Feb 2017, 23:14 Alexander Graf <agraf@suse.de> wrote:
>
> EFI GOP has support for multiple different bitness types of frame buffers
> and for a special "BLT only" type which is always defined to be RGBx.
>
> Because grub2 doesn't ever directly access the frame buffer but instead
> only renders graphics via the BLT interface anyway, we can easily support
> these adapters.
>
> We do use direct framebuffer.
>
I take that back. Let's discuss the patch after release.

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
>

--94eb2c19204c49eab1054780586a
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Thu, 2 Feb 2017, 00:=
19 Vladimir &#39;phcoder&#39; Serbinenko &lt;<a href=3D"mailto:phcoder@gmai=
l.com">phcoder@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail=
_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:=
1ex"><br class=3D"gmail_msg"><br class=3D"gmail_msg"><div class=3D"gmail_qu=
ote gmail_msg"><div dir=3D"ltr" class=3D"gmail_msg">On Wed, 1 Feb 2017, 23:=
14 Alexander Graf &lt;<a href=3D"mailto:agraf@suse.de" class=3D"gmail_msg" =
target=3D"_blank">agraf@suse.de</a>&gt; wrote:<br class=3D"gmail_msg"></div=
><blockquote class=3D"gmail_quote gmail_msg" style=3D"margin:0 0 0 .8ex;bor=
der-left:1px #ccc solid;padding-left:1ex">EFI GOP has support for multiple =
different bitness types of frame buffers<br class=3D"gmail_msg">
and for a special &quot;BLT only&quot; type which is always defined to be R=
GBx.<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
Because grub2 doesn&#39;t ever directly access the frame buffer but instead=
<br class=3D"gmail_msg">
only renders graphics via the BLT interface anyway, we can easily support<b=
r class=3D"gmail_msg">
these adapters.<br class=3D"gmail_msg"></blockquote></div><div class=3D"gma=
il_msg">We do use direct framebuffer.</div></blockquote></div><div>I take t=
hat back. Let&#39;s discuss the patch after release.</div><div class=3D"gma=
il_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;bord=
er-left:1px #ccc solid;padding-left:1ex"><div class=3D"gmail_quote gmail_ms=
g"><blockquote class=3D"gmail_quote gmail_msg" style=3D"margin:0 0 0 .8ex;b=
order-left:1px #ccc solid;padding-left:1ex">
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
</blockquote></div></blockquote></div>

--94eb2c19204c49eab1054780586a--

