Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1chPBX-0000cE-Qi
	for mharc-grub-devel@gnu.org; Fri, 24 Feb 2017 18:21:59 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34811)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1chPBV-0000TR-S8
	for grub-devel@gnu.org; Fri, 24 Feb 2017 18:21:59 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1chPBU-0007u2-EH
	for grub-devel@gnu.org; Fri, 24 Feb 2017 18:21:57 -0500
Received: from mail-ua0-x22b.google.com ([2607:f8b0:400c:c08::22b]:34049)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1chPBU-0007tP-9C
	for grub-devel@gnu.org; Fri, 24 Feb 2017 18:21:56 -0500
Received: by mail-ua0-x22b.google.com with SMTP id 79so10906419uaq.1
	for <grub-devel@gnu.org>; Fri, 24 Feb 2017 15:21:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=TxXoRS79odjMmytAHOUVFrmKAxWMSMSG3EU6LfF+DCk=;
	b=M0vbRq0kCkGB6VLUZTIX3WWMQ2tr0e6I2q78a+VvlaphiRQDi6S4Rx2Pm4XQT77vq1
	gYlG4K5i2RfLZdxjHRLD6oy21x+kuLpeE49cfDU7LQaNgMgRYhJ3PjI3zrjpPcZwJeOZ
	lpCloknQBxPk6okr/JWBW52LzoZ6U/b5EnCqDaR3p195yt1gJM7WPwgUUn4/eZxqkU0Q
	+VYHBSl2UjoaC/geY8Pa/5qUjKlE7Re7W94oS4eF6yyJ5vDMnH0opsPDhu+SNJsCkaco
	Fn/DSALBy8zpYHPPYug6mgG3/C/QAeZblPn4tNM8NJ9kGZ7Jzy1ad2KkAfCGgLhaZuD2
	UNyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=TxXoRS79odjMmytAHOUVFrmKAxWMSMSG3EU6LfF+DCk=;
	b=qsnN0xI70ycC7X6YU8whhNvOHXL3N3FjVUIFgstqnHHrOsUiTIsZE5vlPSF1HM11X6
	+P07XNRfvkSQzK9j07cflPnQxKCIAUDOA/S9kbAbsnd4Q+KlZsr6z0cPG7LHuK1jpHsg
	Lv6CiXF/DqqLsTyAZ25/1UUHDhUCdZs2eUrfOT6zjAeeL5iOipYT/Lty3a8rJ86O+LOv
	7iDYVcUcaS3oQ0MyHk2S5VOkZOY1yEVeluF7S0OaTCM+TebPLWSaY+fmjVjKPf76J9sP
	UsrfAiimbRbJy7ASMWGwsK5uaeipRLe5m2PLq7WurTMu+g6O+fHB8LvybnNprU30d7FE
	IJ6Q==
X-Gm-Message-State: AMke39nfDvIU2xEbzOu2OcVCpWLHGXoqN7Y11ZewWNHp0DS+Hqj0MMZJq3tTFeAGWyOCQLhcyZuTR6Bj/xSt1g==
X-Received: by 10.159.48.218 with SMTP id k26mr1968918uab.134.1487978514100;
	Fri, 24 Feb 2017 15:21:54 -0800 (PST)
MIME-Version: 1.0
References: <1487919270-26971-1-git-send-email-arvidjaar@gmail.com>
	<1487925820-32432-1-git-send-email-arvidjaar@gmail.com>
In-Reply-To: <1487925820-32432-1-git-send-email-arvidjaar@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 24 Feb 2017 23:21:43 +0000
Message-ID: <CAEaD8JPeXxZ0uSZsuDn2aUzZeVD5mKEX52Y==_=Bes9=7Lds-Q@mail.gmail.com>
Subject: Re: [PATCH] efi: strip off final NULL from File Path in
	grub_efi_get_filename
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: mchang@suse.com
Content-Type: multipart/alternative; boundary=f403045dc5fac434a405494efea3
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c08::22b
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
X-List-Received-Date: Fri, 24 Feb 2017 23:21:59 -0000

--f403045dc5fac434a405494efea3
Content-Type: text/plain; charset=UTF-8

On Fri, Feb 24, 2017, 09:47 Andrei Borzenkov <arvidjaar@gmail.com> wrote:

> UEFI 2.6 9.3.6.4 File Path Media Device Path says that Path Name is
> "A NULL-terminated Path string including directory and file names".
>
> Strip final NULL from Path Name in each File Path node when constructing
> full path. To be on safe side, strip all of them.
>
> Fixes failure chainloading grub from grub, when loaded grub truncates
> image path and does not find its grub.cfg.
>
> https://bugzilla.opensuse.org/show_bug.cgi?id=1026344
>
> This was triggered by commit ce95549cc54b5d6f494608a7c390dba3aab4fba7;
> before it we built Path Name without trailing NULL, and apparently all
> other bootloaders use single File Path node, thus not exposing this bug.
>
> ---
> @Vladimir, @Daniel - this fixes regression in rc1 and is real fix for
> the mentioned problem (previous patch only fixed the case of grub - grub
> chainloading, this patch should properly parse image path also when called
> from other EFI application).
>
I'm OK with this patch. Especially that it's unlikely to break anything. Is
the other patch still needed? If other loaders do it with a single path
element we should probably too, to avoid this kind of bugs. Question is
mostly whether it's rc1 material.

