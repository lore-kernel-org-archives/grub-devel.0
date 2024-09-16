Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 53B50C3ABB2
	for <grub-devel@archiver.kernel.org>; Mon, 16 Sep 2024 15:47:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sqDwN-0000mA-0a; Mon, 16 Sep 2024 11:47:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sqDwL-0000lk-EI
 for grub-devel@gnu.org; Mon, 16 Sep 2024 11:47:01 -0400
Received: from mail-lj1-x233.google.com ([2a00:1450:4864:20::233])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sqDwJ-0008FR-5s
 for grub-devel@gnu.org; Mon, 16 Sep 2024 11:47:01 -0400
Received: by mail-lj1-x233.google.com with SMTP id
 38308e7fff4ca-2f75c205e4aso49274321fa.0
 for <grub-devel@gnu.org>; Mon, 16 Sep 2024 08:46:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1726501616; x=1727106416; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=QCd3X14hnLAbVNOh9xFsA3Uy+2WvBDVzz5q6VEGZvnQ=;
 b=GnHeg/Zvw6KQAykvMB1km4z1NfIqNEf6TJeMkYuWAcZ7LaO1zIf6li+LYIomU5OcUf
 1sW6FgdvIcHP17JMPWVA4I+MgL8HhjuFZdkFrEEoyUseT3ucjuVQQHVwzsKxldyWuiiE
 WDLxdjEpUnKTm4Aag9sz+MYLcd5D0u2H2S4/JZk8bJTie2OUfPHH6PCKV+CYNdqxuvEu
 br4y2vXO4bxx93qsRPYheBNqZ8IbfO+3E74BotQPLtqVuaI0FkNGaLlRyagU9P3SMmJm
 YmyYb7Dk4Mm7s8W1dvdsdUId+FR3nJwTxEfkzCry0iUgr7qTRxy1sxrpdLRJwCaq5qQO
 Jm5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1726501616; x=1727106416;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=QCd3X14hnLAbVNOh9xFsA3Uy+2WvBDVzz5q6VEGZvnQ=;
 b=N+fVqlNWp6dK67NOleru+usjPETHaoORd4G/iaN8tETFzCTCp1iM81qrvH5oVVEsZb
 iT7CHAUZZklZ6ns1DuKSxMSY9ym6I8uRjFfuZ+V6dZS9mwIEviM8RfPU+3zRFTW2XJJN
 ptSajqCZdI/Ez6orE/TlCPOEWXEUXrPHmwvHnt/qmK/fkgFojHKBzDaVISjp0Vkvg6+c
 dk7Yug2keRer4sAyGLRjzqZ0MC+5Fjb0/2ANpgmy8WXmDdQtQqGcok0ix1Q53kDYmr2J
 tIAZfp9mHjdXCdKAdO2532JRphQ1qich/kyzqk3raNHTHHHDqf3AN/mU21g6GWWYa4Zk
 nIHA==
X-Gm-Message-State: AOJu0YxqOfax5Hq1eRdeu5HxMVJrtkQByEBeZRdU9cOqACAs2FQwfpO4
 6JhhARRop8QwPPTUHM0xL6fFTgAL9F7zN/X29xOnuvVEDA4F7bGHqmqeEyAo15YnsncDIpaeWGc
 DbfgPHXqPxg8echhS9sd2s4u7+uwnDrB7
X-Google-Smtp-Source: AGHT+IGTTu4++IElg4JqEMCOYqXSUaVEMaG/gNTYTxIZrutsGJCbSLj2da+w9bH5VuiDxk2WuqRcht/8L9NaE6Y2EeQ=
X-Received: by 2002:a05:651c:1992:b0:2ef:2df7:3d9a with SMTP id
 38308e7fff4ca-2f787da0c41mr77604841fa.9.1726501615576; Mon, 16 Sep 2024
 08:46:55 -0700 (PDT)
MIME-Version: 1.0
References: <20240829110102.4062070-1-rasmus.villemoes@prevas.dk>
In-Reply-To: <20240829110102.4062070-1-rasmus.villemoes@prevas.dk>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 16 Sep 2024 18:46:44 +0300
Message-ID: <CAEaD8JPg4DK9h=s6O6NTMLQB-zG3Ahu-LMXt340V+n58t84nrA@mail.gmail.com>
Subject: Re: [PATCH] kern/fs: honour file->read_hook in
 grub_fs_blocklist_read()
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Rasmus Villemoes <rasmus.villemoes@prevas.dk>
Received-SPF: pass client-ip=2a00:1450:4864:20::233;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x233.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============6384958291101013507=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6384958291101013507==
Content-Type: multipart/alternative; boundary="00000000000080306906223e7bd8"

