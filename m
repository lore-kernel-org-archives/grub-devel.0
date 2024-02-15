Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8E7BBC48BF0
	for <grub-devel@archiver.kernel.org>; Thu, 15 Feb 2024 17:33:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rafc4-0006XT-TT; Thu, 15 Feb 2024 12:33:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rafc2-0006XB-CD
 for grub-devel@gnu.org; Thu, 15 Feb 2024 12:33:30 -0500
Received: from mail-lj1-x236.google.com ([2a00:1450:4864:20::236])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rafbz-0002sT-NX
 for grub-devel@gnu.org; Thu, 15 Feb 2024 12:33:29 -0500
Received: by mail-lj1-x236.google.com with SMTP id
 38308e7fff4ca-2d0d799b55cso13843161fa.0
 for <grub-devel@gnu.org>; Thu, 15 Feb 2024 09:33:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1708018405; x=1708623205; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=ddVkHQ2YKjhRfNRJ0M0zKIZ9HKW3cmoq7M1gBzSUZ1I=;
 b=J6WJ133vjvLOYp7nREEpAtcSCRZApTp8c1ZhhQuvEjJDP7foFMvt3YhjC7XnveATcK
 Y1I34jq/Uzmxesc4pAOrJWsM0wyI+as8sl9wyf4aQo+SBBXFaBooCVTxVHwnHwvmJWrd
 SBh3v7FBn5K7xAYT/3tk8ZmgEWefcP5jcn05WmE6nk0DZncSwxQ1wV5RZuo1AEidr2/G
 +4LckPgZwNUh1cmcl1+rneOKBISHYlYtSJq5vJ/BFBEr1yvE9yxOpUj4CbREpj9ZD1WC
 dS9+G70Xw0brVnVMavz1VK5HSmiACi1z0hezBbJUgETduOT5nzRiU6EPpIalB9nOon+Z
 I3xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1708018405; x=1708623205;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=ddVkHQ2YKjhRfNRJ0M0zKIZ9HKW3cmoq7M1gBzSUZ1I=;
 b=Pg0vNRe1BQJfhwFIIgvKAv/+mEYIPUSBCGC/kFVrxVIEFrXnu9i2Mem8sNF0vp3BQJ
 itdx1JRQGnVKWOpyDOR4JB5zDnoTtkziTRMNfOXIU/CijIh8ekk/yWwegoRHP2GQ89GE
 zLQl0bDn2tObuzipr+eeBApzydOZ4qYWThbVATKJv+YtV/MFjROIkZGjA/7+MTxYQZ4z
 xt2OdMFORY6UPcYFG4G0H+F0mwhAiVkABTPsZmRm4PEPWthmxXAVMduBS1KKsy+CtZHd
 /4Rjyy0Nx1FFBSNgreQDWk01HKcZYQVU1UQOl1pnaFSKPdu8uB36cPVEXq43T/R2A+N0
 jUfg==
X-Gm-Message-State: AOJu0YzIesB8tXgn6NqblvmOozeQfp14XVt0DrQpOdR4y/ICyuQPQgbh
 xTLC8phtgHhiO/753+DVxOIwMy81ZLAI2zvAHK/6SYqkPs5FE7pYOVaSAGUcAjv82JVAE9V6uy8
 ocV9ocNpWarxxBNRC0QLAqeqgi0ECFYVlQ8DDdQ==
X-Google-Smtp-Source: AGHT+IFlOcQNcvepWcoMum3Vfk+A8zIXv1ReD2Ruyh/6a75yAWFO4TN62WOoFlUPwHP+SSRfCH5ZDLbAf9i6kwuGjJs=
X-Received: by 2002:a2e:a9a0:0:b0:2d0:fe83:bc87 with SMTP id
 x32-20020a2ea9a0000000b002d0fe83bc87mr2570271ljq.10.1708018404758; Thu, 15
 Feb 2024 09:33:24 -0800 (PST)
MIME-Version: 1.0
References: <20240211153457.31786-2-nuxi@vault24.org>
In-Reply-To: <20240211153457.31786-2-nuxi@vault24.org>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 15 Feb 2024 20:33:13 +0300
Message-ID: <CAEaD8JMYiXaPMHvpArVszf8+1=-ckDBQGk2ZqUiKJ+NXsULHyQ@mail.gmail.com>
Subject: Re: [PATCH] fs/xfs: Handle non-continuous data blocks in directory
 extents
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::236;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x236.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============1172959538970660596=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============1172959538970660596==
Content-Type: multipart/alternative; boundary="0000000000004917bd06116f0613"

--0000000000004917bd06116f0613
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Is the pointer guaranteed to be aligned? If not you have to use unaligned
access. Any reason not to check it against correct magic and not just
zero-out?

Le dim. 11 f=C3=A9vr. 2024, 18:36, Jon DeVree <nuxi@vault24.org> a =C3=A9cr=
it :

