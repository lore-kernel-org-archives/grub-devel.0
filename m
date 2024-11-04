Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5F56DD1BDC5
	for <grub-devel@archiver.kernel.org>; Mon,  4 Nov 2024 16:43:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t80AD-00022e-Nz; Mon, 04 Nov 2024 11:42:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1t80AC-00022H-0m
 for grub-devel@gnu.org; Mon, 04 Nov 2024 11:42:48 -0500
Received: from mail-lj1-x235.google.com ([2a00:1450:4864:20::235])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1t80AA-0003iC-6r
 for grub-devel@gnu.org; Mon, 04 Nov 2024 11:42:47 -0500
Received: by mail-lj1-x235.google.com with SMTP id
 38308e7fff4ca-2fb5be4381dso40264121fa.2
 for <grub-devel@gnu.org>; Mon, 04 Nov 2024 08:42:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1730738563; x=1731343363; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=aj38uQpB0ds4Wv+cOBoxmkllOn7bsdImqmz+x1Y4pZA=;
 b=InVhuJ48xnJaFd4TxYaoHqFFbinYZ42ZusdczUFmucMqA8Yqg/kl9mgpaWeSVgsxiS
 tY0483BH6Fy/V3cgF6xbxAo9WaqC2TN/+qiJESoKwEQLs4RRrUeZFZlSwMkArtstX6Rb
 KvJSysI0Z75Nr+hSYuNERt9EVStsrkc/hb9T1qFKedJaJoQjKqFdAFPZzcV/6BECdnbf
 gldiiJucM83NFde2osxq+IU8HTDqcuyEeU3LTq6W0+jMPKfGOTuZZTlc0kPj5jN0VPJ+
 gFm4fWf8Sj+2PqH31H9z/M8OTvZa1fRHoaiooGuZZxK/K1xC6MjGQ+qLsemtysYWKWIZ
 AYug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1730738563; x=1731343363;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=aj38uQpB0ds4Wv+cOBoxmkllOn7bsdImqmz+x1Y4pZA=;
 b=C8sYiCF7iVd48Ua/dp1cGibb7yX0vrJZqZDXJi2mGqR9CgtBocoU0Sf8Pn9zGtTfWo
 r5nrh0JC6iFp8lVCcaMemFckFvfxbunYr9mLppICKTE7K0KpNJOYrI7cX5lg7v+L5SHX
 AueRdZ9u18m9Jw4YCNc35ERUFFX6Lp5O7p0TidLua3R7x0aRXf8C97iXsV4FnkObPUBO
 hcdUQk0+3Ty6qCrIq6GjCr4Luxn1OjNz6OM3Lp76EwFBHBmiRyJKLRruuFqfvRj410MQ
 T9gLI85b5q2RMHsEsAICI4FjV3TDBAduK6PSyv9IYKW2iSwrqZLgG2mdaFfQUTuCIF/M
 66gw==
X-Gm-Message-State: AOJu0Yz/+X3btwcMHTsEh3wahly8vlUAvs+oSVscjLB0XtkLcTjrmXjX
 nqIRRjXMh04SrLzCqBG9JHH79NUYUpseU1tEuBHslAe+TY+uypBz1tibR4zYQ/h4LYXwfFKxWCh
 FmmjAwt0rB1Q1F6vTLpEdn9JRn/tocAQy
X-Google-Smtp-Source: AGHT+IEkOtcBpMwVHS9WWxlawUkI+frSci/1Sdut9vbZfHpeBWbBZ904LSHHEIrUMobbXKvxbB3BdCIF8rDSj0TXDtY=
X-Received: by 2002:a2e:a543:0:b0:2fa:cc50:41b with SMTP id
 38308e7fff4ca-2fcbdf5fa9amr163881811fa.5.1730738563124; Mon, 04 Nov 2024
 08:42:43 -0800 (PST)
MIME-Version: 1.0
References: <20241031194219.246397-1-lsandova@redhat.com>
In-Reply-To: <20241031194219.246397-1-lsandova@redhat.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 4 Nov 2024 19:42:30 +0300
Message-ID: <CAEaD8JO+LADoQ7Wb1EN4sQuMtSUBD1OPCM3VVgw6t9xuCcr=JQ@mail.gmail.com>
Subject: Re: [PATCH v1 0/5] Fedora Rawhide BTRFS patches
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::235;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x235.google.com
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
Content-Type: multipart/mixed; boundary="===============6591428507371897610=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6591428507371897610==
Content-Type: multipart/alternative; boundary="0000000000004117ac062618f9e2"

--0000000000004117ac062618f9e2
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I think the entire series is bad if I understand it correctly. I ask the
same question again: are some files inaccessible with current code but
become accessible with these patches? Aka can I create a file that I can't
read with grub-fstest in the current code?
 GRUB2 follows strict design that same full file name refers to the same