--00000000000080306906223e7bd8
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Reviewed-by: phcoder@gmail.com

Le jeu. 29 ao=C3=BBt 2024, 14:07, Rasmus Villemoes via Grub-devel <
grub-devel@gnu.org> a =C3=A9crit :

> Unlike files accessed via a normal file system, the file->read_hook is
> not honoured when using blocklist notation.
>
> This means that when trying to use a dedicated, 1KiB, raw partition
> for the environment block and hence does something like
>
>   save_env --file=3D(hd0,gpt9)0+2 X Y Z
>
> this fails with "sparse file not allowed", which is rather unexpected,
> as I've explicitly said exactly which blocks should be used. Adding a
> little debugging reveals that grub_file_size (file) is 1024 as
> expected, but total_length is 0, simply because the callback was never
> invoked, so blocklists is an empty list.
>
> Fix that by honouring the ->read_hook set by the caller, also when a
> "file" is specified with blocklist notation.
>
> Signed-off-by: Rasmus Villemoes <rasmus.villemoes@prevas.dk>
> ---
> I've tried to keep the patch at a minimum, but since the
> disk->read_hook needs to be cleared on all return paths, it seemed a
> little easier to drop the 'return -1' and instead set ret and break.
>
> For readability, it seemed best to introduce the disk local variable to
> hold file->device->disk, and then there's no point in not also using
> that in the grub_disk_read() call.
>
>  grub-core/kern/fs.c | 11 +++++++++--
>  1 file changed, 9 insertions(+), 2 deletions(-)
>
> diff --git a/grub-core/kern/fs.c b/grub-core/kern/fs.c
> index 7ad0aaf4e..79f1a797c 100644
> --- a/grub-core/kern/fs.c
> +++ b/grub-core/kern/fs.c
> @@ -215,12 +215,15 @@ grub_fs_blocklist_read (grub_file_t file, char *buf=
,
> grub_size_t len)
>    grub_disk_addr_t sector;
>    grub_off_t offset;
>    grub_ssize_t ret =3D 0;
> +  grub_disk_t disk =3D file->device->disk;
>
>    if (len > file->size - file->offset)
>      len =3D file->size - file->offset;
>
>    sector =3D (file->offset >> GRUB_DISK_SECTOR_BITS);
>    offset =3D (file->offset & (GRUB_DISK_SECTOR_SIZE - 1));
> +  disk->read_hook =3D file->read_hook;
> +  disk->read_hook_data =3D file->read_hook_data;
>    for (p =3D file->data; p->length && len > 0; p++)
>      {
>        if (sector < p->length)
> @@ -232,9 +235,12 @@ grub_fs_blocklist_read (grub_file_t file, char *buf,
> grub_size_t len)
>                >> GRUB_DISK_SECTOR_BITS) > p->length - sector)
>             size =3D ((p->length - sector) << GRUB_DISK_SECTOR_BITS) -
> offset;
>
> -         if (grub_disk_read (file->device->disk, p->offset + sector,
> offset,
> +         if (grub_disk_read (disk, p->offset + sector, offset,
>                               size, buf) !=3D GRUB_ERR_NONE)
> -           return -1;
> +           {
> +             ret =3D -1;
> +             break;
> +           }
>
>           ret +=3D size;
>           len -=3D size;
> @@ -244,6 +250,7 @@ grub_fs_blocklist_read (grub_file_t file, char *buf,
> grub_size_t len)
>        else
>         sector -=3D p->length;
>      }
> +  disk->read_hook =3D 0;
>
>    return ret;
>  }
> --
> 2.46.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000080306906223e7bd8
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Reviewed-by: <a href=3D"mailto:phcoder@gmail.com">phcoder=
@gmail.com</a></div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=
=3D"gmail_attr">Le jeu. 29 ao=C3=BBt 2024, 14:07, Rasmus Villemoes via Grub=
-devel &lt;<a href=3D"mailto:grub-devel@gnu.org">grub-devel@gnu.org</a>&gt;=
 a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"ma=
