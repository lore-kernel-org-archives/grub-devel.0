Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A9A1AC369DC
	for <grub-devel@archiver.kernel.org>; Fri,  2 May 2025 00:25:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uAeD8-0000Xq-Sn; Thu, 01 May 2025 20:25:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uAeD3-0000X7-OP
 for grub-devel@gnu.org; Thu, 01 May 2025 20:25:00 -0400
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uAeCy-0002Ml-Mo
 for grub-devel@gnu.org; Thu, 01 May 2025 20:24:57 -0400
Received: by mail-ej1-x62e.google.com with SMTP id
 a640c23a62f3a-ac2aeada833so287863266b.0
 for <grub-devel@gnu.org>; Thu, 01 May 2025 17:24:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1746145487; x=1746750287; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=Obh1pTk0bAHrY18dwXaDS3cagPkrZykft1B1jZUCXWg=;
 b=SJmCTENXDFXmyP1uLatTiR3wgzHOMf+g0jDpCPKhcXmr5hkU2/KVaQVAup0D5a+SjY
 d9ApI7hZqwZ5h0Yx4GaSxuYcLyvSg/1yWQwJ1c3oRiYNHVl7RsUMXx4x76E6ro0TgJdr
 vHx6YjA1pD3Imb3SIIfKu5qUDW2xxuAMm4RBnxj9AOpaW2tc16eKOq16iVj0KhrVJDpM
 OwvjXEOgOoRLY7tTXUX7DrvU6xtgt2TllzuwcnqDmW/M2EOGCn8PP6SqeoE8JOE/QoE2
 dIGkwQtYpZDwccnSg4bFhAEpQxvIcJJbUJAilDtjJlPsGd9yipV8zCEHIJc1zlAXOpmU
 InMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1746145487; x=1746750287;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=Obh1pTk0bAHrY18dwXaDS3cagPkrZykft1B1jZUCXWg=;
 b=MxQGfZZPjSq/TorS5W5a/qXI9Cv5TbOCskMq8xM5Utzgy99aZsLBQH7MpeLi9dRsXJ
 ImgLaVrqwQCFF7hDTrXX1nJon3SbUwIbIvHSFkLb7ukAvq1aSEcixn34x6GT0kaVsLej
 ygZpK5IVLHHAx5dP7Xo1OboWwMxElsBN2WeJPl4UYVFltllYdPLmLMzZpqrRl9QNKdN9
 8f2tor+c1X6yGJ87CEDfgBfOcXgTn9MC9M4z/wVpWtwNWgd7X+kdbvJ8AVwl+B1sMOFV
 pUGDGfHUBymOw8p/Q9sH5mTvcbbzfa0l78hVAGi8MqeYdi81yg01+5P4d5dgMCddnBkb
 VuUQ==
X-Gm-Message-State: AOJu0YzRNVNpW36oC647VbfAq98n37t8xx8GtJIJZUrNBn64zbWO8HDv
 JCx3xwqVnGgU0/u7bhnFWSne6rbl+O+9BeTgo4QollMaHxg7+yPz5d2Kr0fyKLnI/UEEkMzMbZ9
 kZsp2f/BmDTfXJe1hEjsRlVPyCvs=
X-Gm-Gg: ASbGncuocFBdkqUVJ7a5J3QVHs4+oTOkQLGpV1RoiRLzYYDIrQ6NEfNJQAsay93A3ok
 6rG+Hp4yw42H98sv8FNwmnCZXovwhUUvOB8OqdmYmZzqF6Yffh10GqXReh6q9JtGAO4wqE7e+Lu
 TZgflIEhzAnlJWTAwV8LoSH1iP
X-Google-Smtp-Source: AGHT+IEQQm8hlUcXclD1zPZ7o0i+jSopAJNa4t7LiW4bTAO6LC8/XCPP75/pUUe0Ilt/V6gjCZwcapI30Z3J3kYO3pM=
X-Received: by 2002:a17:907:c20c:b0:aca:95eb:12e with SMTP id
 a640c23a62f3a-ad17af33d06mr85350166b.24.1746145487060; Thu, 01 May 2025
 17:24:47 -0700 (PDT)
