Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bcakF-0005h9-1J
	for mharc-grub-devel@gnu.org; Wed, 24 Aug 2016 12:09:39 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60943)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1bcakC-0005fD-Kl
	for grub-devel@gnu.org; Wed, 24 Aug 2016 12:09:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1bcak9-0000S3-9y
	for grub-devel@gnu.org; Wed, 24 Aug 2016 12:09:36 -0400
Received: from mail-lf0-f67.google.com ([209.85.215.67]:34697)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1bcak8-0000Rz-TY
	for grub-devel@gnu.org; Wed, 24 Aug 2016 12:09:33 -0400
Received: by mail-lf0-f67.google.com with SMTP id k135so1069755lfb.1
	for <grub-devel@gnu.org>; Wed, 24 Aug 2016 09:09:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=BYRXxuTiZyQBgYTfYk0aFI3lOo+4/tadijvMtqqSFhs=;
	b=XjSM52XblL/w0dR8xIfCWrK/BR97PlephpovLD/9h3O/cn73XtT3BQUPejINXcT2Of
	1x81dSTAYq/LlUkueGaAhas7MlQkZrRIUtLd+Wep6gA7pqBKiJJpGorv0G1PinH+KhQa
	Dzw21kk/N8b9GGVm135cDQDsEAPmaSM8E2WzIf67f2KgHaIPmwD7Y4I/D45B9oO+u70h
	iyxAbpTsSyATy920qa6stwerH8K/pU4vF20NlCF/JY9niz9A6UWc4lyejiIVKMw44e7n
	XDF37shxmn8AG7ttF0WDuXcNTIivAShvVDEQeSc5lfzeZI+X+4skA6S0N9eahseWt2oL
	JrTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=BYRXxuTiZyQBgYTfYk0aFI3lOo+4/tadijvMtqqSFhs=;
	b=Hi98knDadGe3twetZF3gPAOtwavuWOti35YNYmBpMyPrXqRxTCX0FhLd+HNb5d5bxL
	cWVv5tr1nE4cTBBY/tdP/WTZy15ab9fEOqN77Dr1NHGRD5WnhkgLmUQDcr3pySsPZ/E0
	hLlBxlrl2+BU0Bi5uf2TZJO6mF8iWFbiSrysZnWvb/dS0NfZfcLAFsc9HIOztY0P8RWG
	E5P2H+xWFVmlAKsGRpso+iwanLatXym6wyvOCuZTkquSm7PooBtCxW3lv8mb9HJs8ovq
	kXMQ7rL9GECHelNd3EOKEL2XrsOCyAlOEfH4FejZvNhqRwp30kllqVRIi7xDLpvzK4VO
	ntnw==
X-Gm-Message-State: AE9vXwPrpt3SxEbGbovtD2rbR1DwDIFXLalo4KEGzg0QObFgYeRKbMDgi0JykcKGQqKeaXoRoAwBj1FlnZAmbg==
X-Received: by 10.25.214.227 with SMTP id p96mr925672lfi.169.1472054911751;
	Wed, 24 Aug 2016 09:08:31 -0700 (PDT)
MIME-Version: 1.0
References: <1472045782-11346-1-git-send-email-carlo@caione.org>
	<1472045782-11346-2-git-send-email-carlo@caione.org>
In-Reply-To: <1472045782-11346-2-git-send-email-carlo@caione.org>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 24 Aug 2016 16:08:20 +0000
Message-ID: <CAEaD8JOOR0_+9o+Euj4yKGHog_O-dcubaGk9Uia58WMCy5AgSA@mail.gmail.com>
Subject: Re: [PATCH] FAT/exFAT: Fix wrong size detection for files > 4GB
To: The development of GNU GRUB <grub-devel@gnu.org>, linux@endlessm.com
Cc: Carlo Caione <carlo@endlessm.com>
Content-Type: multipart/alternative; boundary=001a11412e421adaed053ad37eab
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.215.67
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
X-List-Received-Date: Wed, 24 Aug 2016 16:09:38 -0000

--001a11412e421adaed053ad37eab
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