rgin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Unlike files a=
ccessed via a normal file system, the file-&gt;read_hook is<br>
not honoured when using blocklist notation.<br>
<br>
This means that when trying to use a dedicated, 1KiB, raw partition<br>
for the environment block and hence does something like<br>
<br>
=C2=A0 save_env --file=3D(hd0,gpt9)0+2 X Y Z<br>
<br>
this fails with &quot;sparse file not allowed&quot;, which is rather unexpe=
cted,<br>
as I&#39;ve explicitly said exactly which blocks should be used. Adding a<b=
r>
little debugging reveals that grub_file_size (file) is 1024 as<br>
expected, but total_length is 0, simply because the callback was never<br>
invoked, so blocklists is an empty list.<br>
<br>
Fix that by honouring the -&gt;read_hook set by the caller, also when a<br>
&quot;file&quot; is specified with blocklist notation.<br>
<br>
Signed-off-by: Rasmus Villemoes &lt;<a href=3D"mailto:rasmus.villemoes@prev=
as.dk" target=3D"_blank" rel=3D"noreferrer">rasmus.villemoes@prevas.dk</a>&=
gt;<br>
---<br>
I&#39;ve tried to keep the patch at a minimum, but since the<br>
disk-&gt;read_hook needs to be cleared on all return paths, it seemed a<br>
little easier to drop the &#39;return -1&#39; and instead set ret and break=
.<br>
<br>
For readability, it seemed best to introduce the disk local variable to<br>
hold file-&gt;device-&gt;disk, and then there&#39;s no point in not also us=
ing<br>
that in the grub_disk_read() call.<br>
<br>
=C2=A0grub-core/kern/fs.c | 11 +++++++++--<br>
=C2=A01 file changed, 9 insertions(+), 2 deletions(-)<br>
<br>
diff --git a/grub-core/kern/fs.c b/grub-core/kern/fs.c<br>
index 7ad0aaf4e..79f1a797c 100644<br>
--- a/grub-core/kern/fs.c<br>
+++ b/grub-core/kern/fs.c<br>
@@ -215,12 +215,15 @@ grub_fs_blocklist_read (grub_file_t file, char *buf, =
grub_size_t len)<br>
=C2=A0 =C2=A0grub_disk_addr_t sector;<br>
=C2=A0 =C2=A0grub_off_t offset;<br>
=C2=A0 =C2=A0grub_ssize_t ret =3D 0;<br>
+=C2=A0 grub_disk_t disk =3D file-&gt;device-&gt;disk;<br>
<br>
=C2=A0 =C2=A0if (len &gt; file-&gt;size - file-&gt;offset)<br>
=C2=A0 =C2=A0 =C2=A0len =3D file-&gt;size - file-&gt;offset;<br>
<br>
=C2=A0 =C2=A0sector =3D (file-&gt;offset &gt;&gt; GRUB_DISK_SECTOR_BITS);<b=
r>
=C2=A0 =C2=A0offset =3D (file-&gt;offset &amp; (GRUB_DISK_SECTOR_SIZE - 1))=
;<br>
+=C2=A0 disk-&gt;read_hook =3D file-&gt;read_hook;<br>
+=C2=A0 disk-&gt;read_hook_data =3D file-&gt;read_hook_data;<br>
=C2=A0 =C2=A0for (p =3D file-&gt;data; p-&gt;length &amp;&amp; len &gt; 0; =
p++)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (sector &lt; p-&gt;length)<br>
@@ -232,9 +235,12 @@ grub_fs_blocklist_read (grub_file_t file, char *buf, g=
rub_size_t len)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;&gt; GRUB_DISK_S=
ECTOR_BITS) &gt; p-&gt;length - sector)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 size =3D ((p-&gt;length - sector)=
 &lt;&lt; GRUB_DISK_SECTOR_BITS) - offset;<br>
<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_disk_read (file-&gt;device-&gt;=
disk, p-&gt;offset + sector, offset,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_disk_read (disk, p-&gt;offset +=
 sector, offset,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 size, buf) !=3D GRUB_ERR_NONE)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return -1;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D -1;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ret +=3D size;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 len -=3D size;<br>
@@ -244,6 +250,7 @@ grub_fs_blocklist_read (grub_file_t file, char *buf, gr=
ub_size_t len)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0else<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 sector -=3D p-&gt;length;<br>
=C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 disk-&gt;read_hook =3D 0;<br>
<br>
=C2=A0 =C2=A0return ret;<br>
=C2=A0}<br>
-- <br>
2.46.0<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--00000000000080306906223e7bd8--


--===============6384958291101013507==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6384958291101013507==--