MIME-Version: 1.0
References: <20250320232800.4395-1-adhamilt@gmail.com>
 <20250501175048.736e7bff@crass-HP-ZBook-15-G2>
In-Reply-To: <20250501175048.736e7bff@crass-HP-ZBook-15-G2>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Thu, 1 May 2025 19:24:33 -0500
X-Gm-Features: ATxdqUH4_uHQpM0SP8EAmDLbR6MH7vhjRc_GVdMmpdihqylCHgje6F0dK-N_6sM
Message-ID: <CA+04=DZuSAO2dFpMBcrWqBKF4=Nj1VRiai64jN=9+D8jODAYTQ@mail.gmail.com>
Subject: Re: [PATCH v3] fs/ntfs: Correct NULL Deref / Possible Infinite Loop
To: development@efficientek.com
Cc: The development of GNU GRUB <grub-devel@gnu.org>, b@horn.uk,
 dkiper@net-space.pl, phcoder@gmail.com, 
 mlewando@redhat.com, andreas.klauer@metamorpher.de, eric.valette@gmail.com, 
 fzielcke@z-51.de, mate.kukri@canonical.com
Received-SPF: pass client-ip=2a00:1450:4864:20::62e;
 envelope-from=adhamilt@gmail.com; helo=mail-ej1-x62e.google.com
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
Content-Type: multipart/mixed; boundary="===============8726428393238364553=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============8726428393238364553==
Content-Type: multipart/alternative; boundary="0000000000007b826106341c2d5f"

--0000000000007b826106341c2d5f
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Glenn,

This patch was focused on the most serious issue being seen by people where
GRUB might hang during startup and grub-mount may crash.

There are remaining issues in NTFS, I saw the same failures you are seeing
from the filesystem tests.

I have been working on fixing the rest of the grub-fstest failures, but it
has turned out to be quite involved so it's taking some time.  There are
some issues in the validate_attribute function (like the run size
calculation seems wrong) and also how validate_attribute is used in some
places (I think it's being mixed between attributes and attribute-lists).
It is complicated by trying to fix the regression while also trying to
avoid reintroducing the fuzzing identified issues that were being fixed
originally.

I'm still working at it, and intend to submit a new patch when I have it.
Sorry for the slowness, it's something I try to do whenever I have some
free time.  If anyone is an NTFS expert I'd be more than happy to hand it
off ;)


Thanks,
Andrew

On Thu, May 1, 2025 at 5:50=E2=80=AFPM Glenn Washburn <development@efficien=
tek.com>
wrote:

> On Thu, 20 Mar 2025 18:28:00 -0500
> Andrew Hamilton <adhamilt@gmail.com> wrote:
>
> > A regression was introduced recently as a part of the series of
> > filesystem related patches to address some CVEs found in GRUB.
> >
> > This issue may cause either an infinite loop at startup when
> > accessing certain valid NTFS file systems, or may cause a crash
> > due to a NULL pointer deference on systems where "NULL" address
> > is invalid (such as may happen when calling grub-mount from
> > the operating system level).
> >
> > Correct this issue by checking that at->attr_cur is within bounds
> > inside find_attr.
> >
> > Fixes: https://savannah.gnu.org/bugs/?66855
>
> The NTFS filesystem test is failing even though this change is
> included. grub-fstest is failing to detect the generated NTFS
> filesystem as NTFS. The debug log shows these lines:
>
> grub-core/kern/fs.c:56:fs: Detecting ntfs...
> grub-core/fs/ntfs.c:212:ntfs: spare=3D800 min_size=3D73 attr_size=3D72
> grub-core/kern/fs.c:79:fs: error: no $INDEX_ROOT.
> grub-core/kern/fs.c:80:fs: ntfs detection failed.
>
> Based on where this error message is generated, it looks like the issue
> is in find_attr(). So this change looks like a partial fix.
>
> Glenn
>
> > Co-authored-by: B Horn <b@horn.uk>
> > Co-authored-by: Andrew Hamilton <adhamilt@gmail.com>
> > Signed-off-by: Andrew Hamilton <adhamilt@gmail.com>
> > ---
> > V2 -> V3: Changed NULL check to >=3D at->mft->buf
> >
> >  grub-core/fs/ntfs.c | 3 ++-
> >  1 file changed, 2 insertions(+), 1 deletion(-)
> >
> > diff --git a/grub-core/fs/ntfs.c b/grub-core/fs/ntfs.c
> > index 960833a34..767b93c21 100644
> > --- a/grub-core/fs/ntfs.c
> > +++ b/grub-core/fs/ntfs.c
> > @@ -387,7 +387,8 @@ find_attr (struct grub_ntfs_attr *at, grub_uint8_t
> attr)
> >      }
> >    at->attr_cur =3D at->attr_nxt;
> >    mft_end =3D at->mft->buf + (at->mft->data->mft_size <<
> GRUB_NTFS_BLK_SHR);
> > -  while (at->attr_cur < mft_end && *at->attr_cur !=3D 0xFF)
> > +  while (at->attr_cur >=3D at->mft->buf && at->attr_cur < mft_end
> > +         && *at->attr_cur !=3D 0xFF)
> >      {
> >        at->attr_nxt =3D next_attribute (at->attr_cur, at->end);
> >        if (*at->attr_cur =3D=3D GRUB_NTFS_AT_ATTRIBUTE_LIST)
>

--0000000000007b826106341c2d5f
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi Glenn,<div><br></div><div>This patch was focused on the=
 most serious issue being seen by people where GRUB might hang during start=
up and grub-mount may crash.=C2=A0</div><div><br></div><div>There are remai=
ning issues in NTFS, I saw the same failures you are seeing from the=C2=A0f=
ilesystem tests.</div><div><br></div><div>I have been working on fixing the=
 rest of the grub-fstest failures, but it has turned out to be quite involv=
ed so it&#39;s taking some time.=C2=A0 There are some issues in the validat=
e_attribute function (like the run size calculation seems wrong) and also h=
ow validate_attribute is used in some places (I think it&#39;s being mixed =
between attributes and attribute-lists). It is complicated by trying to fix=
 the regression while also trying to avoid reintroducing the fuzzing identi=
fied issues that were being fixed originally.</div><div><br></div><div>I&#3=
9;m still working at it, and intend to submit a new patch when I have it. S=
orry for the slowness, it&#39;s something I try to do whenever I have some =
free time.=C2=A0 If anyone is an NTFS expert I&#39;d be more than happy to =
hand it off ;)=C2=A0</div><div><br></div><div><br></div><div>Thanks,</div><=
div>Andrew</div></div><br><div class=3D"gmail_quote gmail_quote_container">=
<div dir=3D"ltr" class=3D"gmail_attr">On Thu, May 1, 2025 at 5:50=E2=80=AFP=
M Glenn Washburn &lt;<a href=3D"mailto:development@efficientek.com">develop=
ment@efficientek.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quo=
te" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204=
);padding-left:1ex">On Thu, 20 Mar 2025 18:28:00 -0500<br>
Andrew Hamilton &lt;<a href=3D"mailto:adhamilt@gmail.com" target=3D"_blank"=
>adhamilt@gmail.com</a>&gt; wrote:<br>
<br>
&gt; A regression was introduced recently as a part of the series of<br>
&gt; filesystem related patches to address some CVEs found in GRUB.<br>
&gt; <br>
&gt; This issue may cause either an infinite loop at startup when<br>
&gt; accessing certain valid NTFS file systems, or may cause a crash<br>
&gt; due to a NULL pointer deference on systems where &quot;NULL&quot; addr=
ess<br>
&gt; is invalid (such as may happen when calling grub-mount from<br>
&gt; the operating system level).<br>
&gt; <br>
&gt; Correct this issue by checking that at-&gt;attr_cur is within bounds<b=
r>
&gt; inside find_attr.<br>
&gt; <br>
&gt; Fixes: <a href=3D"https://savannah.gnu.org/bugs/?66855" rel=3D"norefer=
rer" target=3D"_blank">https://savannah.gnu.org/bugs/?66855</a><br>
<br>
The NTFS filesystem test is failing even though this change is<br>
included. grub-fstest is failing to detect the generated NTFS<br>
filesystem as NTFS. The debug log shows these lines:<br>
<br>
grub-core/kern/fs.c:56:fs: Detecting ntfs...<br>
grub-core/fs/ntfs.c:212:ntfs: spare=3D800 min_size=3D73 attr_size=3D72<br>
grub-core/kern/fs.c:79:fs: error: no $INDEX_ROOT.<br>
grub-core/kern/fs.c:80:fs: ntfs detection failed.<br>
<br>
Based on where this error message is generated, it looks like the issue<br>
is in find_attr(). So this change looks like a partial fix.<br>
<br>
Glenn<br>
<br>
&gt; Co-authored-by: B Horn &lt;<a href=3D"mailto:b@horn.uk" target=3D"_bla=
nk">b@horn.uk</a>&gt;<br>
&gt; Co-authored-by: Andrew Hamilton &lt;<a href=3D"mailto:adhamilt@gmail.c=
om" target=3D"_blank">adhamilt@gmail.com</a>&gt;<br>
&gt; Signed-off-by: Andrew Hamilton &lt;<a href=3D"mailto:adhamilt@gmail.co=
m" target=3D"_blank">adhamilt@gmail.com</a>&gt;<br>
&gt; ---<br>
&gt; V2 -&gt; V3: Changed NULL check to &gt;=3D at-&gt;mft-&gt;buf<br>
&gt; <br>
&gt;=C2=A0 grub-core/fs/ntfs.c | 3 ++-<br>
&gt;=C2=A0 1 file changed, 2 insertions(+), 1 deletion(-)<br>
&gt; <br>
&gt; diff --git a/grub-core/fs/ntfs.c b/grub-core/fs/ntfs.c<br>
&gt; index 960833a34..767b93c21 100644<br>
&gt; --- a/grub-core/fs/ntfs.c<br>
&gt; +++ b/grub-core/fs/ntfs.c<br>
&gt; @@ -387,7 +387,8 @@ find_attr (struct grub_ntfs_attr *at, grub_uint8_t=
 attr)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 }<br>
&gt;=C2=A0 =C2=A0 at-&gt;attr_cur =3D at-&gt;attr_nxt;<br>
&gt;=C2=A0 =C2=A0 mft_end =3D at-&gt;mft-&gt;buf + (at-&gt;mft-&gt;data-&gt=
;mft_size &lt;&lt; GRUB_NTFS_BLK_SHR);<br>
&gt; -=C2=A0 while (at-&gt;attr_cur &lt; mft_end &amp;&amp; *at-&gt;attr_cu=
r !=3D 0xFF)<br>
&gt; +=C2=A0 while (at-&gt;attr_cur &gt;=3D at-&gt;mft-&gt;buf &amp;&amp; a=
t-&gt;attr_cur &lt; mft_end<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&amp;&amp; *at-&gt;attr_cur !=3D 0x=
FF)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 at-&gt;attr_nxt =3D next_attribute (at-&gt;=
attr_cur, at-&gt;end);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (*at-&gt;attr_cur =3D=3D GRUB_NTFS_AT_AT=
TRIBUTE_LIST)<br>
</blockquote></div>

--0000000000007b826106341c2d5f--


--===============8726428393238364553==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============8726428393238364553==--