file and doesn't have some hidden state. It's possible to add some state
outside of disk drivers like having an analog of relative paths or handling
it on script level but the fs drivers are definitely not the right place to
patch up the difference between mount-based unix model and full path model
used in GRUB.

Le jeu. 31 oct. 2024, 22:43, Leo Sandoval <lsandova@redhat.com> a =C3=A9cri=
t :

> This series contains BTRFS patches taken from Fedora Rawhide [1]. Some of
> these patches have already being sent [2][3] however, as suggested
> by Daniel Kiper, to make the review easier, I took only BTRFS related
> patches
> from [1][2][3] and create the series.
>
> [1] https://src.fedoraproject.org/rpms/grub2
> [2] https://lists.gnu.org/archive/html/grub-devel/2024-10/msg00145.html
> [3] https://lists.gnu.org/archive/html/grub-devel/2024-10/msg00192.html
>
> Jeff Mahoney (1):
>   btrfs: Add ability to boot from subvolumes
>
> Michael Chang (2):
>   btrfs: export btrfs_subvol and btrfs_subvolid
>   btrfs: Allow specifying btrfs_relative_path to follow the default
>     subvolume
>
> Peter Jones (2):
>   btrfs: fix a bad null check
>   btrfs: Fixup for newer compiler
>
>  grub-core/fs/btrfs.c | 629 ++++++++++++++++++++++++++++++++++++++++---
>  include/grub/btrfs.h |   1 +
>  2 files changed, 595 insertions(+), 35 deletions(-)
>
> --
> 2.46.2
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000004117ac062618f9e2
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">I think the entire series is bad if I understand it corre=
ctly. I ask the same question again: are some files inaccessible with curre=
nt code but become accessible with these patches? Aka can I create a file t=
hat I can&#39;t read with grub-fstest in the current code?<div dir=3D"auto"=
>=C2=A0GRUB2 follows strict design that same full file name refers to the s=
ame file and doesn&#39;t have some hidden state. It&#39;s possible to add s=
ome state outside of disk drivers like having an analog of relative paths o=
r handling it on script level but the fs drivers are definitely not the rig=
ht place to patch up the difference between mount-based unix model and full=
 path model used in GRUB.</div></div><br><div class=3D"gmail_quote"><div di=
r=3D"ltr" class=3D"gmail_attr">Le jeu. 31 oct. 2024, 22:43, Leo Sandoval &l=
t;<a href=3D"mailto:lsandova@redhat.com">lsandova@redhat.com</a>&gt; a =C3=
=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0=
 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">This series contains=
 BTRFS patches taken from Fedora Rawhide [1]. Some of<br>
these patches have already being sent [2][3] however, as suggested<br>
by Daniel Kiper, to make the review easier, I took only BTRFS related patch=
es<br>
from [1][2][3] and create the series.<br>
<br>
[1] <a href=3D"https://src.fedoraproject.org/rpms/grub2" rel=3D"noreferrer =
noreferrer" target=3D"_blank">https://src.fedoraproject.org/rpms/grub2</a><=
br>
[2] <a href=3D"https://lists.gnu.org/archive/html/grub-devel/2024-10/msg001=
45.html" rel=3D"noreferrer noreferrer" target=3D"_blank">https://lists.gnu.=
org/archive/html/grub-devel/2024-10/msg00145.html</a><br>
[3] <a href=3D"https://lists.gnu.org/archive/html/grub-devel/2024-10/msg001=
92.html" rel=3D"noreferrer noreferrer" target=3D"_blank">https://lists.gnu.=
org/archive/html/grub-devel/2024-10/msg00192.html</a><br>
<br>
Jeff Mahoney (1):<br>
=C2=A0 btrfs: Add ability to boot from subvolumes<br>
<br>
Michael Chang (2):<br>
=C2=A0 btrfs: export btrfs_subvol and btrfs_subvolid<br>
=C2=A0 btrfs: Allow specifying btrfs_relative_path to follow the default<br=
>
=C2=A0 =C2=A0 subvolume<br>
<br>
Peter Jones (2):<br>
=C2=A0 btrfs: fix a bad null check<br>
=C2=A0 btrfs: Fixup for newer compiler<br>
<br>
=C2=A0grub-core/fs/btrfs.c | 629 ++++++++++++++++++++++++++++++++++++++++--=
-<br>
=C2=A0include/grub/btrfs.h |=C2=A0 =C2=A01 +<br>
=C2=A02 files changed, 595 insertions(+), 35 deletions(-)<br>
<br>
-- <br>
2.46.2<br>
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

--0000000000004117ac062618f9e2--


--===============6591428507371897610==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6591428507371897610==--