> The directory extent list does not have to be a continuous list of data
> blocks. When GRUB tries to read a non-existant member of the list,
> grub_xfs_read_file() will return a block of zero'ed memory. Checking for
> a zero'ed magic number is sufficient to skip this non-existant data
> block.
>
> Prior to commit 07318ee7e this was handled as a subtle side effect of
> reading the (non-existant) tail data structure. Since the block was
> zero'ed the computation of the number of directory entries in the block
> would return 0 as well.
>
> Fixes: 07318ee7e (fs/xfs: Fix XFS directory extent parsing)
> Fixes: https://bugzilla.redhat.com/show_bug.cgi?id=3D2254370
> Signed-off-by: Jon DeVree <nuxi@vault24.org>
> ---
>  grub-core/fs/xfs.c | 10 ++++++++++
>  1 file changed, 10 insertions(+)
>
> diff --git a/grub-core/fs/xfs.c b/grub-core/fs/xfs.c
> index bc2224dbb..a6cce9cfe 100644
> --- a/grub-core/fs/xfs.c
> +++ b/grub-core/fs/xfs.c
> @@ -902,6 +902,7 @@ grub_xfs_iterate_dir (grub_fshelp_node_t dir,
>                                         grub_xfs_first_de(dir->data,
> dirblock);
>             int entries =3D -1;
>             char *end =3D dirblock + dirblk_size;
> +           grub_uint32_t magic;
>
>             numread =3D grub_xfs_read_file (dir, 0, 0,
>                                           blk << dirblk_log2,
> @@ -912,6 +913,15 @@ grub_xfs_iterate_dir (grub_fshelp_node_t dir,
>                 return 0;
>               }
>
> +           /*
> +            * If this data block isn't actually part of the extent list
> then
> +            * grub_xfs_read_file() returns a block of zeros. So if the
> magic number
> +            * field is all zeros then this block should be skipped.
> +            */
> +           magic =3D *(grub_uint32_t *)dirblock;
> +           if (!magic)
> +             continue;
> +
>             /*
>              * Leaf and tail information are only in the data block if th=
e
> number
>              * of extents is 1.
> --
> 2.43.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000004917bd06116f0613
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Is the pointer guaranteed to be aligned? If not you have =
to use unaligned access. Any reason not to check it against correct magic a=
nd not just zero-out?</div><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le dim. 11 f=C3=A9vr. 2024, 18:36, Jon DeVree &lt;<a h=
ref=3D"mailto:nuxi@vault24.org">nuxi@vault24.org</a>&gt; a =C3=A9crit=C2=A0=
:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;bor=
der-left:1px #ccc solid;padding-left:1ex">The directory extent list does no=
t have to be a continuous list of data<br>
blocks. When GRUB tries to read a non-existant member of the list,<br>
grub_xfs_read_file() will return a block of zero&#39;ed memory. Checking fo=
r<br>
a zero&#39;ed magic number is sufficient to skip this non-existant data<br>
block.<br>
<br>
Prior to commit 07318ee7e this was handled as a subtle side effect of<br>
reading the (non-existant) tail data structure. Since the block was<br>
zero&#39;ed the computation of the number of directory entries in the block=
<br>
would return 0 as well.<br>
<br>
Fixes: 07318ee7e (fs/xfs: Fix XFS directory extent parsing)<br>
Fixes: <a href=3D"https://bugzilla.redhat.com/show_bug.cgi?id=3D2254370" re=
l=3D"noreferrer noreferrer" target=3D"_blank">https://bugzilla.redhat.com/s=
how_bug.cgi?id=3D2254370</a><br>
Signed-off-by: Jon DeVree &lt;<a href=3D"mailto:nuxi@vault24.org" target=3D=
"_blank" rel=3D"noreferrer">nuxi@vault24.org</a>&gt;<br>
---<br>
=C2=A0grub-core/fs/xfs.c | 10 ++++++++++<br>
=C2=A01 file changed, 10 insertions(+)<br>
<br>
diff --git a/grub-core/fs/xfs.c b/grub-core/fs/xfs.c<br>
index bc2224dbb..a6cce9cfe 100644<br>
--- a/grub-core/fs/xfs.c<br>
+++ b/grub-core/fs/xfs.c<br>
@@ -902,6 +902,7 @@ grub_xfs_iterate_dir (grub_fshelp_node_t dir,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_xfs=
_first_de(dir-&gt;data, dirblock);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 int entries =3D -1;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 char *end =3D dirblock + dirblk_s=
ize;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint32_t magic;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 numread =3D grub_xfs_read_file (d=
ir, 0, 0,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 b=
lk &lt;&lt; dirblk_log2,<br>
@@ -912,6 +913,15 @@ grub_xfs_iterate_dir (grub_fshelp_node_t dir,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return 0;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/*<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * If this data block isn&#39;t a=
ctually part of the extent list then<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * grub_xfs_read_file() returns a=
 block of zeros. So if the magic number<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * field is all zeros then this b=
lock should be skipped.<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0magic =3D *(grub_uint32_t *)dirbl=
ock;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (!magic)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0continue;<br>
+<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /*<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* Leaf and tail information=
 are only in the data block if the number<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* of extents is 1.<br>
-- <br>
2.43.0<br>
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

--0000000000004917bd06116f0613--


--===============1172959538970660596==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============1172959538970660596==--