This makes it unsigned from signed. Did you check that no code relies on
signedness in fat.c?

Le mer. 24 ao=C3=BBt 2016 17:53, Carlo Caione <carlo@caione.org> a =C3=A9cr=
it :

> From: Carlo Caione <carlo@endlessm.com>
>
> For exFAT the file size can be > 4GB. The 'grub_fat_data' is still
> marking the 'file_size' as grub_ssize_t that is always 32bit when
> compiling for i386-pc also when using exFAT.
>
> This is causing a problem when trying to open in loopback a > 4GB file
> from an exFAT partition.
>
> Fix this modifying the size of the 'file_size' according to the
> MODE_EXFAT define.
>
> Signed-off-by: Carlo Caione <carlo@endlessm.com>
> ---
>  grub-core/fs/fat.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/grub-core/fs/fat.c b/grub-core/fs/fat.c
> index 79fe864..d5212c2 100644
> --- a/grub-core/fs/fat.c
> +++ b/grub-core/fs/fat.c
> @@ -183,7 +183,11 @@ struct grub_fat_data
>    grub_uint32_t num_clusters;
>
>    grub_uint8_t attr;
> -  grub_ssize_t file_size;
> +#ifndef MODE_EXFAT
> +  grub_uint32_t file_size;
> +#else
> +  grub_uint64_t file_size;
> +#endif
>    grub_uint32_t file_cluster;
>    grub_uint32_t cur_cluster_num;
>    grub_uint32_t cur_cluster;
> --
> 2.7.4
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a11412e421adaed053ad37eab
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">This makes it unsigned from signed. Did you check that no co=
de relies on signedness in fat.c?</p>
<br><div class=3D"gmail_quote"><div dir=3D"ltr">Le mer. 24 ao=C3=BBt 2016 1=
7:53, Carlo Caione &lt;<a href=3D"mailto:carlo@caione.org">carlo@caione.org=
</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" sty=
le=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">From: =
Carlo Caione &lt;<a href=3D"mailto:carlo@endlessm.com" target=3D"_blank">ca=
rlo@endlessm.com</a>&gt;<br>
<br>
For exFAT the file size can be &gt; 4GB. The &#39;grub_fat_data&#39; is sti=
ll<br>
marking the &#39;file_size&#39; as grub_ssize_t that is always 32bit when<b=
r>
compiling for i386-pc also when using exFAT.<br>
<br>
This is causing a problem when trying to open in loopback a &gt; 4GB file<b=
r>
from an exFAT partition.<br>
<br>
Fix this modifying the size of the &#39;file_size&#39; according to the<br>
MODE_EXFAT define.<br>
<br>
Signed-off-by: Carlo Caione &lt;<a href=3D"mailto:carlo@endlessm.com" targe=
t=3D"_blank">carlo@endlessm.com</a>&gt;<br>
---<br>
=C2=A0grub-core/fs/fat.c | 6 +++++-<br>
=C2=A01 file changed, 5 insertions(+), 1 deletion(-)<br>
<br>
diff --git a/grub-core/fs/fat.c b/grub-core/fs/fat.c<br>
index 79fe864..d5212c2 100644<br>
--- a/grub-core/fs/fat.c<br>
+++ b/grub-core/fs/fat.c<br>
@@ -183,7 +183,11 @@ struct grub_fat_data<br>
=C2=A0 =C2=A0grub_uint32_t num_clusters;<br>
<br>
=C2=A0 =C2=A0grub_uint8_t attr;<br>
-=C2=A0 grub_ssize_t file_size;<br>
+#ifndef MODE_EXFAT<br>
+=C2=A0 grub_uint32_t file_size;<br>
+#else<br>
+=C2=A0 grub_uint64_t file_size;<br>
+#endif<br>
=C2=A0 =C2=A0grub_uint32_t file_cluster;<br>
=C2=A0 =C2=A0grub_uint32_t cur_cluster_num;<br>
=C2=A0 =C2=A0grub_uint32_t cur_cluster;<br>
--<br>
2.7.4<br>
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

--001a11412e421adaed053ad37eab--