>
>  grub-core/kern/efi/efi.c | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/grub-core/kern/efi/efi.c b/grub-core/kern/efi/efi.c
> index caf9bcc..d467785 100644
> --- a/grub-core/kern/efi/efi.c
> +++ b/grub-core/kern/efi/efi.c
> @@ -366,6 +366,9 @@ grub_efi_get_filename (grub_efi_device_path_t *dp0)
>           len = ((GRUB_EFI_DEVICE_PATH_LENGTH (dp) - 4)
>                  / sizeof (grub_efi_char16_t));
>           fp = (grub_efi_file_path_device_path_t *) dp;
> +         /* According to EFI spec Path Name is NULL terminated */
> +         while (len > 0 && fp->path_name[len - 1] == 0)
> +           len--;
>
>           p = (char *) grub_utf16_to_utf8 ((unsigned char *) p,
> fp->path_name, len);
>         }
> --
> tg: (2fb8cd2..) u/efi-strip-final-NULL-from-file-path (depends on: master)
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--f403045dc5fac434a405494efea3
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Fri, Feb 24, 2017, 0=
9:47 Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@=
gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">UEFI 2.6=
 9.3.6.4 File Path Media Device Path says that Path Name is<br class=3D"gma=
il_msg">
&quot;A NULL-terminated Path string including directory and file names&quot=
;.<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
Strip final NULL from Path Name in each File Path node when constructing<br=
 class=3D"gmail_msg">
full path. To be on safe side, strip all of them.<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
Fixes failure chainloading grub from grub, when loaded grub truncates<br cl=
ass=3D"gmail_msg">
image path and does not find its grub.cfg.<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
<a href=3D"https://bugzilla.opensuse.org/show_bug.cgi?id=3D1026344" rel=3D"=
noreferrer" class=3D"gmail_msg" target=3D"_blank">https://bugzilla.opensuse=
.org/show_bug.cgi?id=3D1026344</a><br class=3D"gmail_msg">
<br class=3D"gmail_msg">
This was triggered by commit ce95549cc54b5d6f494608a7c390dba3aab4fba7;<br c=
lass=3D"gmail_msg">
before it we built Path Name without trailing NULL, and apparently all<br c=
lass=3D"gmail_msg">
other bootloaders use single File Path node, thus not exposing this bug.<br=
 class=3D"gmail_msg">
<br class=3D"gmail_msg">
---<br class=3D"gmail_msg">
@Vladimir, @Daniel - this fixes regression in rc1 and is real fix for<br cl=
ass=3D"gmail_msg">
the mentioned problem (previous patch only fixed the case of grub - grub<br=
 class=3D"gmail_msg">
chainloading, this patch should properly parse image path also when called<=
br class=3D"gmail_msg">
from other EFI application).<br class=3D"gmail_msg"></blockquote></div><div=
>I&#39;m OK with this patch. Especially that it&#39;s unlikely to break any=
thing. Is the other patch still needed? If other loaders do it with a singl=
e path element we should probably too, to avoid this kind of bugs. Question=
 is mostly whether it&#39;s rc1 material.</div><div class=3D"gmail_quote"><=
blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px=
 #ccc solid;padding-left:1ex">
<br class=3D"gmail_msg">
=C2=A0grub-core/kern/efi/efi.c | 3 +++<br class=3D"gmail_msg">
=C2=A01 file changed, 3 insertions(+)<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
diff --git a/grub-core/kern/efi/efi.c b/grub-core/kern/efi/efi.c<br class=
=3D"gmail_msg">
index caf9bcc..d467785 100644<br class=3D"gmail_msg">
--- a/grub-core/kern/efi/efi.c<br class=3D"gmail_msg">
+++ b/grub-core/kern/efi/efi.c<br class=3D"gmail_msg">
@@ -366,6 +366,9 @@ grub_efi_get_filename (grub_efi_device_path_t *dp0)<br =
class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 len =3D ((GRUB_EFI_DEVICE_PATH_LENGTH (d=
p) - 4)<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/ sizeof (gru=
b_efi_char16_t));<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 fp =3D (grub_efi_file_path_device_path_t=
 *) dp;<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* According to EFI spec Path Name is NU=
LL terminated */<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0while (len &gt; 0 &amp;&amp; fp-&gt;path=
_name[len - 1] =3D=3D 0)<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0len--;<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 p =3D (char *) grub_utf16_to_utf8 ((unsi=
gned char *) p, fp-&gt;path_name, len);<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br class=3D"gmail_msg">
--<br class=3D"gmail_msg">
tg: (2fb8cd2..) u/efi-strip-final-NULL-from-file-path (depends on: master)<=
br class=3D"gmail_msg">
<br class=3D"gmail_msg">
_______________________________________________<br class=3D"gmail_msg">
Grub-devel mailing list<br class=3D"gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_blank"=
>Grub-devel@gnu.org</a><br class=3D"gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/l=
istinfo/grub-devel</a><br class=3D"gmail_msg">
</blockquote></div>

--f403045dc5fac434a405494efea3--

