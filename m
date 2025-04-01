Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9A7E3C36017
	for <grub-devel@archiver.kernel.org>; Tue,  1 Apr 2025 10:36:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tzYzA-0001oS-E6; Tue, 01 Apr 2025 06:36:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1tzYz4-0001nr-8a
 for grub-devel@gnu.org; Tue, 01 Apr 2025 06:36:44 -0400
Received: from mail-lf1-x130.google.com ([2a00:1450:4864:20::130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1tzYz2-0004GO-8s
 for grub-devel@gnu.org; Tue, 01 Apr 2025 06:36:41 -0400
Received: by mail-lf1-x130.google.com with SMTP id
 2adb3069b0e04-549967c72bcso5800301e87.3
 for <grub-devel@gnu.org>; Tue, 01 Apr 2025 03:36:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1743503797; x=1744108597; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=uoeaf4cFCCl9a3ppWy0x23NoS5K2tOqKW/VhYZGWEh8=;
 b=R/RwL9tUHamYt+7jqohjH73pXHK4u5qBbT4QEqRgHkMR0OO7jIRNY6REIRCu7GKFxB
 K5J3D3eWzBskCaWGDIG+oc6S7UddzNbtynz3PF0CEBNC6ZHdezQhQdy9FpMooxBbzq1i
 BdbHavKnGnJ5DFCxw35qaqUSPo/fx7spe2WN2BR0+yrBOedVOhX6oeG1d6L9Cnz6R1Yx
 5lDPF58LRvfhIHKYGoUWk9HBEVK+ivHxCm/zNE7TgFmInJkRB3aQrmkEU8As05G4dy9H
 FId8TdL8nP9KODPdeUNhKAs7VTKgYL838rg3ZTuZ17i/HT5uTSk+v7eAMgBygA3/iGoB
 ekQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1743503797; x=1744108597;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=uoeaf4cFCCl9a3ppWy0x23NoS5K2tOqKW/VhYZGWEh8=;
 b=deh/AXrWzMHePirz+iUhUqzsPvIXC7Hg41zKpwVBqr9ZQpt8D9t68BqY4kNNJQwBR6
 mfCbpOjsa1Fpxu2QDGWWFe8ht+5Bh4UVqjXXVxpzhcwRdHep2gq+GdciHzC61rzTbFaD
 RV6ZVo0NtJIpGtcAhc3R2/N15mxDeZW2gAX7sPgaMMhZ0GtUP1X+aQK1udiDeA68rUE2
 NRGBQt5pU7b3D3EsRw8Fz+EAR48NtaeQHZRrC3POOgG8xaFkGJoJv7VhZkdd6fVgmwnJ
 puUXs6CK8qftxXqSzm9AI/4hhASZKJndIxlQt6F+M/cm5tytvsRwmGj8lgRxLI3DgI/P
 A4lA==
X-Gm-Message-State: AOJu0YwtKccANyvea9+ki/v3mBb9THzLlr0ZWfdr4LEyFB127IPmBUHU
 wZNhqor3YEFBal4W7M8FPJbfF2VY/T+19MtnhDcTNVZTxdZalhLVeXT96aLba7c7/1HQHz3CliA
 BNdnxg29VPJ3bGH0C1r2ab+fXL5m/4dxG
X-Gm-Gg: ASbGncskv8KYjiquh/cC64ip3p9u+XD45WHBqMIO2BEhToOkkFFYAK5T8JyHfqQ4eWY
 tkv2bMwD0cqf4FdZUgrximLDHLNixlmorwjxBHTxKI7LVsO3sUQqFV9i1FQ33AdcAsfuKlrHN5W
 6uJ9gdsQK4yNvj16aSFZPtHpHK
X-Google-Smtp-Source: AGHT+IES7rxfF+Hgjc8QddQ/G2nLHgpNGkMHUywUAmraK2/YQA0iFq/uwCtYqypBfpVBSwULwpcK+epIX26HymvZymg=
X-Received: by 2002:a05:6512:ea1:b0:549:7d70:52a9 with SMTP id
 2adb3069b0e04-54b1113c1bdmr3632952e87.47.1743503797242; Tue, 01 Apr 2025
 03:36:37 -0700 (PDT)
MIME-Version: 1.0
References: <985816b8-35e6-4083-994f-ec9138bd35d2@redhat.com>
In-Reply-To: <985816b8-35e6-4083-994f-ec9138bd35d2@redhat.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 1 Apr 2025 13:36:26 +0300
X-Gm-Features: AQ5f1JoRcEBUZBMcGtyf7FMolsQpQr8I2ycGXWzm6mHytXlRxJIhx7V-SpZxzug
Message-ID: <CAEaD8JP9NUOc5RQdcgWcN7cRxej79E0JNzpFMd-xqqjUhCQCbw@mail.gmail.com>
Subject: Re: [PATCH GRUB] fs/xfs: fix large extent counters incompat feature
 support
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: linux-xfs@vger.kernel.org, Anthony Iliopoulos <ailiop@suse.com>, 
 Marta Lewandowska <mlewando@redhat.com>,
 Andrey Albershteyn <aalbersh@redhat.com>, Jon DeVree <nuxi@vault24.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::130;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x130.google.com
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
Content-Type: multipart/mixed; boundary="===============6184550820016097408=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6184550820016097408==
Content-Type: multipart/alternative; boundary="0000000000007fd5560631b51cf8"

--0000000000007fd5560631b51cf8
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Reviewed-By : Vladimir Serbinenko phcoder@gmail.com

Le mer. 4 d=C3=A9c. 2024, 17:12, Eric Sandeen <sandeen@redhat.com> a =C3=A9=
crit :

> When large extent counter / NREXT64 support was added to grub, it missed
> a couple of direct reads of nextents which need to be changed to the new
> NREXT64-aware helper as well. Without this, we'll have mis-reads of some
> directories with this feature enabled.
>
> (The large extent counter fix likely raced on merge with
> 07318ee7e ("fs/xfs: Fix XFS directory extent parsing") which added the ne=
w
> direct nextents reads just prior, causing this issue.)
>
> Fixes: aa7c1322671e ("fs/xfs: Add large extent counters incompat feature
> support")
> Signed-off-by: Eric Sandeen <sandeen@redhat.com>
> ---
>
> diff --git a/grub-core/fs/xfs.c b/grub-core/fs/xfs.c
> index 8e02ab4a3..92046f9bd 100644
> --- a/grub-core/fs/xfs.c
> +++ b/grub-core/fs/xfs.c
> @@ -926,7 +926,7 @@ grub_xfs_iterate_dir (grub_fshelp_node_t dir,
>              * Leaf and tail information are only in the data block if th=
e
> number
>              * of extents is 1.
>              */
> -           if (dir->inode.nextents =3D=3D grub_cpu_to_be32_compile_time =
(1))
> +           if (grub_xfs_get_inode_nextents(&dir->inode) =3D=3D 1)
>               {
>                 struct grub_xfs_dirblock_tail *tail =3D grub_xfs_dir_tail
> (dir->data, dirblock);
>
> @@ -980,7 +980,7 @@ grub_xfs_iterate_dir (grub_fshelp_node_t dir,
>                  * The expected number of directory entries is only
> tracked for the
>                  * single extent case.
>                  */
> -               if (dir->inode.nextents =3D=3D grub_cpu_to_be32_compile_t=
ime
> (1))
> +               if (grub_xfs_get_inode_nextents(&dir->inode) =3D=3D 1)
>                   {
>                     /* Check if last direntry in this block is reached. *=
/
>                     entries--;
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000007fd5560631b51cf8
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Reviewed-By : Vladimir Serbinenko <a href=3D"mailto:phcod=
er@gmail.com">phcoder@gmail.com</a></div><br><div class=3D"gmail_quote gmai=
l_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">Le mer. 4 d=C3=A9c=
. 2024, 17:12, Eric Sandeen &lt;<a href=3D"mailto:sandeen@redhat.com">sande=
en@redhat.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gma=
il_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-lef=
t:1ex">When large extent counter / NREXT64 support was added to grub, it mi=
ssed<br>
a couple of direct reads of nextents which need to be changed to the new<br=
>
NREXT64-aware helper as well. Without this, we&#39;ll have mis-reads of som=
e<br>
directories with this feature enabled.<br>
<br>
(The large extent counter fix likely raced on merge with<br>
07318ee7e (&quot;fs/xfs: Fix XFS directory extent parsing&quot;) which adde=
d the new<br>
direct nextents reads just prior, causing this issue.)<br>
<br>
Fixes: aa7c1322671e (&quot;fs/xfs: Add large extent counters incompat featu=
re support&quot;)<br>
Signed-off-by: Eric Sandeen &lt;<a href=3D"mailto:sandeen@redhat.com" targe=
t=3D"_blank" rel=3D"noreferrer">sandeen@redhat.com</a>&gt;<br>
---<br>
<br>
diff --git a/grub-core/fs/xfs.c b/grub-core/fs/xfs.c<br>
index 8e02ab4a3..92046f9bd 100644<br>
--- a/grub-core/fs/xfs.c<br>
+++ b/grub-core/fs/xfs.c<br>
@@ -926,7 +926,7 @@ grub_xfs_iterate_dir (grub_fshelp_node_t dir,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* Leaf and tail information=
 are only in the data block if the number<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* of extents is 1.<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*/<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (dir-&gt;inode.nextents =3D=3D=
 grub_cpu_to_be32_compile_time (1))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_xfs_get_inode_nextents(&=
amp;dir-&gt;inode) =3D=3D 1)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 struct grub_xfs_dir=
block_tail *tail =3D grub_xfs_dir_tail (dir-&gt;data, dirblock);<br>
<br>
@@ -980,7 +980,7 @@ grub_xfs_iterate_dir (grub_fshelp_node_t dir,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* The expecte=
d number of directory entries is only tracked for the<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* single exte=
nt case.<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*/<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (dir-&gt;inode.n=
extents =3D=3D grub_cpu_to_be32_compile_time (1))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_xfs_get_in=
ode_nextents(&amp;dir-&gt;inode) =3D=3D 1)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Ch=
eck if last direntry in this block is reached. */<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 entri=
es--;<br>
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

--0000000000007fd5560631b51cf8--


--===============6184550820016097408==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6184550820016097408==--

